# Solusi Build APK - Masalah Java Version

## 🔴 Masalah yang Ditemukan

**Java Version: 1.7.0_79 (Java 7)** - Versi ini terlalu lama!

Android Gradle Plugin 8.0+ **MEMERLUKAN Java 17 atau lebih tinggi**.

## ✅ Solusi

### 1. Install Java 17 atau Lebih Tinggi

Anda perlu menginstall Java 17 (LTS) atau Java 21 (LTS terbaru).

#### Opsi A: Download dari Oracle
- Download Java 17 dari: https://www.oracle.com/java/technologies/downloads/#java17
- Atau Java 21: https://www.oracle.com/java/technologies/downloads/#java21

#### Opsi B: Menggunakan OpenJDK (Gratis)
- Download dari: https://adoptium.net/
- Pilih Java 17 atau Java 21 LTS
- Install sesuai OS Anda (Windows)

### 2. Set JAVA_HOME Environment Variable

Setelah install Java baru:

1. Buka **System Properties** → **Environment Variables**
2. Edit atau buat variable `JAVA_HOME`:
   - Path contoh: `C:\Program Files\Java\jdk-17` (sesuaikan dengan lokasi install)
3. Edit variable `Path`:
   - Tambahkan: `%JAVA_HOME%\bin`
   - Pastikan ini di atas path Java lama

### 3. Verifikasi Java Version

Buka terminal baru dan jalankan:
```bash
java -version
```

Harus menampilkan Java 17 atau lebih tinggi, contoh:
```
java version "17.0.x" atau "21.0.x"
```

### 4. Setelah Java Diupdate, Build APK

```bash
flutter clean
flutter pub get
flutter build apk --release
```

## 📋 Konfigurasi Saat Ini (Sudah Benar)

Setelah Java diupdate, konfigurasi berikut sudah siap:

- ✅ **Android Gradle Plugin**: 8.1.0
- ✅ **Gradle**: 8.3
- ✅ **Kotlin**: 1.9.22
- ✅ **Namespace**: com.qurantype.quranapp
- ✅ **Dependencies**: AndroidX

## 🚀 Setelah Java Diupdate

APK akan berada di:
```
build/app/outputs/flutter-apk/app-release.apk
```

## ⚠️ Catatan Penting

1. **Restart terminal/IDE** setelah install Java baru
2. **Pastikan JAVA_HOME** mengarah ke Java versi baru
3. Jika masih error, cek dengan: `echo %JAVA_HOME%` (Windows)

## 🔧 Alternatif: Gunakan Java dari Flutter

Flutter biasanya sudah include Java, tapi mungkin perlu dikonfigurasi. Cek:
```bash
flutter doctor -v
```

Lihat bagian "Java binary" untuk melihat Java yang digunakan Flutter.


