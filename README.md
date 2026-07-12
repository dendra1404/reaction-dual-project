# Reaction Duel - Game Online Real-Time Berbasis WebSocket

Reaction Duel adalah game multiplayer real-time untuk 2 pemain atau lebih dalam satu room. Server menampilkan status `WAIT...`, lalu setelah delay acak mengirim sinyal `CLICK!`. Pemain dengan klik valid tercepat mendapat poin.

## Identitas Proyek

- Nama game: **Reaction Duel / Duel Refleks**
- Mata kuliah: **Cloud Computing**
- Jenis aplikasi: **Game online real-time berbasis WebSocket**
- Teknologi utama: **PHP, Ratchet WebSocket, JavaScript, MySQL**

## Fitur

- Multiplayer real-time berbasis WebSocket
- Room code untuk masuk ke room yang sama
- Minimal 2 pemain sebelum game dimulai
- Sistem ronde, default 5 ronde
- Delay acak sebelum sinyal `CLICK!`
- False start: klik sebelum sinyal akan mengurangi skor
- Server-authoritative: waktu reaksi dan skor dihitung server
- Penyimpanan data ke MySQL: users, rooms, matches, rounds, player_stats
- Scoreboard real-time
- Dashboard statistik sesi:
  - average reaction time
  - best reaction time
  - win rate
  - false start count
  - grafik reaction time per ronde
- UI V2 bertema **Dark Reflex Arena** untuk demo/presentasi

## Struktur Folder

```txt
reaction-duel-project/
├── composer.json
├── .env.example
├── database.sql
├── server.php
├── run-server.bat
├── run-frontend.bat
├── docs/
│   └── DESAIN_UI_V2.md
├── src/
│   ├── Database.php
│   └── GameServer.php
└── public/
    ├── index.html
    └── assets/
        ├── app.js
        └── style.css
```

## Cara Menjalankan di Laragon

### 1. Letakkan folder project

Pindahkan folder project ke:

```txt
C:\laragon\www\reaction-duel-project
```

### 2. Aktifkan Laragon

Buka Laragon, lalu klik:

```txt
Start All
```

Pastikan MySQL aktif.

### 3. Install dependency PHP

Masuk ke folder project:

```powershell
cd C:\laragon\www\reaction-duel-project
```

Jika `php` belum dikenali, aktifkan PHP Laragon sementara:

```powershell
$env:Path = "C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64;$env:Path"
```

Install dependency:

```powershell
composer install
```

Jika Composer belum ada, gunakan Composer lokal:

```powershell
php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
php composer-setup.php
php .\composer.phar install
```

### 4. Buat database

Buka HeidiSQL dari Laragon, lalu buat database:

```txt
reaction_duel
```

Import file:

```txt
database.sql
```

Cek tabel:

```sql
USE reaction_duel;
SHOW TABLES;
```

Tabel yang harus muncul:

```txt
users
rooms
matches
rounds
player_stats
```

### 5. Buat file `.env`

Copy file:

```txt
.env.example
```

Rename menjadi:

```txt
.env
```

Isi database default untuk Laragon:

```env
APP_NAME="Reaction Duel"
WS_HOST=0.0.0.0
WS_PORT=8080

DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=reaction_duel
DB_USERNAME=root
DB_PASSWORD=

ROUNDS_PER_MATCH=5
MIN_DELAY_MS=1500
MAX_DELAY_MS=4500
```

### 6. Jalankan WebSocket server

Terminal 1:

```powershell
php server.php
```

Jika berhasil:

```txt
Database connected.
Reaction Duel WebSocket server running on ws://0.0.0.0:8080
```

Terminal ini jangan ditutup.

### 7. Jalankan frontend

Terminal 2:

```powershell
php -S localhost:8000 -t public
```

Buka browser:

```txt
http://localhost:8000
```

## Cara Demo Game

