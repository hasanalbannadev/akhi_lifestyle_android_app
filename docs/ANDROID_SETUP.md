# Android setup

```bash
flutter pub get
flutter run --dart-define=API_URL=https://api.akhilifestyle.com/api/v1
```

## What is already included
`android/app/src/main/` ships with the manifest (permissions for internet, notifications, boot, and URL queries), `MainActivity.kt`, the **Akhi Lifestyle** label, adaptive/round/legacy launcher icons and the native splash.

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
| No notification with the app fully closed | Alerts come while the app is open or in the background (checked every minute, and on resume). Alerts with the app killed need push (FCM) plus backend support |
| Blank white page in Chrome | the app targets Android; run on an emulator or phone. Web also hits CORS |
| Fonts look different offline | Inter and Poppins download on first run; bundle them under `assets/fonts` for fully offline use |

## Troubleshooting: `compileDebugKotlin` fails with "this and base files have different roots"
This happens on Windows when the project is on one drive (e.g. `D:`) and the Pub cache is on another (`C:`).
To fix it, add this line to `android/gradle.properties`, then run `flutter clean` and `flutter run`:

```
kotlin.incremental=false
```
