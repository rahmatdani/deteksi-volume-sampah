@echo off
REM Skrip instalasi untuk aplikasi deteksi volume sampah

echo Memulai instalasi aplikasi deteksi volume sampah...
echo.

REM Mengecek apakah Python terinstal
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python tidak ditemukan. Silakan instal Python terlebih dahulu.
    pause
    exit /b 1
)

REM Mengecek apakah pip terinstal
pip --version >nul 2>&1
if errorlevel 1 (
    echo Error: pip tidak ditemukan. Silakan pastikan pip terinstal dengan Python.
    pause
    exit /b 1
)

echo Menginstal dependensi...
pip install -r requirements.txt

if errorlevel 1 (
    echo Error saat menginstal dependensi.
    pause
    exit /b 1
)

echo.
echo Instalasi selesai!
echo.
echo Untuk menjalankan aplikasi, gunakan perintah: python app.py
echo.
echo API akan tersedia di: http://localhost:5000
echo Endpoint deteksi volume: POST /detect-volume
echo.

pause