1. Buka `http://localhost:8000` di 2 tab browser.
2. Masukkan username berbeda.
3. Masukkan room code sama, misalnya `ROOM1`.
4. Klik `Join Room` di kedua tab.
5. Klik `Ready` di kedua tab.
6. Saat layar menampilkan `WAIT...`, jangan klik.
7. Saat muncul `CLICK!`, klik secepat mungkin.
8. Lihat hasil ronde, scoreboard, statistik sesi, dan log WebSocket.

## Cara Praktis Tanpa Mengetik PATH PHP

Project ini sudah menyediakan file `.bat`:

```txt
run-server.bat
run-frontend.bat
```

Cara pakai:

1. Double click `run-server.bat` untuk menjalankan WebSocket.
2. Double click `run-frontend.bat` untuk menjalankan halaman frontend.
3. Buka `http://localhost:8000`.

Catatan: file `.bat` memakai path PHP Laragon:

```txt
C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64
```

Jika folder PHP berbeda, edit file `.bat` sesuai nama folder PHP di laptop tersebut.

## Arsitektur Sistem

```txt
Client Browser <-> WebSocket Server PHP Ratchet <-> Database MySQL
```

Penjelasan:

- Client hanya mengirim input seperti join room, ready, dan klik.
- Server menjadi sumber kebenaran utama.
- Server menentukan delay acak, sinyal `CLICK!`, reaction time, false start, skor, dan pemenang.
- Database menyimpan data permainan untuk analisis statistik.

## Analisis Statistik

Data tersimpan pada tabel `player_stats`.

Contoh query rata-rata reaction time:

```sql
SELECT u.username, AVG(ps.reaction_time_ms) AS avg_reaction_ms
FROM player_stats ps
JOIN users u ON u.id = ps.user_id
WHERE ps.reaction_time_ms IS NOT NULL
GROUP BY u.id, u.username
ORDER BY avg_reaction_ms ASC;
```

Contoh query konsistensi pemain:

```sql
SELECT u.username,
       MAX(ps.reaction_time_ms) - MIN(ps.reaction_time_ms) AS consistency_gap_ms
FROM player_stats ps
JOIN users u ON u.id = ps.user_id
WHERE ps.reaction_time_ms IS NOT NULL
GROUP BY u.id, u.username;
```

Contoh query jumlah false start:

```sql
SELECT u.username, COUNT(*) AS total_false_start
FROM player_stats ps
JOIN users u ON u.id = ps.user_id
WHERE ps.is_false_start = 1
GROUP BY u.id, u.username;
```

## Catatan Presentasi

Saat presentasi, jelaskan bahwa sistem ini memenuhi fitur minimum:

- Room untuk minimal 2 pemain
- Komunikasi real-time menggunakan WebSocket
- Skor dihitung otomatis oleh server
- Hasil permainan tersimpan di database
- Dashboard skor dan statistik pemain
- Analisis performa berdasarkan data permainan

## Akses dari HP/Laptop Lain Satu Wi-Fi

Versi ini sudah disiapkan agar bisa diakses dari perangkat lain di jaringan yang sama.

Cara cepat:

1. Pastikan Laragon sudah Start All.
2. Pastikan dependency sudah ada. Jika belum, double click `install-dependencies.bat`.
3. Double click `start-public-demo.bat`.
4. Buka link yang muncul di terminal, contoh:

```txt
http://192.168.1.10:8000
```

Catatan:

- Laptop server tetap harus menyala.
- HP/laptop lain harus berada di Wi-Fi yang sama.
- Jika tidak bisa diakses, jalankan `allow-firewall-ports-admin.bat` dengan klik kanan → Run as administrator.
- Frontend berjalan di port 8000 dan WebSocket berjalan di port 8080.


## Update Desain
Versi ini menggunakan tampilan **minimalist UI** dengan layout yang lebih bersih, netral, dan cocok untuk demo/presentasi tanpa nuansa template AI.
