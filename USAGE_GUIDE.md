# Panduan Penggunaan API Deteksi Volume Sampah

## Menjalankan Aplikasi

1. Pastikan semua dependensi terinstal:
   ```
   pip install -r requirements.txt
   ```

2. Jalankan aplikasi:
   ```
   python app.py
   ```

3. Aplikasi akan berjalan di `http://localhost:5000`

## Endpoint API

### 1. Cek Kesehatan Aplikasi
- Metode: `GET`
- URL: `/health`
- Contoh:
  ```
  curl http://localhost:5000/health
  ```
- Respons:
  ```json
  {
    "status": "healthy"
  }
  ```

### 2. Deteksi Volume Sampah
- Metode: `POST`
- URL: `/detect-volume`
- Parameter:
  - `image`: (wajib) File gambar untuk dianalisis
  - `container_width`: (opsional) Lebar kontainer dalam piksel
  - `container_height`: (opsional) Tinggi kontainer dalam piksel
  - `container_depth`: (opsional) Kedalaman kontainer dalam piksel

- Contoh penggunaan dengan curl:
  ```
  curl -X POST \
    http://localhost:5000/detect-volume \
    -H "Content-Type: multipart/form-data" \
    -F "image=@path_to_image.jpg" \
    -F "container_width=640" \
    -F "container_height=480" \
    -F "container_depth=300"
  ```

- Contoh penggunaan dengan Python:
  ```python
  import requests
  
  url = 'http://localhost:5000/detect-volume'
  
  with open('test_image.jpg', 'rb') as image_file:
      files = {'image': image_file}
      data = {
          'container_width': 640,
          'container_height': 480,
          'container_depth': 300
      }
      
      response = requests.post(url, files=files, data=data)
      print(response.json())
  ```

## Format Respons API

Respons API berupa JSON dengan struktur berikut:

```json
{
  "volume_percentage": 5.98,
  "estimated_volume_units": 5514600.0,
  "total_trash_area": 18382,
  "image_dimensions": {
    "width": 640,
    "height": 480
  },
  "trash_contours_count": 2,
  "trash_details": [
    {
      "x": 102,
      "y": 322,
      "width": 77,
      "height": 77,
      "area": 3382
    }
  ],
  "container_dimensions": {
    "width": 640,
    "height": 480,
    "depth": 300
  }
}
```

### Penjelasan Field:
- `volume_percentage`: Persentase area gambar yang terisi oleh sampah
- `estimated_volume_units`: Estimasi volume sampah dalam unit
- `total_trash_area`: Luas total area sampah dalam piksel
- `image_dimensions`: Dimensi gambar input
- `trash_contours_count`: Jumlah objek sampah yang terdeteksi
- `trash_details`: Informasi detail tentang setiap kontur sampah yang terdeteksi
- `container_dimensions`: Dimensi kontainer (jika disediakan)

## Contoh Penggunaan Dunia Nyata

Aplikasi ini dapat digunakan untuk:
- Memantau tingkat penuh tempat sampah
- Estimasi waktu pengambilan sampah
- Sistem manajemen limbah otomatis
- Aplikasi pengelolaan sampah pintar

## Konfigurasi

Parameter deteksi dapat disesuaikan di file `config.json`:
- `min_area_threshold`: Ambang batas minimum area untuk dianggap sebagai sampah
- `color_lower_hsv` dan `color_upper_hsv`: Rentang warna HSV untuk deteksi sampah
- `morph_kernel_size`: Ukuran kernel untuk operasi morfologi