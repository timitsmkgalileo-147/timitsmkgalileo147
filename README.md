# Face Attendance System — Enterprise Max v2.1 (Laravel 12)

Sistem Absensi Pengenalan Wajah Real-Time Berbasis AI untuk **SMK Galileo Kab. Bogor** menggunakan **Laravel 12 (PHP 8.2+)** + **MySQL / MariaDB** + **Blade Templates** + **Python/OpenCV (YuNet DNN + SFace 128-D Deep Learning)**.

## Arsitektur Laravel
- **Framework**: Laravel 12 (`bootstrap/app.php`, `artisan`, `config/*`, `routes/web.php`, `routes/api.php`)
- **ORM & Database**: Eloquent Models (`app/Models/*`) & idempotent Migrations (`database/migrations/*`) terhubung langsung ke MySQL `face_attendance_db`
- **Authentication & RBAC**: Laravel Session Auth (`Illuminate\Support\Facades\Auth`) + Custom Middleware `rbac:<permission>` & `external.api` (`X-Api-Key` / `Bearer`)
- **Views**: Laravel Blade (`resources/views/layouts/base.blade.php`, `layouts/admin.blade.php`, serta seluruh halaman modul & template ekspor Excel/PDF)
- **Services**: Laravel `Http` client untuk jembatan OpenCV AI (`PythonAiBridge`) dan WhatsApp Gateway (`WhatsAppService`), serta `SettingStore`, `ShiftScheduleService`, `AuditService`, dan `MediaUrl`
- **AI Engine**: Microservice Python Flask + OpenCV YuNet/SFace (`ai_service/app.py`, port `5000`)

## Menjalankan Aplikasi

### Opsi 1: Laravel Artisan Development Server
```bash
C:\xamppp\php\php.exe artisan serve
```
Buka: `http://127.0.0.1:8000`

### Opsi 2: XAMPP Apache + MySQL + Python AI
Jalankan `start_all_services.bat` atau buka langsung:
- Live Face Scanning (Kios): `http://localhost/face-attendance-enterprise/kiosk`
- Dashboard Administrator: `http://localhost/face-attendance-enterprise/dashboard`
- Mobile Attendance (PWA): `http://localhost/face-attendance-enterprise/mobile`

### Perintah Laravel Penting
```bash
# Cek daftar seluruh route Web & API
C:\xamppp\php\php.exe artisan route:list

# Jalankan migrasi aman (idempotent)
C:\xamppp\php\php.exe artisan migrate

# Jalankan automated tests (PHPUnit)
C:\xamppp\php\php.exe artisan test
```

## Fitur Lengkap (18 Modul Enterprise)
1. **Live Face Scanning (Halaman Utama Operator)** — Deteksi bounding box & 5-point landmarks real-time OpenCV, anti-spoofing, timer pemindaian, profil siswa otomatis, TTS suara Bahasa Indonesia, dan pencegahan absensi ganda.
2. **Dashboard Administrator & Live Monitoring** — Statistik Hadir, Belum Hadir, Terlambat, Izin/Sakit, Wajah Terdaftar, 3 grafik Chart.js interaktif, dan peringkat disiplin kelas.
3. **Mobile Attendance & PWA** — Antarmuka responsif HP dengan kamera depan/belakang, riwayat pribadi, pengajuan izin mandiri, serta installable PWA.
4. **Registrasi Biometrik Multi-Pose OpenCV** — Pengambilan 1–3 sudut wajah (Depan/Kiri/Kanan), ekstraksi 128-D SFace, dan manajemen privasi.
5. **Manajemen Siswa, Guru, Kelas Unggulan/Reguler (A–G) & 7 Jurusan** — Termasuk Impor Massal dari Word (`.docx`), Excel (`.xlsx`), PDF, CSV, dan Copy-Paste.
6. **Kartu Pelajar Digital & QR Code Cadangan** — Tanda tangan HMAC-SHA256 & cetak PDF.
7. **Jadwal 2 Sesi (Pagi/Siang) + Aturan Khusus Jumat + Kalender Libur**.
8. **Izin, Sakit, Cuti & Tugas Luar** — Approval otomatis sinkron ke tabel `attendances`.
9. **Laporan Harian & Rekap Bulanan + Ekspor Excel (`.xls`), CSV & PDF Resmi Kop Sekolah**.
10. **Riwayat Scan Wajah, Log WhatsApp, Audit Log Keamanan & Pusat Notifikasi**.
11. **Backup (`mysqldump`) & Restore Database MySQL** langsung dari panel Admin.
12. **Role-Based Access Control (RBAC)** — 5 Role & matriks 15 Permission dinamis.
13. **Studio Tema (Dark/Light + Color Pickers) & Pengaturan Suara/WhatsApp Gateway**.
14. **External REST API** dengan middleware `X-Api-Key` / `Authorization: Bearer`.
