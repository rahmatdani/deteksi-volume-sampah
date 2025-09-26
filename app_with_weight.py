import os
import cv2
import numpy as np
from flask import Flask, request, jsonify
from PIL import Image
import tempfile
import json
import uuid
import sqlite3
from datetime import datetime


# Load configuration
def load_config():
    with open('config.json', 'r') as f:
        return json.load(f)['app_config']

config = load_config()

app = Flask(__name__)

# Configure upload folder
UPLOAD_FOLDER = config.get('upload_folder', 'uploads')
if not os.path.exists(UPLOAD_FOLDER):
    os.makedirs(UPLOAD_FOLDER)

app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER
app.config['MAX_CONTENT_LENGTH'] = config.get('max_content_length', 16 * 1024 * 1024)

# Faktor konversi per jenis sampah (kg/Liter)
CONVERSION_FACTORS = {
    'organik': 0.5,
    'plastik': 0.04,
    'kertas': 0.25,
    'logam': 0.8
}

# Inisialisasi database
def init_db():
    conn = sqlite3.connect('trash_detection.db')
    cursor = conn.cursor()
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS detections (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            timestamp TEXT,
            image_filename TEXT,
            volume_liters REAL,
            trash_type TEXT,
            weight_kg REAL,
            volume_percentage REAL,
            image_dimensions TEXT,
            container_dimensions TEXT
        )
    ''')
    conn.commit()
    conn.close()

def save_detection_to_db(volume_liters, trash_type, weight_kg, volume_percentage, image_dims, container_dims):
    """Simpan hasil deteksi ke database"""
    conn = sqlite3.connect('trash_detection.db')
    cursor = conn.cursor()
    
    cursor.execute('''
        INSERT INTO detections 
        (timestamp, image_filename, volume_liters, trash_type, weight_kg, volume_percentage, 
         image_dimensions, container_dimensions)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    ''', (
        datetime.now().isoformat(),
        f"detection_{uuid.uuid4()}.jpg",
        volume_liters,
        trash_type,
        weight_kg,
        volume_percentage,
        json.dumps(image_dims),
        json.dumps(container_dims) if container_dims else None
    ))
    
    conn.commit()
    conn.close()

def detect_trash_volume(image_path, container_dimensions=None):
    """
    Mendeteksi volume sampah dari gambar kantung plastik atau tong sampah.
    Fokus pada deteksi bentuk dan tingkat keterisian kontainer.
    
    Args:
        image_path (str): Path ke gambar input
        container_dimensions (dict): Dimensi kontainer (opsional)
    """
    # Baca gambar
    image = cv2.imread(image_path)
    if image is None:
        raise ValueError("Tidak bisa membaca gambar")
    
    original_height, original_width = image.shape[:2]
    image_area = original_width * original_height
    
    # Konversi ke grayscale
    gray = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
    
    # Terapkan Gaussian blur untuk mengurangi noise
    blurred = cv2.GaussianBlur(gray, (5, 5), 0)
    
    # Deteksi tepi menggunakan Canny
    edges = cv2.Canny(blurred, 
                      config['trash_detection']['canny_low_threshold'], 
                      config['trash_detection']['canny_high_threshold'])
    
    # Temukan kontur
    contours, _ = cv2.findContours(edges, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    
    # Filter kontur berdasarkan ukuran dan bentuk untuk mendeteksi kontainer
    container_contours = []
    for contour in contours:
        area = cv2.contourArea(contour)
        if area > 1000:  # Filter kontur kecil
            # Hitung rasio aspek dan bentuk
            x, y, w, h = cv2.boundingRect(contour)
            aspect_ratio = float(w) / h if h != 0 else 0
            
            # Periksa apakah kontur berpotensi sebagai kontainer
            # (bentuk persegi panjang atau lingkaran, tidak terlalu kecil atau besar)
            min_aspect = config['trash_detection']['aspect_ratio_min']
            max_aspect = config['trash_detection']['aspect_ratio_max']
            if min_aspect < aspect_ratio < max_aspect:
                container_contours.append(contour)
    
    # Jika tidak ada kontainer ditemukan, kembalikan deteksi berdasarkan area gelap
    if not container_contours:
        # Gunakan thresholding untuk mendeteksi area gelap (kemungkinan isi sampah)
        _, binary = cv2.threshold(blurred, 50, 255, cv2.THRESH_BINARY_INV)
        
        # Hitung area yang bukan background
        trash_area = cv2.countNonZero(binary)
        trash_percentage = (trash_area / image_area) * 100
        
        return {
            'volume_percentage': round(trash_percentage, 2),
            'total_trash_area': int(trash_area),
            'image_dimensions': {
                'width': original_width,
                'height': original_height
            },
            'trash_contours_count': 0,
            'trash_details': [],
            'container_dimensions': container_dimensions
        }
    
    # Jika ditemukan kontainer, fokuskan pada area di dalamnya
    # Ambil kontur terbesar sebagai kontainer utama
    main_container = max(container_contours, key=cv2.contourArea)
    
    # Dapatkan bounding box kontainer
    x, y, w, h = cv2.boundingRect(main_container)
    container_area = w * h
    
    # Crop area dalam kontainer
    container_roi = gray[y:y+h, x:x+w]
    
    # Deteksi isi dalam kontainer
    _, binary_roi = cv2.threshold(container_roi, 50, 255, cv2.THRESH_BINARY_INV)
    
    # Gunakan morphologi untuk membersihkan noise
    kernel_size = config['trash_detection']['morph_kernel_size']
    kernel = np.ones((kernel_size, kernel_size), np.uint8)
    binary_roi = cv2.morphologyEx(binary_roi, cv2.MORPH_CLOSE, kernel)
    binary_roi = cv2.morphologyEx(binary_roi, cv2.MORPH_OPEN, kernel)
    
    # Hitung area isi
    filled_area = cv2.countNonZero(binary_roi)
    fill_percentage = (filled_area / container_area) * 100
    
    # Temukan kontur isi dalam kontainer
    filled_contours, _ = cv2.findContours(binary_roi, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    trash_details = []
    
    min_area_threshold = config['trash_detection']['min_area_threshold']
    for contour in filled_contours:
        area = cv2.contourArea(contour)
        if area > min_area_threshold:
            x_roi, y_roi, w_roi, h_roi = cv2.boundingRect(contour)
            # Sesuaikan koordinat ke gambar asli
            trash_details.append({
                'x': int(x_roi + x),
                'y': int(y_roi + y),
                'width': int(w_roi),
                'height': int(h_roi),
                'area': int(area)
            })
    
    return {
        'volume_percentage': round(fill_percentage, 2),
        'total_trash_area': int(filled_area),
        'image_dimensions': {
            'width': original_width,
            'height': original_height
        },
        'trash_contours_count': len(trash_details),
        'trash_details': trash_details,
        'container_dimensions': container_dimensions,
        'container_bounding_box': {
            'x': int(x),
            'y': int(y),
            'width': int(w),
            'height': int(h)
        }
    }


@app.route('/detect-volume', methods=['POST'])
def detect_volume():
    """
    API endpoint untuk menerima gambar dan mengembalikan informasi volume sampah dalam JSON
    """
    try:
        # Periksa apakah gambar ada dalam request
        if 'image' not in request.files:
            return jsonify({'error': 'Tidak ada gambar yang disediakan'}), 400
        
        file = request.files['image']
        
        if file.filename == '':
            return jsonify({'error': 'Tidak ada gambar yang dipilih'}), 400
        
        # Parse parameter jenis sampah
        trash_type = request.form.get('trash_type', 'organik').lower()  # default ke organik
        if trash_type not in CONVERSION_FACTORS:
            return jsonify({'error': f'Jenis sampah tidak valid. Pilihan: {list(CONVERSION_FACTORS.keys())}'}), 400
        
        # Parse parameter dimensi kontainer (opsional)
        container_width = request.form.get('container_width', type=float)
        container_height = request.form.get('container_height', type=float)
        container_depth = request.form.get('container_depth', type=float)
        
        container_dimensions = None
        if all(v is not None for v in [container_width, container_height, container_depth]):
            container_dimensions = {
                'width': container_width,
                'height': container_height,
                'depth': container_depth
            }
        
        # Simpan file sementara
        filename = f"{uuid.uuid4()}_{file.filename}"
        filepath = os.path.join(app.config['UPLOAD_FOLDER'], filename)
        file.save(filepath)
        
        # Proses gambar untuk deteksi volume
        detection_result = detect_trash_volume(filepath, container_dimensions)
        
        # Hitung volume dalam liter jika dimensi kontainer disediakan
        volume_liters = 0
        weight_kg = 0
        
        if container_dimensions:
            # Konversi area terisi ke volume sebenarnya
            container_area_px = container_dimensions['width'] * container_dimensions['height']
            container_volume_liter = (container_dimensions['width'] * 
                                    container_dimensions['height'] * 
                                    container_dimensions['depth']) / 1000  # asumsi cm -> liter
            fill_percentage = detection_result['volume_percentage']
            
            # Hitung volume sebenarnya berdasarkan persentase keterisian
            volume_liters = (fill_percentage / 100) * container_volume_liter
            
            # Hitung berat berdasarkan faktor konversi
            conversion_factor = CONVERSION_FACTORS[trash_type]
            weight_kg = volume_liters * conversion_factor
        else:
            # Jika tidak ada dimensi kontainer, kita tidak bisa menghitung volume dan berat sebenarnya
            volume_liters = 0
            weight_kg = 0
        
        # Tambahkan volume dan berat ke hasil
        result = {
            **detection_result,
            'volume_liters': round(volume_liters, 2) if volume_liters > 0 else 0,
            'weight_kg': round(weight_kg, 2) if weight_kg > 0 else 0,
            'trash_type': trash_type,
            'conversion_factor_used': CONVERSION_FACTORS[trash_type]
        }
        
        # Simpan ke database jika semua informasi tersedia
        if volume_liters > 0 and weight_kg > 0:
            save_detection_to_db(
                volume_liters,
                trash_type,
                weight_kg,
                detection_result['volume_percentage'],
                detection_result['image_dimensions'],
                container_dimensions
            )
        
        # Hapus file sementara
        os.remove(filepath)
        
        return jsonify(result)
    
    except Exception as e:
        # Hapus file sementara jika terjadi error
        if 'filepath' in locals() and os.path.exists(filepath):
            os.remove(filepath)
        
        return jsonify({'error': str(e)}), 500


@app.route('/health', methods=['GET'])
def health_check():
    """
    Endpoint untuk mengecek kesehatan aplikasi
    """
    return jsonify({'status': 'healthy'}), 200


@app.route('/detections', methods=['GET'])
def get_detections():
    """
    Endpoint untuk mengambil riwayat deteksi dari database
    """
    try:
        conn = sqlite3.connect('trash_detection.db')
        cursor = conn.cursor()
        cursor.execute('SELECT * FROM detections ORDER BY timestamp DESC LIMIT 50')
        rows = cursor.fetchall()
        
        detections = []
        for row in rows:
            detection = {
                'id': row[0],
                'timestamp': row[1],
                'image_filename': row[2],
                'volume_liters': row[3],
                'trash_type': row[4],
                'weight_kg': row[5],
                'volume_percentage': row[6],
                'image_dimensions': json.loads(row[7]),
                'container_dimensions': json.loads(row[8]) if row[8] else None
            }
            detections.append(detection)
        
        conn.close()
        return jsonify(detections)
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500


if __name__ == '__main__':
    init_db()
    app.run(debug=True, host='0.0.0.0', port=5000)