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
    'logam': 0.8,
    'residu': 0.3  # Faktor konversi untuk sampah residu (campuran yang tidak terdaur ulang)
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

def detect_human_hand_area(image):
    """
    Mendeteksi area tangan manusia untuk digunakan sebagai referensi skala.
    Ini adalah pendekatan sederhana berbasis warna kulit.
    """
    # Konversi ke format warna YCrCb yang lebih baik untuk deteksi kulit
    ycrcb = cv2.cvtColor(image, cv2.COLOR_BGR2YCrCb)
    
    # Rentang warna kulit dalam format YCrCb
    lower_skin = np.array([0, 135, 85], dtype=np.uint8)
    upper_skin = np.array([255, 180, 135], dtype=np.uint8)
    
    # Membuat mask untuk area kulit
    mask = cv2.inRange(ycrcb, lower_skin, upper_skin)
    
    # Membersihkan noise pada mask
    kernel = np.ones((3,3), np.uint8)
    mask = cv2.dilate(mask, kernel, iterations=2)
    mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, kernel)
    mask = cv2.morphologyEx(mask, cv2.MORPH_OPEN, kernel)
    
    # Temukan kontur dalam mask
    contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    
    # Temukan kontur terbesar yang mungkin merupakan tangan
    largest_contour = None
    max_area = 0
    
    for contour in contours:
        area = cv2.contourArea(contour)
        # Filter area yang terlalu kecil atau terlalu besar
        if area > 500 and area < image.shape[0] * image.shape[1] * 0.3:  # Tidak lebih dari 30% dari gambar
            if area > max_area:
                max_area = area
                largest_contour = contour
    
    if largest_contour is not None:
        x, y, w, h = cv2.boundingRect(largest_contour)
        # Asumsikan ukuran rata-rata tangan manusia adalah sekitar 10cm x 15cm
        # Maka kita bisa menghitung skala dari ukuran tangan dalam piksel
        avg_hand_width_cm = 10  # lebar tangan rata-rata dalam cm
        avg_hand_height_cm = 15  # tinggi tangan rata-rata dalam cm
        
        # Hitung skala piksel ke cm
        scale_x = avg_hand_width_cm / w
        scale_y = avg_hand_height_cm / h
        
        return {
            'x': x, 'y': y, 'width': w, 'height': h,
            'scale_x': scale_x, 'scale_y': scale_y,
            'area_cm2': (w * h) * scale_x * scale_y
        }
    
    return None

def detect_trash_volume_with_reference(image_path, trash_type='organik'):
    """
    Mendeteksi volume sampah menggunakan referensi objek untuk skala.
    
    Args:
        image_path (str): Path ke gambar input
        trash_type (str): Jenis sampah untuk faktor konversi
    """
    # Baca gambar
    image = cv2.imread(image_path)
    if image is None:
        raise ValueError("Tidak bisa membaca gambar")
    
    original_height, original_width = image.shape[:2]
    image_area = original_width * original_height
    
    # Deteksi area tangan sebagai referensi skala
    hand_ref = detect_human_hand_area(image)
    
    # Jika tidak ada referensi ditemukan, gunakan pendekatan default
    if hand_ref is None:
        # Gunakan pendekatan default berdasarkan asumsi ukuran kontainer
        # Misalnya, asumsikan 30cm x 30cm x 30cm
        container_volume_liters = 27  # 30*30*30 cm = 27000 cm³ = 27 liter
    else:
        # Gunakan skala dari referensi tangan
        # Asumsikan kontainer sekitar 3x ukuran tangan
        container_width_cm = hand_ref['width'] * hand_ref['scale_x'] * 3
        container_height_cm = hand_ref['height'] * hand_ref['scale_y'] * 2
        # Kedalaman asumsikan sebagai rata-rata lebar dan tinggi
        container_depth_cm = (container_width_cm + container_height_cm) / 2
        
        container_volume_liters = (container_width_cm * container_height_cm * container_depth_cm) / 1000
    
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
    
    # Filter kontur berdasarkan ukuran dan bentuk
    container_contours = []
    for contour in contours:
        area = cv2.contourArea(contour)
        if area > 1000:  # Filter kontur kecil
            # Hitung rasio aspek dan bentuk
            x, y, w, h = cv2.boundingRect(contour)
            aspect_ratio = float(w) / h if h != 0 else 0
            
            # Periksa apakah kontur berpotensi sebagai bagian dari kontainer
            min_aspect = config['trash_detection']['aspect_ratio_min']
            max_aspect = config['trash_detection']['aspect_ratio_max']
            if min_aspect < aspect_ratio < max_aspect:
                container_contours.append(contour)
    
    # Temukan kontur terbesar sebagai kontainer utama
    main_container = None
    if container_contours:
        main_container = max(container_contours, key=cv2.contourArea)
    
    if main_container is None:
        # Jika tidak ada kontainer ditemukan, asumsikan seluruh gambar sebagai area sampah
        trash_percentage = 50  # asumsi 50% terisi
        filled_area = image_area * 0.5
        container_area = image_area
    else:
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
        trash_percentage = (filled_area / container_area) * 100 if container_area > 0 else 0
    
    # Hitung volume berdasarkan persentase dan volume kontainer asumsi
    volume_liters = (trash_percentage / 100) * container_volume_liters
    
    # Hitung berat menggunakan faktor konversi
    conversion_factor = CONVERSION_FACTORS.get(trash_type, 0.5)  # default ke organik
    weight_kg = volume_liters * conversion_factor
    
    return {
        'volume_percentage': round(trash_percentage, 2),
        'total_trash_area': int(filled_area),
        'image_dimensions': {
            'width': original_width,
            'height': original_height
        },
        'trash_contours_count': len(container_contours),
        'volume_liters': round(volume_liters, 2),
        'weight_kg': round(weight_kg, 2),
        'trash_type': trash_type,
        'conversion_factor_used': conversion_factor,
        'container_volume_estimate': round(container_volume_liters, 2),
        'reference_object_detected': hand_ref is not None,
        'reference_object_info': hand_ref
    }


@app.route('/detect-volume', methods=['POST'])
def detect_volume():
    """
    API endpoint untuk menerima gambar dan mengembalikan informasi volume dan berat sampah dalam JSON
    Input yang dibutuhkan: hanya gambar dan jenis sampah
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
        
        # Simpan file sementara
        filename = f"{uuid.uuid4()}_{file.filename}"
        filepath = os.path.join(app.config['UPLOAD_FOLDER'], filename)
        file.save(filepath)
        
        # Proses gambar untuk deteksi volume dan berat
        result = detect_trash_volume_with_reference(filepath, trash_type)
        
        # Simpan ke database
        save_detection_to_db(
            result['volume_liters'],
            trash_type,
            result['weight_kg'],
            result['volume_percentage'],
            result['image_dimensions'],
            None  # Tidak ada dimensi kontainer eksplisit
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