# Hawa Hawa - Quick Start Guide

## 🚀 How to Run the App

### Prerequisites
- Flutter SDK installed (3.10.1+)
- Firebase account set up (ammaribnanas2007@gmail.com)
- Android emulator/device OR iOS simulator/device

### Quick Start

```bash
# 1. Navigate to project
cd "c:\ITU\BSAI-24056-Semester-3\Mobile App Dev\FInal Project 3\hawahawa"

# 2. Install dependencies
flutter pub get

# 3. Run on Android (emulator or device)
flutter run -d android

# OR Run on iOS (simulator or device)
flutter run -d ios

# OR Run on Web
flutter run -d chrome

# OR Run on Windows
flutter run -d windows
```

---

## 📱 First Time Setup (In App)

### 1. **Create Account**
- Click "Sign Up" on login screen
- Enter Email, Password, Display Name, Username
- Account created in Firebase

### 2. **Select Location**
- Allow location permission (recommended)
- OR manually select location from settings
- Three options:
  - Use GPS Location (auto-detect)
  - Select from Map
  - Search Location

### 3. **View Weather**
- See current weather data
- Pull up forecast menu (bottom right)
- View hourly and daily forecasts

---

## ⚙️ Key Features

### Main Screen
- **Top Right Buttons:**
  - 🔄 Refresh weather
  - ⚙️ Settings
  - 🎨 Customizer
  - ❓ Help

- **Bottom:** Pull up forecast menu

- **Swipe:** L-to-R for Zen Mode, R-to-L to exit

### Settings
- Temperature unit (°C/°F)
- Wind speed unit (m/s, km/h, mph)
- Distance unit (km, miles)
- Time format (12h, 24h)
- Background mode (Realtime, Custom, Static)
- **Location Management:**
  - GPS Location button
  - Map Picker
  - Location Search

### Customizer
- Cloud Density slider
- Rain Intensity slider
- Wind Speed slider
- Particle Count slider
- Animation Speed slider
- Gradient Color Pickers (RGB sliders for top and bottom)
- Color preview
- Full gradient preview
- Save/Load presets

### Zen Mode
- Swipe LEFT-TO-RIGHT to activate
- Swipe RIGHT-TO-LEFT to exit
- TAP screen to exit
- All UI hidden, only weather background visible

---

## 🔐 Test Accounts

**Recommended:** Create your own account
- Email: test@example.com
- Password: Test123!
- Username: testuser
- Display Name: Test User

---

## 📊 Settings Reference

| Setting | Options |
|---------|---------|
| Temperature | Celsius (°C), Fahrenheit (°F) |
| Wind Speed | m/s, km/h, mph |
| Distance | Kilometers, Miles |
| Time | 24 Hour, 12 Hour (AM/PM) |
| Background | Realtime, Custom Gradient, Static |

---

## 🎮 Controls

| Action | Effect |
|--------|--------|
| Swipe L-to-R | Enter Zen Mode |
| Swipe R-to-L | Exit Zen Mode |
| Tap Screen | Exit Zen Mode |
| Pull up from bottom | Show Forecast Menu |
| Settings button | Open Settings |
| Customizer button | Open Customizer |
| Help button | Show Help |
| Refresh button | Update Weather |

---

## 🔧 Build & Distribution

### Build APK (for Android)
```bash
flutter build apk --release
# Output: build/app/outputs/apk/release/app-release.apk
```

### Build App Bundle (for Play Store)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### Build iOS
```bash
flutter build ios --release
# Output: build/ios/iphoneos/
```

### Build Windows
```bash
flutter build windows --release
# Output: build/windows/runner/Release/
```

---

## 🐛 Troubleshooting

### App won't build
```bash
flutter clean
flutter pub get
flutter analyze
```

### Location permission denied
- The app still works
- Go to Settings → Location Management
- Try "Search Location" or "Select from Map"

### No internet
- Weather displays cached data
- All other features work normally

### Firebase errors
- Verify Firebase project: **qafh-mad-project**
- Check account: **ammaribnanas2007@gmail.com**
- Ensure google-services.json in android/app/

---

## 📞 Support

All features documented in app's **Help Screen**  
See **FINAL_IMPLEMENTATION_COMPLETE.md** for full documentation

---

## ✅ Pre-Presentation Checklist

- [ ] Created Firebase account
- [ ] Ran `flutterfire configure`
- [ ] `flutter pub get` successful
- [ ] `flutter analyze` shows no errors
- [ ] Created test account
- [ ] Selected a location
- [ ] Viewed weather data
- [ ] Tested settings changes
- [ ] Tried customizer colors
- [ ] Activated Zen Mode
- [ ] Reviewed help screen

**Status: READY TO PRESENT** 🎉
