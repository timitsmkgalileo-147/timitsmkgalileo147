@echo off
title SMK GALILEO - FACE ATTENDANCE ENTERPRISE MAX (LARAVEL) LAUNCHER
color 0B
cls
echo ========================================================================
echo   SMK GALILEO KAB. BOGOR — FACE ATTENDANCE SYSTEM ENTERPRISE MAX v2.1
echo   Stack: Laravel 12 + Apache + MySQL + Python/OpenCV (YuNet + SFace)
echo ========================================================================
echo.
echo [1/3] Menjalankan Apache Web Server (Port 80)...
tasklist /FI "IMAGENAME eq httpd.exe" 2>NUL | find /I /N "httpd.exe">NUL
if "%ERRORLEVEL%"=="1" start "" /B "C:\xamppp\apache\bin\httpd.exe"

echo [2/3] Menjalankan MySQL / MariaDB Database Server (Port 3306)...
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I /N "mysqld.exe">NUL
if "%ERRORLEVEL%"=="1" start "" /B "C:\xamppp\mysql\bin\mysqld.exe" --defaults-file="C:\xamppp\mysql\bin\my.ini" --standalone

echo [3/3] Menjalankan Python / OpenCV Deep Learning AI Microservice (Port 5000)...
start "OpenCV AI Engine (Port 5000)" "C:\xamppp\htdocs\face-attendance-enterprise\ai_service\.venv\Scripts\python.exe" "C:\xamppp\htdocs\face-attendance-enterprise\ai_service\app.py"

timeout /t 4 /nobreak >nul
echo.
echo ========================================================================
echo   SELURUH LAYANAN LARAVEL + OPENCV AKTIF!
echo   - Live Face Scanning (Operator) : http://localhost/face-attendance-enterprise/kiosk
echo   - Dashboard Administrator       : http://localhost/face-attendance-enterprise/dashboard
echo   - Mobile Attendance             : http://localhost/face-attendance-enterprise/mobile
echo   - Python OpenCV Health          : http://127.0.0.1:5000/api/v1/health
echo   (Atau jalankan: C:\xamppp\php\php.exe artisan serve)
echo ========================================================================
start "" "http://localhost/face-attendance-enterprise/kiosk"
pause
