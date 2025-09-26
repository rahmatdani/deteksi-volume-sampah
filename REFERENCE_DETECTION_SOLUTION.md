# Solusi: Deteksi Volume dan Berat Sampah Hanya dengan Gambar dan Jenis Sampah

## Ikhtisar
Sekarang aplikasi dapat menghitung volume dan berat sampah hanya dengan mengupload gambar dan memilih jenis sampah. Sistem menggunakan objek referensi (seperti tangan manusia, paving, lantai, dan lainnya) dalam gambar untuk menentukan skala dunia nyata.

## Cara Kerja
1. Pengguna mengupload gambar kontainer sampah (dengan objek referensi apapun)
2. Pengguna memilih jenis sampah (organik, plastik, kertas, logam)
3. Sistem mencoba mendeteksi berbagai objek referensi dalam gambar:
   - Tangan manusia (menggunakan deteksi warna kulit)
   - Objek dengan ukuran dikenal lainnya (paving, lantai, dll.)
4. Sistem menghitung skala piksel ke cm berdasarkan ukuran rata-rata objek referensi
5. Sistem mengestimasi ukuran kontainer berdasarkan skala
6. Sistem mendeteksi area terisi dalam kontainer
7. Sistem menghitung volume berdasarkan persentase keterisian dan ukuran kontainer
8. Sistem menghitung berat menggunakan rumus: `berat_kg = volume_liter × faktor_konversi`

## Faktor Konversi Berat
- **Organik**: 0.5 kg/Liter
- **Plastik**: 0.04 kg/Liter
- **Kertas**: 0.25 kg/Liter
- **Logam**: 0.8 kg/Liter
- **Residu**: 0.3 kg/Liter (campuran yang tidak terdaur ulang)

## Input yang Dibutuhkan
- `image`: Gambar kontainer sampah (wajib)
- `trash_type`: Jenis sampah (wajib - organik, plastik, kertas, logam)

## Objek Referensi yang Didukung
### Prioritas Tinggi
1. **Tangan manusia** - ukuran rata-rata: 10cm x 15cm
2. **Paving** - ukuran standar: 20cm x 10cm x 6cm 
3. **Lantai ubin/keramik** - ukuran standar: 30cm x 30cm, 40cm x 40cm, 50cm x 50cm
4. **Botol minuman** - ukuran standar: diameter 6-7cm, tinggi 20-25cm

### Prioritas Rendah
1. **Koin uang** - ukuran bervariasi (Rp 100, 200, 500, 1000)
2. **Kartu** - ukuran kartu standar: 8.5cm x 5.5cm
3. **Buku** - ukuran bervariasi tapi dapat diestimasi
4. **Tutup botol** - diameter sekitar 2-3cm

## Format Respons API
```json
{
  "container_volume_estimate": 27.0,
  "conversion_factor_used": 0.5,
  "image_dimensions": {
    "height": 480,
    "width": 640
  },
  "reference_object_detected": true,
  "reference_object_info": {
    "object_type": "hand",
    "real_size_cm": {"width": 10, "height": 15},
    "detected_size_px": {"width": 158, "height": 88},
    "area_cm2": 150.0,
    "position": {"x": 297, "y": 297},
    "scale_x": 0.063,
    "scale_y": 0.170
  },
  "total_trash_area": 15504,
  "trash_contours_count": 4,
  "trash_type": "organik",
  "volume_liters": 27.0,
  "volume_percentage": 100.0,
  "weight_kg": 13.5
}
```

## Penjelasan Respons
- `volume_liters`: Volume estimasi dalam liter
- `weight_kg`: Berat estimasi dalam kilogram
- `container_volume_estimate`: Volume kontainer dalam liter (estimasi)
- `reference_object_detected`: Apakah objek referensi terdeteksi
- `reference_object_info`: Informasi tentang objek referensi jika terdeteksi
- `volume_percentage`: Persentase keterisian kontainer
- `object_type`: Jenis objek referensi yang terdeteksi (hand, paving, tile, bottle, etc.)

## Contoh Penggunaan
### Dengan Postman
- Key: `image`, Type: File
- Key: `trash_type`, Type: Text, Value: organik

### Dengan curl
```
curl -X POST http://localhost:5000/detect-volume \
  -H "Content-Type: multipart/form-data" \
  -F "image=@gambar_sampah.jpg" \
  -F "trash_type=organik"
```

## Contoh Perhitungan
Jika pengguna mengupload foto dengan:
- Tangan manusia terdeteksi (untuk referensi skala)
- Jenis: organik
- Foto menunjukkan kontainer penuh
- Maka: volume ≈ 27L, berat ≈ 13.5kg (karena 27L × 0.5 kg/L = 13.5kg)

## Algoritma Deteksi Referensi
1. Cek gambar untuk mendeteksi tangan manusia (deteksi warna kulit)
2. Cek untuk pola paving (berdasarkan bentuk dan ukuran relatif)
3. Cek untuk ubin/lantai (berdasarkan pola persegi dan ukuran standar)
4. Cek untuk botol minuman (berdasarkan bentuk silinder dan ukuran standar)
5. Hitung skala berdasarkan ukuran dikenal dari objek terdeteksi
6. Gunakan skala ini untuk mengestimasi ukuran kontainer

## Penanganan Kasus Tanpa Referensi
Jika tidak ada objek referensi dikenal terdeteksi, sistem akan:
- Menggunakan pendekatan default (asumsi kontainer 30cm x 30cm x 30cm = 27L)
- Memberitahu bahwa tidak ada objek referensi terdeteksi
- Tetap memberikan estimasi berdasarkan asumsi umum
- Memberikan tingkat kepercayaan terhadap estimasi

## Database
Hasil tetap disimpan di `trash_detection.db` dengan informasi volume dan berat.