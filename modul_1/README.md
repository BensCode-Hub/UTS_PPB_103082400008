# Modul 1. Running Modul

Hasil pengecekan instalasi di macOS (Apple Silicon), 28 Desember 2026.

## Flutter SDK

```
$ flutter --version
Flutter 3.47.7 • channel stable • https://github.com/flutter/flutter.git
Tools • Dart 3.13.5 • DevTools 2.60.0
```

## Git

```
$ git -v
git version 2.50.1 (Apple Git-155)
```

## Flutter Doctor (diringkas)

```
$ flutter doctor
[✓] Flutter (Channel stable, 3.47.7, on macOS 26.6 25G72 darwin-arm64, locale en-ID)
[✗] Android toolchain - develop for Android devices
    ✗ Unable to locate Android SDK.
[!] Xcode - develop for iOS and macOS
    ✗ Xcode installation is incomplete
    ! CocoaPods not installed.
[✓] Chrome - develop for the web
[✓] Connected device (2 available)
[✓] Network resources
```

Android Studio, SDK Manager, dan Virtual Device belum terpasang,
jadi project dijalankan lewat Chrome: `flutter run -d chrome`.
