@echo off
net session >nul 2>&1
if %errorlevel% neq 0 (
  echo File ini harus dijalankan sebagai Administrator.
  echo Klik kanan file ini, lalu pilih Run as administrator.
  pause
  exit /b 1
)

echo Membuka Windows Firewall untuk port 8000 dan 8080...
netsh advfirewall firewall add rule name="Reaction Duel Frontend 8000" dir=in action=allow protocol=TCP localport=8000 >nul 2>&1
netsh advfirewall firewall add rule name="Reaction Duel WebSocket 8080" dir=in action=allow protocol=TCP localport=8080 >nul 2>&1

echo Selesai. Port 8000 dan 8080 sudah diizinkan.
pause
