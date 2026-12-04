@echo off
title SMK GALILEO - ONLINE CLOUDFLARE TUNNEL
color 0A
cls
echo ========================================================
echo   SMK GALILEO KAB. BOGOR - FACE ATTENDANCE ONLINE
echo ========================================================
echo Menghubungkan sistem ke server Cloudflare HTTPS...
echo.
echo Catatan: Jangan tutup jendela ini agar website tetap online!
echo.
"C:\xamppp\cloudflared.exe" tunnel --url http://localhost:80
pause
