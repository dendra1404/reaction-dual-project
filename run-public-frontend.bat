@echo off
cd /d "%~dp0"
set "PHP_DIR=C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64"
set "PATH=%PHP_DIR%;%PATH%"
for /f "delims=" %%I in ('powershell -NoProfile -Command "$ip=(Get-NetIPAddress -AddressFamily IPv4 ^| Where-Object {$_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and $_.AddressState -eq 'Preferred'} ^| Sort-Object InterfaceMetric ^| Select-Object -First 1 -ExpandProperty IPAddress); if($ip){$ip}else{'CEK_IP_DENGAN_IPCONFIG'}"') do set "LOCAL_IP=%%I"
echo Frontend publik berjalan di port 8000.
echo Laptop ini: http://localhost:8000
echo HP/laptop lain satu Wi-Fi: http://%LOCAL_IP%:8000
echo.
php -S 0.0.0.0:8000 -t public
pause
