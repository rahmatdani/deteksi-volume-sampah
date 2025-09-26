import numpy as np
import cv2
import os

def create_test_image():
    """Membuat gambar contoh untuk pengujian deteksi volume sampah"""
    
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
    
    # Sampah 4 - bentuk bebas dengan polygon
    pts = np.array([[100, 350], [150, 320], [180, 370], [130, 400]], np.int32)
    cv2.fillPoly(image, [pts], (50, 50, 150))
    
    # Menyimpan gambar
    output_path = 'test_image.jpg'
    cv2.imwrite(output_path, image)
    
    # Menyimpan juga versi dengan kontainer terdefinisi
    container_img = image.copy()
    # Menggambar batas kontainer
    cv2.rectangle(container_img, (50, 50), (width-50, height-50), (255, 0, 0), 3)
    cv2.putText(container_img, 'Container', (60, 40), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 0, 0), 2)
    
    container_output_path = 'test_container_image.jpg'
    cv2.imwrite(container_output_path, container_img)
    
    print(f"Gambar contoh dibuat: {output_path} dan {container_output_path}")
    return output_path, container_output_path

if __name__ == "__main__":
    create_test_image()