@echo off
cd /d "%~dp0"
set "PHP_DIR=C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64"
set "PATH=%PHP_DIR%;%PATH%"
echo Menjalankan WebSocket server Reaction Duel di 0.0.0.0:8080 ...
php server.php
pause
