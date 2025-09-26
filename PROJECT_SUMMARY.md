# Ringkasan Proyek: Aplikasi Deteksi Volume Sampah

## Deskripsi
Aplikasi ini dibangun untuk mendeteksi volume sampah dari gambar yang diunggah dan mengembalikan hasil dalam format JSON melalui API berbasis Flask.

## File-file Utama
- `app.py`: Aplikasi utama Flask dengan endpoint deteksi volume
- `requirements.txt`: Daftar dependensi Python
- `config.json`: File konfigurasi untuk parameter aplikasi
- `README.md`: Dokumentasi penggunaan aplikasi
- `API_DOCUMENTATION.md`: Dokumentasi lengkap endpoint API
- `USAGE_EXAMPLES.txt`: Contoh penggunaan endpoint
- `test_client.py`: Contoh klien untuk menguji API
- `test_detection.py`: Skrip untuk menguji fungsi deteksi volume
- `create_test_image.py`: Skrip untuk membuat gambar uji
- `install.bat`: Skrip instalasi untuk Windows
- `install.py`: Skrip instalasi Python alternatif
- `run_app.bat`: Skrip untuk menjalankan aplikasi

## Cara Menjalankan
1. Instal Python 3.7+
2. Instal dependensi: `pip install -r requirements.txt`
3. Jalankan aplikasi: `python app.py`
4. API akan tersedia di `http://localhost:5000`

## Endpoint API
- `POST /detect-volume`: Mendeteksi volume sampah dari gambar yang diunggah
- `GET /health`: Mengecek status aplikasi

## Teknologi yang Digunakan
- Flask: Framework web untuk membuat API
- OpenCV: Pemrosesan citra dan deteksi kontur
- NumPy: Operasi matematika dan array
- Pillow: Manipulasi gambar
- scikit-image: Pemrosesan citra lanjutan