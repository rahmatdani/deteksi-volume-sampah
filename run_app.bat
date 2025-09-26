@echo off
REM Skrip untuk menjalankan aplikasi deteksi volume sampah

echo Memulai aplikasi deteksi volume sampah...
echo.

REM Mengecek apakah Python terinstal
python --version >nul 2>&1
if errorlevel 1 (
    echo Python tidak ditemukan, mencoba python3...
    python3 --version >nul 2>&1
    if errorlevel 1 (
        echo Error: Python tidak ditemukan. Silakan instal Python terlebih dahulu.
        pause
        exit /b 1
    ) else (
        set PYTHON_CMD=python3
    )
) else (
    set PYTHON_CMD=python
)

REM Mengecek apakah pip terinstal
%PYTHON_CMD% -m pip --version >nul 2>&1
if errorlevel 1 (
    echo Error: pip tidak ditemukan.
    pause
    exit /b 1
)

echo Menginstal dependensi...
%PYTHON_CMD% -m pip install -r requirements.txt

if errorlevel 1 (
    echo Error saat menginstal dependensi.
    pause
    exit /b 1
)

echo.
echo Menjalankan aplikasi...
%PYTHON_CMD% app.py