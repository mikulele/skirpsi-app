# 📱 Panduan Instalasi Aplikasi AR Hewan Edukasi

## Prasyarat

Sebelum memulai, pastikan Anda telah menginstall:

1. **Flutter SDK** (versi 3.0.0 atau lebih baru)
   - Download dari: https://flutter.dev/docs/get-started/install
   - Verifikasi instalasi: `flutter doctor`

2. **Android Studio** (untuk Android development)
   - Download dari: https://developer.android.com/studio
   - Install Android SDK dan emulator

3. **Xcode** (untuk iOS development - hanya macOS)
   - Download dari App Store
   - Install Command Line Tools

## Langkah Instalasi

### 1. Clone atau Download Proyek

```bash
cd "/Users/octamiraz/Documents/SKRIPSI FILE"
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Setup Assets

Pastikan folder assets sudah ada:
- `assets/images/` - untuk gambar hewan
- `assets/models/` - untuk model 3D (.glb atau .gltf)
- `assets/sounds/` - untuk file audio suara hewan (.mp3 atau .wav)
- `assets/icons/` - untuk icon aplikasi

### 4. Setup Android (untuk AR)

Edit file `android/app/build.gradle`:

```gradle
android {
    defaultConfig {
        minSdkVersion 24  // ARCore memerlukan minimum SDK 24
    }
}
```

Tambahkan permission di `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-feature android:name="android.hardware.camera.ar" android:required="true" />
```

### 5. Setup iOS (untuk AR)

Edit file `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>Aplikasi memerlukan akses kamera untuk menampilkan AR</string>
<key>ARKitUsageDescription</key>
<string>Aplikasi memerlukan ARKit untuk menampilkan model 3D hewan</string>
```

### 6. Jalankan Aplikasi

**Untuk Android:**
```bash
flutter run
```

**Untuk iOS:**
```bash
flutter run -d ios
```

## Menambahkan Model 3D

1. Download model 3D hewan dalam format `.glb` atau `.gltf`
2. Simpan di folder `assets/models/`
3. Update path di `lib/models/animal_model.dart` sesuai nama file

Sumber model 3D gratis:
- Sketchfab: https://sketchfab.com
- Poly Haven: https://polyhaven.com
- Google Poly (arsip): https://poly.google.com

## Menambahkan File Audio

1. Download atau rekam suara hewan
2. Simpan dalam format `.mp3` atau `.wav`
3. Simpan di folder `assets/sounds/`
4. Nama file harus sesuai dengan property `sound` di model (contoh: `roar.mp3`, `meow.mp3`)

## Troubleshooting

### Error: AR tidak berfungsi
- Pastikan perangkat mendukung ARCore (Android) atau ARKit (iOS)
- Periksa permission kamera sudah diberikan
- Pastikan SDK minimum sudah sesuai

### Error: Dependencies tidak ditemukan
```bash
flutter clean
flutter pub get
```

### Error: Build failed
```bash
flutter clean
cd android && ./gradlew clean && cd ..
flutter pub get
flutter run
```

## Catatan Penting

- Aplikasi ini memerlukan perangkat fisik untuk menguji fitur AR (emulator tidak mendukung AR)
- Pastikan perangkat memiliki kamera yang berfungsi
- Beberapa model 3D mungkin berukuran besar, pastikan ukuran file tidak melebihi batas aplikasi

---

**Selamat Mencoba! 🚀**
