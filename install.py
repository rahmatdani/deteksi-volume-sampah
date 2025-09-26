#!/usr/bin/env python3
\"\"\"
Skrip instalasi Python untuk aplikasi deteksi volume sampah
\"\"\"

import subprocess
import sys
import os

def install_dependencies():
    \"\"\"Instal dependensi dari requirements.txt\"\"\"
    print(\"Menginstal dependensi...\")
    
    try:
        subprocess.check_call([sys.executable, \"-m\", \"pip\", \"install\", \"-r\", \"requirements.txt\"])
        print(\"Instalasi dependensi berhasil!\")
        return True
    except subprocess.CalledProcessError:
        print(\"Gagal menginstal dependensi. Pastikan requirements.txt ada dan Anda memiliki koneksi internet.\")
        return False

def verify_installation():
    \"\"\"Verifikasi bahwa dependensi penting telah terinstal\"\"\"
    required_packages = ['flask', 'opencv-python', 'numpy', 'Pillow', 'scikit-image']
    
    print(\"\\nMemverifikasi instalasi...\")
    
    for package in required_packages:
        try:
            __import__(package.replace('-', '_'))  # Ganti - dengan _ untuk impor
            print(f\"✓ {package} berhasil diinstal\")
        except ImportError:
            print(f\"✗ {package} gagal diinstal\")
            return False
    
    return True

def main():
    print(\"Mulai instalasi aplikasi deteksi volume sampah...\")
    print(\"=\"*50)
    
    if not install_dependencies():
        print(\"Instalasi gagal. Silakan cek koneksi internet dan pastikan Anda memiliki izin untuk menginstal paket Python.\")
        sys.exit(1)
    
    if not verify_installation():
        print(\"Beberapa dependensi gagal diinstal. Silakan cek pesan di atas.\")
        sys.exit(1)
    
    print(\"\\nInstalasi berhasil!\")
    print(\"Untuk menjalankan aplikasi, ketik: python app.py\")
    print(\"API akan tersedia di: http://localhost:5000\")

if __name__ == \"__main__\":
    main()