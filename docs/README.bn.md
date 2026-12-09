# Akhi Lifestyle – Android অ্যাপ (Flutter) · বাংলা গাইড

আপনার ওয়েবসাইট (`akhilifestyle`) ও লাইভ API (`https://api.akhilifestyle.com/api/v1`) এর উপর বানানো কাস্টমার অ্যাপ।
UI রেফারেন্স: `assets/images/ui_reference.png`। স্টেট ম্যানেজমেন্ট: **Riverpod**। প্রতিটি ফিচার **data / domain / presentation** ভাগে, প্রতিটি ফাইল **১৫০ লাইনের কম**।

> ⚠️ এই কোড যে পরিবেশে লেখা হয়েছে সেখানে Flutter SDK ছিল না, তাই **কম্পাইল করে চালানো হয়নি**।
> import, ব্র্যাকেট, ১৫০ লাইন সীমা ও কনস্ট্রাক্টর প্যারামিটার স্ক্রিপ্ট দিয়ে যাচাই করা হয়েছে।
> প্রথমবার `flutter analyze` চালিয়ে যা ছোটখাটো এরর আসে ঠিক করে নিন।

## ১. প্রজেক্ট চালু করা (Flutter 3.24+ লাগবে)
```bash
flutter create --org com.akhilifestyle --project-name akhi_lifestyle --platforms=android akhi_tmp
# akhi_tmp/android ফোল্ডারটা এই প্রজেক্টে কপি করুন (android/ নেই বলে):
cp -r akhi_tmp/android ./android && rm -rf akhi_tmp
flutter pub get
flutter run --dart-define=API_URL=https://api.akhilifestyle.com/api/v1 \
            --dart-define=SHOP_PHONE=01XXXXXXXXX \
            --dart-define=SHOP_WHATSAPP=01XXXXXXXXX \
            --dart-define=SHOP_MESSENGER=https://m.me/yourpage
```
(`SHOP_*` না দিলে সাপোর্ট পেজ ব্যাকএন্ডের `/shop/info` থেকে নেয়।)

## ২. Android সেটআপ (একবার)
`android/app/src/main/AndroidManifest.xml` এ `<manifest>` এর ভেতরে:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
```
`android/app/build.gradle` (বা `.kts`):
```gradle
android {
  defaultConfig { minSdkVersion 23 }
  compileOptions {
    coreLibraryDesugaringEnabled true
    sourceCompatibility JavaVersion.VERSION_1_8
    targetCompatibility JavaVersion.VERSION_1_8
  }
}
dependencies { coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.0.4' }
```
অ্যাপ আইকন: `assets/images/logo.png` দিয়ে `flutter_launcher_icons` ব্যবহার করতে পারেন।

## ৩. লোকাল নোটিফিকেশন কীভাবে কাজ করে
- `NotificationChecker` অর্ডার, রিটার্ন ও সাপোর্ট মেসেজ API থেকে এনে আগের স্ন্যাপশটের সাথে মেলায়; বদলালে **লোকাল নোটিফিকেশন** দেখায় (যেমন "Your order #AL123456 is shipped!").
- অ্যাপ খোলা থাকলে প্রতি ৬০ সেকেন্ডে ও অ্যাপে ফিরলে চেক হয়।
- অ্যাপ বন্ধ থাকলে WorkManager প্রতি ~১৫ মিনিটে চালায় (Android এর সর্বনিম্ন সীমা; ব্যাটারি সেভার থামালে দেরি হতে পারে)।
- নোটিফিকেশনে ট্যাপ করলে সংশ্লিষ্ট স্ক্রিন খোলে। Settings এ চালু/বন্ধ টগল আছে।
- তাৎক্ষণিক পুশ চাইলে পরে FCM যোগ করতে হবে (ব্যাকএন্ডে ডিভাইস টোকেন endpoint লাগবে)।

## ৪. ফোল্ডার
```
lib/core/        config, network (Dio), storage, theme, router, widgets, utils
lib/features/<feature>/{domain,data,presentation}
  auth · home · catalog · product · reviews · wishlist · offers · cart
  checkout · payments · orders · returns · account · notifications · support
  splash · onboarding · shell
```
UI এর সব লেখা ইংরেজি (ডিজাইন অনুযায়ী); স্ট্যাটাস লেবেল `core/constants/app_strings.dart` এ এক জায়গায়।

## ৫. ডিজাইন থেকে যা আলাদা (API/ফাংশনের কারণে)
- ডিজাইনে সাইজ (S/M/L/XL) আছে, কিন্তু ব্যাকএন্ডে সাইজের ফিল্ড নেই (শুধু **কালার**) → কালার চিপ। সাইজ API তে যোগ হলে অ্যাপে বসানো যাবে।
- Categories এর "(1245)" সংখ্যা প্রতিটি ক্যাটাগরির প্রোডাক্ট total থেকে আনা হয়।
- সাপোর্টে অতিরিক্ত "Live Chat" (ওয়েবের চ্যাট API)।
- প্রোফাইল মেনুতে ডিজাইনের ৭টি সারিই আছে; Notifications, My Reviews, Offers, Track Order বাঁ দিকের ☰ ড্রয়ারে।
- Onboarding এর Skip গেস্ট হিসেবে Home এ নেয়; লগইন ছাড়াই ব্রাউজিং/কার্ট চলে, চেকআউটে লগইন লাগে।

## ৬. টেস্ট
`flutter test` — বিস্তারিত `test/README.md` এ। ইংরেজি মূল README: `README.md`।
