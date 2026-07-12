@echo off
set PATH=C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64;%PATH%
cd /d %~dp0
php server.php
pause
