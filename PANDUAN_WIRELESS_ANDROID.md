# 📱 Panduan Wireless Debugging untuk Android

## 🎯 Tujuan
Mengaktifkan wireless debugging agar Android device bisa terhubung ke Flutter tanpa kabel USB.

## 📋 Prasyarat
- Android device dengan Android 11 (API 30) atau lebih baru
- Android device dan komputer harus berada di jaringan WiFi yang sama
- Developer Options sudah diaktifkan di Android device

---

## 🔧 Langkah-Langkah

### 1. Aktifkan Developer Options (Jika Belum)

1. Buka **Settings** di Android device
2. Scroll ke bawah, tap **About phone**
3. Tap **Build number** sebanyak **7 kali** sampai muncul pesan "You are now a developer!"
4. Kembali ke Settings, sekarang ada menu **Developer options**

### 2. Aktifkan Wireless Debugging

1. Buka **Settings** → **Developer options**
2. Scroll ke bawah, cari **Wireless debugging**
3. Tap **Wireless debugging** untuk mengaktifkan
4. Tap **Wireless debugging** lagi untuk masuk ke menu detail

### 3. Pair Device dengan Komputer

Ada 2 cara untuk pairing:

#### **Cara A: Menggunakan Pairing Code (Disarankan)**

1. Di menu **Wireless debugging**, tap **Pair device with pairing code**
2. Akan muncul:
   - **IP address dan port** (contoh: `192.168.1.100:12345`)
   - **Pairing code** (6 digit angka)

3. Di komputer, jalankan perintah:
   ```bash
   adb pair <IP_ADDRESS>:<PORT>
   ```
   Contoh:
   ```bash
   adb pair 192.168.1.100:12345
   ```

4. Ketika diminta, masukkan **pairing code** yang muncul di device
5. Setelah berhasil, akan muncul pesan "Successfully paired"

#### **Cara B: Menggunakan QR Code**

1. Di menu **Wireless debugging**, tap **Pair device with QR code**
2. Scan QR code yang muncul dengan aplikasi scanner
3. Ikuti instruksi yang muncul

### 4. Connect Device via ADB

Setelah pairing berhasil:

1. Di menu **Wireless debugging**, lihat **IP address dan port** di bagian "IP address & Port"
   - Contoh: `192.168.1.100:37095`

2. Di komputer, jalankan:
   ```bash
   adb connect <IP_ADDRESS>:<PORT>
   ```
   Contoh:
   ```bash
   adb connect 192.168.1.100:37095
   ```

3. Verifikasi koneksi:
   ```bash
   adb devices
   ```
   Seharusnya muncul device dengan status "device"

### 5. Verifikasi di Flutter

Jalankan:
```bash
flutter devices
```

Device Android Anda seharusnya muncul dengan status "wireless" atau "mobile".

---

## 🚀 Quick Commands

### Setup ADB Path (Pertama Kali)

Jika `adb` tidak ditemukan, tambahkan ke PATH:

```bash
# Untuk macOS (tambahkan ke ~/.zshrc atau ~/.bash_profile)
export PATH="$HOME/Library/Android/sdk/platform-tools:$PATH"

# Atau gunakan full path langsung:
/Users/octamiraz/Library/Android/sdk/platform-tools/adb devices
```

### Commands ADB

```bash
# Cek device yang terhubung
adb devices

# Pair device (gunakan IP dan port dari pairing code)
adb pair <IP>:<PORT>

# Connect device (gunakan IP dan port dari wireless debugging)
adb connect <IP>:<PORT>

# Disconnect device
adb disconnect <IP>:<PORT>

# Disconnect semua
adb disconnect

# Cek Flutter devices
flutter devices
```

### Menggunakan Full Path (Jika ADB tidak di PATH)

```bash
# Ganti semua perintah 'adb' dengan:
/Users/octamiraz/Library/Android/sdk/platform-tools/adb

# Contoh:
/Users/octamiraz/Library/Android/sdk/platform-tools/adb devices
/Users/octamiraz/Library/Android/sdk/platform-tools/adb pair <IP>:<PORT>
/Users/octamiraz/Library/Android/sdk/platform-tools/adb connect <IP>:<PORT>
```

---

## ⚠️ Troubleshooting

### Device tidak muncul di `flutter devices`

1. **Pastikan ADB terhubung**:
   ```bash
   adb devices
   ```
   Jika tidak muncul, coba:
   ```bash
   adb kill-server
   adb start-server
   adb devices
   ```

2. **Restart ADB server**:
   ```bash
   adb kill-server
   adb start-server
   ```

3. **Cek koneksi WiFi**:
   - Pastikan device dan komputer di WiFi yang sama
   - Coba disconnect dan reconnect WiFi

4. **Restart Wireless Debugging**:
   - Matikan Wireless debugging di device
   - Hidupkan lagi
   - Pair ulang jika perlu

### Error: "cannot connect to"

1. **Cek firewall**: Pastikan firewall tidak memblokir koneksi
2. **Cek IP address**: Pastikan IP address masih sama (bisa berubah jika reconnect WiFi)
3. **Coba disconnect dan connect lagi**:
   ```bash
   adb disconnect
   adb connect <IP>:<PORT>
   ```

### Pairing code expired

- Pairing code hanya valid selama beberapa menit
- Jika expired, tutup dan buka lagi menu "Pair device with pairing code"
- Dapatkan pairing code baru

### Device terputus setelah beberapa saat

- Ini normal jika device sleep atau WiFi terputus
- Cukup reconnect dengan:
  ```bash
  adb connect <IP>:<PORT>
  ```

---

## 💡 Tips

1. **Simpan IP dan Port**: Setelah pairing, IP dan port untuk connect biasanya tetap sama selama di WiFi yang sama
2. **Auto-connect Script**: Buat script untuk auto-connect:
   ```bash
   # save sebagai connect-android.sh
   #!/bin/bash
   adb connect 192.168.1.100:37095
   flutter devices
   ```

3. **Cek Status**: Selalu cek `adb devices` sebelum menjalankan `flutter run`

4. **Alternatif**: Jika wireless debugging tidak berfungsi, gunakan USB debugging sebagai alternatif

---

## 📝 Catatan Penting

- ⚠️ **Keamanan**: Wireless debugging hanya aktif saat Developer Options aktif
- ⚠️ **Jaringan**: Device dan komputer harus di WiFi yang sama
- ⚠️ **Android Version**: Hanya Android 11+ yang mendukung wireless debugging
- ⚠️ **Stabilitas**: Koneksi wireless bisa lebih lambat dan kurang stabil dibanding USB

---

## 🔄 Untuk Android Versi Lama (< Android 11)

Jika Android device Anda versi lama (Android 10 atau lebih rendah):

1. Aktifkan **USB debugging** via USB
2. Connect device via USB
3. Jalankan:
   ```bash
   adb tcpip 5555
   ```
4. Disconnect USB
5. Cari IP address device (Settings → About phone → Status → IP address)
6. Connect via WiFi:
   ```bash
   adb connect <IP_ADDRESS>:5555
   ```

---

**Selamat Mencoba! 🚀**
