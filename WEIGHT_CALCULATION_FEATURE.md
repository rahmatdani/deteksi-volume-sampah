# Fitur Baru: Perhitungan Volume dan Berat Sampah

## Ikhtisar
Aplikasi deteksi volume sampah sekarang dilengkapi dengan fitur perhitungan berat berdasarkan jenis sampah dan dimensi kontainer.

## Cara Kerja
1. Pengguna mengupload gambar kontainer sampah
2. Pengguna menyediakan dimensi kontainer (lebar, tinggi, kedalaman)
3. Pengguna memilih jenis sampah (organik, plastik, kertas, logam)
4. Sistem menghitung persentase keterisian kontainer
5. Sistem menghitung volume berdasarkan dimensi kontainer dan persentase keterisian
6. Sistem menghitung berat menggunakan rumus: `berat_kg = volume_liter × faktor_konversi`
7. Hasil disimpan ke database

## Faktor Konversi Berat
- **Organik**: 0.5 kg/Liter
- **Plastik**: 0.04 kg/Liter
- **Kertas**: 0.25 kg/Liter
- **Logam**: 0.8 kg/Liter
- **Residu**: 0.3 kg/Liter (campuran yang tidak terdaur ulang)

## Endpoint API Baru
Selain endpoint `/detect-volume`, kini tersedia:
- `GET /detections` - Mengambil riwayat deteksi dari database

## Parameter Baru
- `trash_type` - Jenis sampah (wajib untuk perhitungan berat)
- `container_width` - Lebar kontainer (dalam cm)
- `container_height` - Tinggi kontainer (dalam cm)
- `container_depth` - Kedalaman kontainer (dalam cm)

## Format Respons API
Respons API sekarang menyertakan:
- `volume_liters` - Volume dalam liter
- `weight_kg` - Berat dalam kilogram
- `trash_type` - Jenis sampah yang digunakan
- `conversion_factor_used` - Faktor konversi yang digunakan

## Contoh Respons
```json
{
  "volume_liters": 10.0,
  "weight_kg": 5.0,
  "trash_type": "organik",
  "conversion_factor_used": 0.5,
  "volume_percentage": 100.0,
  "container_dimensions": {
    "width": 10.0,
    "height": 20.0,
    "depth": 50.0
  }
}
```

## Contoh Penggunaan
Menggunakan curl:
```
curl -X POST http://localhost:5000/detect-volume \
  -H "Content-Type: multipart/form-data" \
  -F "image=@gambar_sampah.jpg" \
  -F "container_width=10" \
  -F "container_height=20" \
  -F "container_depth=50" \
  -F "trash_type=organik"
```

Menggunakan Postman:
- Key: `image`, Type: File
- Key: `container_width`, Type: Text, Value: 10
- Key: `container_height`, Type: Text, Value: 20
- Key: `container_depth`, Type: Text, Value: 50
- Key: `trash_type`, Type: Text, Value: organik

## Database
Hasil deteksi disimpan dalam database SQLite:
- File: `trash_detection.db`
- Tabel: `detections`
- Kolom: timestamp, volume_liters, weight_kg, trash_type, dll.

## Contoh Perhitungan
Jika pengguna mengupload foto dengan:
- Kontainer: 10L (10×20×50 cm)
- Jenis: organik
- Foto menunjukkan kontainer penuh (100% terisi)
- Maka: volume = 10L, berat = 10L × 0.5 kg/L = 5kg
```