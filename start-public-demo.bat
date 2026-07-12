@echo off
setlocal
cd /d "%~dp0"
set "PHP_DIR=C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64"

if not exist "%PHP_DIR%\php.exe" (
  echo [ERROR] PHP Laragon tidak ditemukan di:
  echo %PHP_DIR%\php.exe
  echo.
  echo Ubah PHP_DIR di file ini sesuai folder PHP Laragon kamu.
  pause
  exit /b 1
)

set "PATH=%PHP_DIR%;%PATH%"

echo ========================================
echo   Reaction Duel - Public Local Network Demo
echo ========================================
echo.

if not exist "vendor\autoload.php" (
  echo [PERINGATAN] Folder vendor belum ada.
  echo Jalankan install-dependencies.bat dulu, lalu buka file ini lagi.
  echo.
  pause
  exit /b 1
)

for /f "delims=" %%I in ('powershell -NoProfile -Command "$ip=(Get-NetIPAddress -AddressFamily IPv4 ^| Where-Object {$_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and $_.AddressState -eq 'Preferred'} ^| Sort-Object InterfaceMetric ^| Select-Object -First 1 -ExpandProperty IPAddress); if($ip){$ip}else{'CEK_IP_DENGAN_IPCONFIG'}"') do set "LOCAL_IP=%%I"

echo Link di laptop ini:
echo http://localhost:8000
echo.
echo Link untuk HP/laptop lain di Wi-Fi yang sama:
echo http://%LOCAL_IP%:8000
echo.
echo Pastikan Windows Firewall mengizinkan port 8000 dan 8080.
echo Kalau tidak bisa dibuka dari HP, jalankan allow-firewall-ports-admin.bat sebagai Administrator.
echo.

start "Reaction Duel WebSocket 8080" cmd /k "cd /d ""%~dp0"" && php server.php"
timeout /t 2 /nobreak >nul
start "Reaction Duel Frontend 8000" cmd /k "cd /d ""%~dp0"" && php -S 0.0.0.0:8000 -t public"
timeout /t 1 /nobreak >nul
start "" "http://localhost:8000"

echo Server sudah dibuka di window baru.
echo Bagikan link ini ke teman satu Wi-Fi: http://%LOCAL_IP%:8000
echo.
pause
