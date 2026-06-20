@echo off
:: Topkapi Universitesi - Yapay Zeka Destekli Urun Tasarimi ve Gelistirme Proje Gonderim Scripti
title MatMatch GitHub Push Script
cd /d "%~dp0"

echo ===================================================
echo   MatMatch Projesini GitHub'a Yukleme
echo ===================================================
echo.
echo Guncel durum kontrol ediliyor...
git status
echo.
echo Degisiklikler yerel depoya ekleniyor ve commit ediliyor (varsa)...
git add .
git commit -m "docs: yonerge ve degerlendirme rubrigine gore README.md detaylandirildi" 2>nul

echo.
echo GitHub deposuna push yapiliyor...
echo.
echo Eger kimlik dogrulama penceresi acilirsa, lutfen giris yapiniz.
echo.
git push origin main

if %errorlevel% neq 0 (
    echo.
    echo [HATA] GitHub'a yukleme basarisiz oldu. Lutfen internet baglantinizi veya GitHub yetkilerinizi kontrol edin.
    echo.
    pause
    exit /b %errorlevel%
)

echo.
echo ===================================================
echo   [BASARILI] MatMatch projeniz basariyla GitHub'a yuklendi!
echo ===================================================
echo.
pause
