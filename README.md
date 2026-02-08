# 📸 Custom Image Picker

A **modern, customizable image & video picker** for Flutter built on top of `photo_manager`.

This package intentionally exposes **only one public widget**:

```dart
CustomImagePicker
```

Everything else is handled internally, so you get a **simple API**, predictable behavior, and a clean integration experience.

---

## ✨ Features

* 🖼 Pick images and videos from device gallery
* 🔢 Optional multi‑selection with order indicator
* 🔒 Single‑selection mode support
* 🚫 Maximum selection limit support
* ⏱ Video duration formatting (`mm:ss` / `HH:mm:ss`)
* ⚡ Fast thumbnail loading
* 📱 Android 13+ scoped media compatibility
* 🎨 Clean and extensible UI
* 📦 Production‑ready & pub.dev friendly

---

## 🚀 Installation

Add the dependency:

```yaml
dependencies:
  custom_image_picker: ^0.0.1
```

Then run:

```bash
flutter pub get
```

---

## 🔐 Permissions Setup

### ✅ Android

`android/app/src/main/AndroidManifest.xml`

```xml
<!-- Android 13+ -->
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>

<!-- Android 12 and below -->
<uses-permission
    android:name="android.permission.READ_EXTERNAL_STORAGE"
    android:maxSdkVersion="32"/>
```

> ⚠️ Make sure the device or emulator contains gallery images.

---

### ✅ iOS

`ios/Runner/Info.plist`

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs access to your photo library</string>
```

---

## 🧩 Usage

The package exposes **only one widget**: `CustomImagePicker`.

Open it using `Navigator.push`:

```dart
import 'package:custom_image_picker/custom_image_picker.dart';

await Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => CustomImagePicker(
      onDone: (assets) {
        // assets is List<AssetEntity>
        debugPrint('Selected assets: ${assets.length}');
        Navigator.pop(context);
      },
    ),
  ),
);
```

---

## ⚙️ Configuration

```dart
CustomImagePicker(
  multiSelect: true,     // default: true
  maxSelection: 5,       // optional
  onDone: (assets) {},
)
```

### Behavior Rules

* `multiSelect = false`

    * Only one asset can be selected
    * Picker automatically closes on selection

* `multiSelect = true`

    * Enables multiple selection

* `maxSelection = null`

    * Unlimited selection

* `maxSelection = N`

    * Selection limited to `N` assets

---

## 🛣 Roadmap

* Album selector
* Camera tile
* Custom selection badge
* Theme customization
* Gesture‑based preview

---

## 🤝 Contributing

Contributions are welcome.

If you plan to make significant changes, please open an issue first to discuss your idea.

---

## 📄 License

MIT License

---

Made with ❤️ using Flutter
