# Smart Notes - Task Manager Application

## Version History

**Current Version:** v1.1.0  
**Previous Version:** v1.0.0

### v1.1.0 (Latest) - Firebase Integration

- **Firebase Authentication** - Login dan register menggunakan Firebase Auth
- **Cloud Firestore** - User data management di cloud
- **Push Notifications** - Deadline reminder dengan flutter_local_notifications
- **Email-based Authentication** - Login menggunakan email (menggantikan username)
- **Real-time Sync** - Auto-sync login state dengan Firebase
- **Modern UI** - Updated auth page dengan Material Design 3

### v1.0.0 - Initial Release

- CRUD Operations untuk notes
- SQLite local database
- Username-based authentication
- Dark mode support
- Search, filter, dan sorting
- Category dan priority management

---

## Informasi Project

**Nama Aplikasi:** Smart Notes / Task Manager  
**Platform:** Mobile (Android & iOS)  
**Framework:** Flutter  
**Database:** SQLite (Local) + Firebase Firestore (Cloud)  
**Authentication:** Firebase Authentication

---

## Demo Aplikasi

<p align="left">
    <img src="docs/demo_light.png" width="200">
    <img src="docs/demo_dark.png" width="200">
</p>

## Deskripsi Aplikasi

Smart Notes adalah aplikasi mobile untuk manajemen catatan dan tugas (task manager) yang dibangun menggunakan Flutter. Aplikasi ini memungkinkan pengguna untuk membuat, mengedit, menghapus, dan mengorganisir catatan dengan berbagai fitur seperti kategori, prioritas, pencarian, filter, dark mode, dan Firebase authentication.

### Fitur Utama

#### v1.1.0 - Firebase Features (Latest)

1. **Firebase Authentication**

   - Email & password authentication
   - Secure cloud-based login system
   - Auto-sync login state dengan authStateChanges
   - Error handling dengan pesan bahasa Indonesia
   - Modern auth UI dengan Material Design 3

2. **Cloud Firestore Integration**

   - User data management di cloud
   - Real-time data synchronization
   - Deadline tracking untuk notes
   - Auto-create user document saat register

3. **Push Notifications**
   - Local notifications untuk deadline reminder
   - Notifikasi H-1 dan hari H deadline
   - Customizable notification time (default 15:59)
   - Permission handling untuk Android 13+
   - Exact alarm scheduling

#### v1.0.0 - Core Features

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

8. **Login System (Deprecated di v1.1.0)**
   - ~~Autentikasi sederhana dengan local database~~
   - Replaced with Firebase Authentication
   - Register dan Login dengan email

---

## Teknologi yang Digunakan

### Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  # Local Database
  sqflite: ^2.3.0 # SQLite database
  path: ^1.8.3 # Path manipulation

  # State Management & Storage
  provider: ^6.1.1 # State management
  shared_preferences: ^2.2.2 # Local storage
  intl: ^0.18.1 # Internationalization

  # Firebase (v1.1.0)
  firebase_core: ^3.8.1 # Firebase core
  firebase_auth: ^5.3.3 # Firebase authentication
  cloud_firestore: ^5.5.2 # Cloud Firestore database

  # Notifications (v1.1.0)
  flutter_local_notifications: ^18.0.1 # Local notifications
  timezone: ^0.9.4 # Timezone support
```

### State Management

- **Provider** - Untuk mengelola state aplikasi secara reaktif

### Database

- **SQLite** - Database lokal untuk menyimpan notes
- **Cloud Firestore** (v1.1.0) - Cloud database untuk user data & deadline tracking

### Authentication

- **Firebase Authentication** (v1.1.0) - Email & password authentication

### Local Storage

- **SharedPreferences** - Untuk menyimpan preferensi user (dark mode)

---

## Cara Penggunaan

### 1. Setup Firebase (v1.1.0)

- Download `google-services.json` dari Firebase Console
- Letakkan file di folder `android/app/`
- Pastikan Firebase project sudah diaktifkan Authentication dan Firestore
- Run `flutter pub get` untuk install dependencies

### 2. Login/Register (v1.1.0 - Updated)

- Buka aplikasi
- Pilih "Register" untuk membuat akun baru (atau tap "Don't have an account? Register")
- Masukkan **email** dan **password** (minimal 6 karakter)
- Setelah register berhasil, otomatis login
- Firebase akan menyimpan session, tidak perlu login ulang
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
