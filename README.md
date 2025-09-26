# Aplikasi Deteksi Volume Sampah

Aplikasi ini dapat mendeteksi volume sampah dari gambar dan mengembalikan hasil dalam format JSON melalui API.

## Fitur

- Mendeteksi area sampah dalam gambar
- Menghitung persentase volume sampah
- Menghitung estimasi volume dalam unit
- Menerima dimensi kontainer untuk perhitungan yang lebih akurat
- API berbasis Flask yang menerima gambar dan mengembalikan JSON

## Persyaratan Sistem

- Python 3.7 atau lebih baru
- pip (Python package installer)

## Instalasi

1. Buka Command Prompt atau PowerShell di direktori proyek ini
2. Jalankan skrip instalasi:
   ```
   install.bat
   ```

Atau instal secara manual:
1. Instal dependensi:
   ```
   pip install -r requirements.txt
   ```

## Cara Menjalankan

1. Jalankan aplikasi:
   ```
   python app.py
   ```
   
2. API akan berjalan di `http://localhost:5000`

## Penggunaan API

### Deteksi Volume Sampah

Kirim permintaan POST ke `/detect-volume` dengan mengunggah gambar:

```
curl -X POST \
  http://localhost:5000/detect-volume \
  -H 'Content-Type: multipart/form-data' \
  -F 'image=@path_to_image.jpg' \
  -F 'container_width=640' \
  -F 'container_height=480' \
  -F 'container_depth=300'
```

### Cek Kesehatan API

```
curl http://localhost:5000/health
```

## Struktur Proyek

- `app.py`: File utama aplikasi Flask
- `requirements.txt`: Daftar dependensi Python
- `API_DOCUMENTATION.md`: Dokumentasi API lengkap
- `install.bat`: Skrip instalasi untuk Windows
- `test_client.py`: Contoh klien untuk menguji API
- `README.md`: File ini

## Teknologi yang Digunakan

- Flask: Framework web untuk membuat API
- OpenCV: Pemrosesan citra dan deteksi kontur
- NumPy: Operasi matematika dan array
- Pillow: Manipulasi gambar
- scikit-image: Pemrosesan citra lanjutan

## Cara Kerja

1. Aplikasi menerima gambar melalui endpoint API
2. Gambar diproses untuk mendeteksi area yang kemungkinan merupakan sampah
3. Algoritma menghitung area sampah yang terdeteksi
4. Volume diestimasi berdasarkan area yang terisi dan dimensi kontainer (jika tersedia)
5. Hasil dikembalikan dalam format JSON

## Kontribusi

Jika Anda ingin berkontribusi pada proyek ini, silakan buat pull request atau laporkan isu di repositori.

## Lisensi

Proyek ini bebas digunakan untuk tujuan apapun.