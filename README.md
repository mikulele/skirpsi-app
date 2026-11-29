# 🐾 AR Hewan Edukasi - Aplikasi Edukasi Augmented Reality Pengenalan Hewan untuk Anak Usia Dini

Aplikasi Flutter yang menggunakan teknologi Augmented Reality (AR) untuk membantu anak usia dini belajar mengenal berbagai hewan dengan cara yang interaktif dan menyenangkan.

## ✨ Fitur

- 🎨 **UI Ramah Anak**: Desain colorful dan menarik dengan emoji hewan
- 📱 **Augmented Reality**: Tampilkan model 3D hewan dalam AR
- 🔊 **Suara Hewan**: Dengarkan suara khas setiap hewan
- 📚 **Informasi Edukatif**: Pelajari habitat, makanan, dan karakteristik hewan
- 🎯 **Interaktif**: Navigasi mudah dan intuitif untuk anak-anak

## 🚀 Cara Menjalankan

### Prasyarat

- Flutter SDK (3.0.0 atau lebih baru)
- Android Studio / Xcode (untuk Android/iOS development)
- Perangkat Android dengan ARCore support atau iOS dengan ARKit support

### Instalasi

1. Clone atau download repository ini
2. Install dependencies:
```bash
flutter pub get
```

3. Jalankan aplikasi:
```bash
flutter run
```

## 📦 Struktur Proyek

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/
│   └── animal_model.dart    # Model data hewan
└── screens/
    ├── home_screen.dart      # Halaman utama dengan daftar hewan
    ├── animal_detail_screen.dart  # Detail informasi hewan
    └── ar_screen.dart        # Screen AR untuk menampilkan model 3D
```

## 🎮 Cara Menggunakan

1. **Pilih Hewan**: Tap pada kartu hewan di halaman utama
2. **Pelajari Informasi**: Baca deskripsi, habitat, dan makanan hewan
3. **Dengar Suara**: Tap tombol "Dengar Suara" untuk mendengarkan suara hewan
4. **Lihat AR**: Tap tombol "Lihat AR" untuk melihat hewan dalam Augmented Reality
5. **Interaksi AR**: 
   - Arahkan kamera ke permukaan datar
   - Tap layar untuk menempatkan model 3D
   - Geser untuk melihat dari berbagai sudut

## 🐾 Hewan yang Tersedia

- 🦁 Singa
- 🐘 Gajah
- 🐯 Harimau
- 🐼 Panda
- 🦓 Zebra
- 🦒 Jerapah
- 🐴 Kuda
- 🐱 Kucing
- 🐶 Anjing
- 🐰 Kelinci
- 🐦 Burung
- 🐟 Ikan

## 📝 Catatan Implementasi AR

Untuk implementasi AR yang lengkap, Anda perlu:

1. **Model 3D**: Tambahkan file model 3D (format .glb atau .gltf) ke folder `assets/models/`
   - Anda bisa download model gratis dari:
     - [Sketchfab](https://sketchfab.com)
     - [Poly Haven](https://polyhaven.com)
     - [TurboSquid](https://www.turbosquid.com)

2. **File Audio**: Tambahkan file suara hewan ke folder `assets/sounds/`
   - Format: MP3 atau WAV
   - Nama file sesuai dengan property `sound` di model

3. **AR Integration**: 
   - Untuk Android: Gunakan `arcore_flutter_plugin`
   - Untuk iOS: Gunakan `arkit_flutter_plugin`
   - Implementasikan AR view di `ar_screen.dart`

## 🔧 Dependencies

- `arcore_flutter_plugin`: AR support untuk Android
- `arkit_flutter_plugin`: AR support untuk iOS
- `google_fonts`: Font yang menarik
- `audioplayers`: Pemutar audio untuk suara hewan
- `flutter_svg`: Support SVG images
- `cached_network_image`: Optimasi loading gambar

## 📱 Platform Support

- ✅ Android (dengan ARCore)
- ✅ iOS (dengan ARKit)

## 🎯 Target Pengguna

Aplikasi ini dirancang khusus untuk:
- Anak usia dini (3-8 tahun)
- Orang tua yang ingin mengajarkan anak tentang hewan
- Guru PAUD/TK
- Penggemar teknologi edukasi

## 📄 Lisensi

Proyek ini dibuat untuk keperluan edukasi dan skripsi.

## 👨‍💻 Pengembangan

Untuk mengembangkan aplikasi ini lebih lanjut:

1. Tambahkan lebih banyak hewan
2. Implementasikan fitur kuis interaktif
3. Tambahkan animasi pada model 3D
4. Integrasikan dengan database untuk konten dinamis
5. Tambahkan fitur multiplayer AR

---

**Selamat Belajar! 🎓🐾**
