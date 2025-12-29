# Panduan Build APK untuk Quran App

## Masalah yang Ditemukan

Proyek ini menggunakan Flutter 3.38.5 yang memerlukan Android Gradle Plugin (AGP) 8.0+ untuk kompatibilitas penuh dengan Flutter Gradle plugin terbaru.

## Solusi yang Sudah Dicoba

1. ✅ Memperbaiki struktur `build.gradle` - memindahkan `plugins {}` block ke atas
2. ✅ Update ke AGP 8.0.2 dengan Gradle 8.0 dan Kotlin 1.9.0
3. ✅ Update dependencies ke AndroidX (multidex)

## Konfigurasi Saat Ini

- **Flutter**: 3.38.5
- **Android Gradle Plugin**: 8.0.2 (di `android/build.gradle`)
- **Gradle**: 8.0 (di `android/gradle/wrapper/gradle-wrapper.properties`)
- **Kotlin**: 1.9.0 (di `android/build.gradle`)

## Langkah Build APK

### Opsi 1: Build dengan Flutter Command (Direkomendasikan)

```bash
flutter clean
flutter pub get
flutter build apk --release
```

APK akan berada di: `build/app/outputs/flutter-apk/app-release.apk`

### Opsi 2: Build Split APK (untuk mengurangi ukuran)

```bash
flutter build apk --split-per-abi --release
```

Ini akan menghasilkan APK terpisah untuk setiap arsitektur (arm64-v8a, armeabi-v7a, x86_64).

### Opsi 3: Build App Bundle (untuk Google Play Store)

```bash
flutter build appbundle --release
```

## Troubleshooting

Jika masih ada error kompatibilitas:

1. **Pastikan Java/JDK versi 17 atau lebih tinggi terinstall**
   ```bash
   java -version
   ```

2. **Update Flutter ke versi terbaru** (jika memungkinkan)
   ```bash
   flutter upgrade
   ```

3. **Cek environment variables**
   - Pastikan `ANDROID_HOME` atau `ANDROID_SDK_ROOT` sudah diset
   - Pastikan Java/JDK sudah di PATH

4. **Jika error Kotlin plugin**, coba update Kotlin version di `android/build.gradle`:
   ```gradle
   ext.kotlin_version = '1.9.22'
   ```

## File yang Telah Dimodifikasi

1. `android/build.gradle` - Update AGP dan Kotlin version
2. `android/app/build.gradle` - Struktur plugins block, namespace, dependencies
3. `android/gradle/wrapper/gradle-wrapper.properties` - Gradle version

## Catatan Penting

- APK yang dihasilkan menggunakan debug signing key (untuk testing)
- Untuk production, perlu setup signing config di `android/app/build.gradle`
- Pastikan semua dependencies kompatibel dengan Flutter 3.38.5


