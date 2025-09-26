import os
import sys
import cv2
import numpy as np
from PIL import Image
import tempfile
import json
from skimage import measure

# Tambahkan path ke app.py agar bisa mengimpor fungsi
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

from app import detect_trash_volume

def test_detection():
    \"\"\"Fungsi untuk menguji deteksi volume sampah\"\"\"
    
    # Buat gambar uji
    print(\"Membuat gambar uji...\")
    
    # Membuat gambar kosong
    height, width = 480, 640
    image = np.ones((height, width, 3), dtype=np.uint8) * 240  # Latar belakang abu-abu terang
    
    # Menambahkan beberapa objek yang menyerupai sampah
    # Sampah 1 - persegi panjang coklat
    cv2.rectangle(image, (100, 100), (250, 200), (40, 30, 20), -1)
    
    # Sampah 2 - lingkaran hijau tua
    cv2.circle(image, (400, 150), 40, (0, 100, 0), -1)
    
    # Sampah 3 - persegi panjang oranye
    cv2.rectangle(image, (300, 300), (450, 380), (0, 100, 200), -1)
    
    # Menyimpan gambar ke file sementara
    test_image_path = 'test_detection.jpg'
    cv2.imwrite(test_image_path, image)
    
    print(f\"Gambar uji dibuat: {test_image_path}\")
    
    # Uji fungsi deteksi tanpa dimensi kontainer
    print(\"\\nMenguji deteksi tanpa dimensi kontainer...\")
    try:
        result_no_container = detect_trash_volume(test_image_path)
        print(\"Hasil deteksi tanpa dimensi kontainer:\")
        print(json.dumps(result_no_container, indent=2))
    except Exception as e:
        print(f\"Error dalam deteksi tanpa dimensi kontainer: {str(e)}\")
    
    # Uji fungsi deteksi dengan dimensi kontainer
    print(\"\\nMenguji deteksi dengan dimensi kontainer...\")
    try:
        container_dims = {
            'width': width,
            'height': height,
            'depth': 300  # Kedalaman semu untuk estimasi volume 3D
        }
        result_with_container = detect_trash_volume(test_image_path, container_dims)
        print(\"Hasil deteksi dengan dimensi kontainer:\")
        print(json.dumps(result_with_container, indent=2))
    except Exception as e:
        print(f\"Error dalam deteksi dengan dimensi kontainer: {str(e)}\")
    
    # Hapus file uji
    if os.path.exists(test_image_path):
        os.remove(test_image_path)
    
    print(\"\\nPengujian selesai!\")

if __name__ == \"__main__\":`
    test_detection()