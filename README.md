# PayWave DEMO — GitHub APK build

Frontend-only fictional Flutter payment UI. No real payments, credentials, or camera access.

## GitHub par APK banayein
1. ZIP extract karein.
2. GitHub par new repository banayein (empty repository).
3. Extracted folder ke **andar ki files** upload karein, including `.github` folder. Repository root mein `pubspec.yaml`, `lib` aur `.github` hone chahiye.
4. Commit changes to main. Push se workflow automatically start hoga.
5. GitHub repository > Actions > Build Android APK > latest successful run.
6. Artifacts section mein `PayWave-DEMO-APK` download karein. ZIP extract karke `app-release.apk` milega.
7. Manual build ke liye Actions > Build Android APK > Run workflow.

Agar Actions disabled hain, Settings > Actions > General mein repository ke liye Actions enable karein (organization restrictions apply). GitHub Actions usage limits may apply.

Workflow Flutter stable and Java 17 use karta hai, Android platform files build ke time generate karta hai. APK debug ke bajay release mode mein build hota hai, default Flutter development signing key ke saath; production distribution ke liye proper signing chahiye. GitHub Actions build is not verified in this environment.

## Local build (optional)
Flutter SDK aur Android SDK install karke project root mein:
```
flutter create --platforms=android --project-name paywave_demo --org com.example --no-pub .
flutter pub get
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

## Files
- `lib/main.dart`: app navigation and screens
- `lib/widgets/ui.dart`: reusable UI components
- `pubspec.yaml`: Flutter dependencies
- `.github/workflows/build-apk.yml`: GitHub Actions APK build
