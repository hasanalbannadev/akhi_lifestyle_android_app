# Android setup

```bash
dart run tool/setup_android.dart   # flutter create (your SDK) + Gradle patch
flutter pub get
flutter run --dart-define=API_URL=https://api.akhilifestyle.com/api/v1
```

## What is already included
`android/app/src/main/` ships with the manifest (permissions for internet, notifications, boot, and URL queries), `MainActivity.kt`, the **Akhi Lifestyle** label, adaptive/round/legacy launcher icons and the native splash. `dart run tool/setup_android.dart` only adds what depends on your Flutter version.

## 2. If you prefer to do the Gradle part by hand
`android/app/build.gradle` (Groovy):

```gradle
android {
  defaultConfig { minSdkVersion 23 }
  compileOptions { coreLibraryDesugaringEnabled true }
}
dependencies { coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4") }
```

`android/app/build.gradle.kts` (Kotlin DSL):

```kotlin
android {
  defaultConfig { minSdk = 23 }
  compileOptions { isCoreLibraryDesugaringEnabled = true }
}
dependencies { coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4") }
```

## 3. Changing the logo later
Replace `assets/images/logo.png`, then regenerate the icons (adaptive foreground, round, legacy, splash) — or ask for the generator script. The Flutter splash reads `assets/images/logo_circle.png`.

## 4. Run
See the top of this page.

## 5. Release build
```bash
keytool -genkey -v -keystore ~/akhi-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias akhi
# create android/key.properties and wire it in android/app/build.gradle (Flutter docs: "Build and release an Android app")
flutter build appbundle --release \
  --dart-define=API_URL=https://api.akhilifestyle.com/api/v1 \
  --dart-define=SHOP_PHONE=01XXXXXXXXX \
  --dart-define=SHOP_WHATSAPP=8801XXXXXXXXX \
  --dart-define=SHOP_MESSENGER=https://m.me/yourpage
```
Keep the keystore and `key.properties` out of git (already in `.gitignore`).

## Troubleshooting
| Symptom | Fix |
| --- | --- |
| Build fails on `desugar` / `java.time` | step 2 is missing |
| No notification appears (Android 13+) | allow notifications for the app; the app asks on first launch |
| Notifications arrive late with the app closed | Android limits background work to ~15 min; battery saver can delay it further. For instant push, add FCM later |
| Blank white page in Chrome | the app targets Android; run on an emulator or phone. Web also hits CORS |
| Fonts look different offline | Inter and Poppins download on first run; bundle them under `assets/fonts` for fully offline use |
