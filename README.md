# Smart Notes - Task Manager Application

## Informasi Project

**Nama Aplikasi:** Smart Notes / Task Manager  
**Platform:** Mobile (Android & iOS)  
**Framework:** Flutter  
**Database:** SQLite (Local)

---

## Demo Aplikasi

<p align="left">
    <img src="docs/demo_light.png" width="200">
    <img src="docs/demo_dark.png" width="200">
</p>

### Link Vidio demo
https://drive.google.com/drive/folders/1ATSMCThgzchfA7G7bGuBPauQP2lZSt8s?usp=sharing

---

## Identitas Mahasiswa

| Data | Keterangan |
|------|------------|
| **Nama** | Doni Setiawan Wahyono |
| **NIM** | 23552011146 |
| **Program Studi** | Teknik Informatika |
| **Fakultas** | Fakultas Industri Kreatif |

---

## Deskripsi Aplikasi

Smart Notes adalah aplikasi mobile untuk manajemen catatan dan tugas (task manager) yang dibangun menggunakan Flutter. Aplikasi ini memungkinkan pengguna untuk membuat, mengedit, menghapus, dan mengorganisir catatan dengan berbagai fitur seperti kategori, prioritas, pencarian, filter, dan dark mode.

### Fitur Utama

1. **CRUD Operations**
   - Create (Tambah catatan baru)
   - Read (Lihat daftar dan detail catatan)
   - Update (Edit catatan yang sudah ada)
   - Delete (Hapus catatan)

2. **Local Database**
   - Menggunakan SQLite untuk penyimpanan data lokal
   - Data persisten bahkan setelah aplikasi ditutup
   - Struktur database relasional

3. **User Interface**
   - Desain modern dengan Material Design 3
   - UI yang rapi dan user-friendly
   - Responsive untuk berbagai ukuran layar

4. **Search & Filter**
   - Pencarian berdasarkan judul dan konten
   - Filter berdasarkan status (All, Done, Not Done)
   - Filter berdasarkan kategori

5. **Kategori & Priority**
   - 5 Kategori: General, Work, Personal, Shopping, Ideas
   - 3 Level Priority: Low, Medium, High
   - Visual indicator dengan warna berbeda

6. **Timestamp & Sorting**
   - Automatic timestamp (Created & Updated)
   - 4 Opsi sorting:
     - Newest First
     - Oldest First
     - Title A-Z
     - Priority High-Low

7. **Dark Mode**
   - Toggle antara Light Mode dan Dark Mode
   - Preferences tersimpan dengan SharedPreferences
   - Auto-apply saat aplikasi dibuka kembali

8. **Login System**
   - Autentikasi sederhana dengan local database
   - Register dan Login
   - Session management

---

## Teknologi yang Digunakan

### Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0              # SQLite database
  path: ^1.8.3                 # Path manipulation
  intl: ^0.18.1                # Internationalization
  provider: ^6.1.1             # State management
  shared_preferences: ^2.2.2   # Local storage
```

### State Management
- **Provider** - Untuk mengelola state aplikasi secara reaktif

### Database
- **SQLite** - Database lokal untuk menyimpan data notes dan users

### Local Storage
- **SharedPreferences** - Untuk menyimpan preferensi user (dark mode, login status)

---

## Cara Penggunaan

### 1. Login/Register
- Buka aplikasi
- Pilih "Register" untuk membuat akun baru
- Masukkan username (minimal 3 karakter) dan password (minimal 4 karakter)
- Setelah register, login dengan akun yang telah dibuat

### 2. Membuat Note
- Tap tombol "New Note" (floating button)
- Isi Title dan Content
- Pilih Category
- Pilih Priority (Low, Medium, High)
- Tap icon ✓ untuk menyimpan

### 3. Melihat dan Mengelola Notes
- Tap pada card note untuk melihat detail
- Centang checkbox untuk menandai sebagai "Done"
- Tap icon pensil untuk mengedit
- Tap icon delete untuk menghapus

### 4. Search & Filter
- Tap icon search (kiri atas) untuk mencari
- Tap chip filter untuk filter berdasarkan status/kategori
- Tap icon sort untuk mengurutkan notes

### 5. Dark Mode
- Tap icon titik tiga (kanan atas)
- Pilih "Dark Mode" atau "Light Mode"

### 6. Logout
- Tap icon titik tiga (kanan atas)
- Pilih "Logout"

---

## Fitur-Fitur Detail

### Database Schema

**Table: notes**
| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER | Primary Key, Auto Increment |
| title | TEXT | Judul note |
| content | TEXT | Isi note |
| category | TEXT | Kategori note |
| priority | INTEGER | Level prioritas (1-3) |
| isDone | INTEGER | Status completion (0/1) |
| createdAt | TEXT | Timestamp pembuatan |
| updatedAt | TEXT | Timestamp update terakhir |

**Table: users**
| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER | Primary Key, Auto Increment |
| username | TEXT | Username (Unique) |
| password | TEXT | Password |

### Color Scheme

**Priority Colors:**
- Low Priority - Green
- Medium Priority - Orange
- High Priority - Red

**Status Colors:**
- Done - Green
- Pending - Grey

---

## Developer

**Nama:** Doni Setiawan Wahyono  
**NIM:** 23552011146  
**Email:** 23552011146@sttbandung.ac.id  
**Program Studi:** Teknik Informatika  
**Fakultas:** Fakultas Industri Kreatif

---

## Lisensi

Project ini dibuat untuk keperluan akademik.

---

**© 2025 Doni Setiawan Wahyono - Teknik Informatika**