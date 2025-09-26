import os
import cv2
import numpy as np
from flask import Flask, request, jsonify
from PIL import Image
import tempfile
import json
import uuid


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
    edges = cv2.Canny(blurred, 50, 150)
    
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
            if 0.2 < aspect_ratio < 5.0:  # Rasio aspek yang masuk akal
                container_contours.append(contour)
    
    # Jika tidak ada kontainer ditemukan, kembalikan deteksi berdasarkan area gelap
    if not container_contours:
        # Gunakan thresholding untuk mendeteksi area gelap (kemungkinan isi sampah)
        _, binary = cv2.threshold(blurred, 50, 255, cv2.THRESH_BINARY_INV)
        
        # Hitung area yang bukan background
        trash_area = cv2.countNonZero(binary)
        trash_percentage = (trash_area / image_area) * 100
        
        # Perkiraan volume
        estimated_volume = trash_percentage * 0.1  # Faktor konversi sementara
        
        return {
            'volume_percentage': round(trash_percentage, 2),
            'estimated_volume_units': round(estimated_volume, 2),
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
    kernel = np.ones((3, 3), np.uint8)
    binary_roi = cv2.morphologyEx(binary_roi, cv2.MORPH_CLOSE, kernel)
    binary_roi = cv2.morphologyEx(binary_roi, cv2.MORPH_OPEN, kernel)
    
    # Hitung area isi
    filled_area = cv2.countNonZero(binary_roi)
    fill_percentage = (filled_area / container_area) * 100
    
    # Hitung volume jika dimensi kontainer disediakan
    if container_dimensions:
        container_w = container_dimensions.get('width', w)
        container_h = container_dimensions.get('height', h)
        container_d = container_dimensions.get('depth', 1)
        
        if container_w > 0 and container_h > 0 and container_d > 0:
            # Skala area terisi ke dimensi kontainer nyata
            scale_factor = (container_w * container_h) / (w * h)
            scaled_filled_area = filled_area * scale_factor
            estimated_volume = scaled_filled_area * container_d * 0.001  # Faktor skala
        else:
            estimated_volume = fill_percentage * 0.1
    else:
        # Jika tidak ada dimensi kontainer, gunakan fill_percentage sebagai dasar
        estimated_volume = fill_percentage * 0.1
    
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
        'estimated_volume_units': round(estimated_volume, 2),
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
        
        # Parse parameter dimensi kontainer (opsional)
        container_width = request.form.get('container_width', type=int)
        container_height = request.form.get('container_height', type=int)
        container_depth = request.form.get('container_depth', type=int)
        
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
        result = detect_trash_volume(filepath, container_dimensions)
        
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


if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)