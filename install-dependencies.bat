@echo off
cd /d "%~dp0"
set "PHP_DIR=C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64"
set "PATH=%PHP_DIR%;%PATH%"

echo Mengecek PHP...
php -v
if %errorlevel% neq 0 (
  echo PHP tidak ditemukan. Ubah PHP_DIR di file ini sesuai folder PHP Laragon kamu.
  pause
  exit /b 1
)

echo.
echo Mengecek Composer...
where composer >nul 2>&1
if %errorlevel% equ 0 (
  composer install
) else (
  if not exist composer.phar (
    echo Composer global tidak ditemukan. Mengunduh composer.phar lokal...
    php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
    php composer-setup.php
  )
  php .\composer.phar install
)

echo.
echo Dependency selesai.
pause
