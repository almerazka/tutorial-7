# Tutorial 7 Game Development 2025/2026 Genap

## Implementasi Mekanika Interaksi & UI Dasar

Pada proyek ini saya mengembangkan game 3D sederhana dengan fokus pada interaksi item, variasi pergerakan karakter, serta sistem UI dasar untuk alur permainan.

Mekanika yang saya implementasikan ada:
- **Pick Up Item & Inventory System** (diamond bisa diambil dan masuk ke inventori)
- **Sprinting & Crouching** (kecepatan berbeda antara jalan, lari, dan jongkok)
- **Switch Animation** (tombol/switch punya animasi on/off)
- **Diamond Animation** (diamond bergerak naik-turun dan bergeser)
- **Level 2** dengan obstacle dan finish berbeda dari level 1
- **HUD + Main Menu + Win/Lose Screen**

## Proses Pengerjaan

1. Membuat **sistem inventori** berbasis `CanvasLayer` dan `TextureRect` sebagai slot, lalu menghubungkannya dengan item di level.
2. Mengubah **Diamond** agar memiliki logika pickup menggunakan `Area3D` dan menambahkan animasi sederhana (bobbing & sway) menggunakan `sin()` di `_process`.
3. Menambahkan **fitur sprint dan crouch** pada player dengan variasi kecepatan dan perubahan posisi kamera saat jongkok.
4. Menambahkan **animasi switch** menggunakan tween saat tombol diaktifkan atau dimatikan.
5. Mendesain **Level 2** sebagai variasi dari level pertama, dengan obstacle dan garis finish yang berbeda.
6. Membuat **HUD dan UI scene terpisah** (Main Menu, Win Screen, Lose Screen) serta mengatur transisi antar scene.
7. Menyambungkan semua bagian agar flow game rapi: start dari menu, menang/kalah menampilkan screen yang sesuai, dan level bisa dipilih dari menu.

## Ringkasan Implementasi

- Interaksi item memakai **Area3D** dan group `inventory` untuk menambahkan item ke slot.
- UI inventori menampilkan slot yang terisi (warna/ikon).
- Player memiliki tiga mode kecepatan: **normal**, **sprint**, dan **crouch**.
- UI menu dan layar win/lose dibuat agar alur gameplay jelas dan terstruktur.

Secara keseluruhan, tutorial ini membantu saya memahami pengelolaan **interaksi objek**, **UI inventori**, serta **alur level dan menu** dalam game 3D sederhana.
