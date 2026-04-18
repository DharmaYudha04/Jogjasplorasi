# Jogjasplorasi

A modern Flutter mobile app concept for a Yogyakarta smart tour guide with local nuance, glassmorphism-inspired UI, fun facts, quiz game, converters, notifications, LBS, biometric login, and local persistence.

## Included
- Manual login + register with SHA-256 password hashing, local session, and biometric login toggle
- Bottom navigation: Home, Explore, Profile, Saran & Kesan, Logout
- Explore destinations with search, category filters, fun facts, favorites, and map launching
- Home recommendations, nearby destination simulation, weather, daily suggestions, shake-to-surprise
- Currency converter (IDR, USD, EUR)
- Time converter (WIB, WITA, WIT, London)
- AI assistant screen with local smart replies and service stub for future API integration
- Jogja cultural quiz mini game
- Local notifications demo
- Responsive layouts for phone/tablet
- Local database/persistence using Hive + SharedPreferences + SecureStorage

## Notes
- This project is intentionally built to be demo-friendly and easy to extend.
- Google Sign-In is not enabled by default to stay safer with the assignment requirement. A placeholder section is included in the login screen for future extension.
- SF Pro is **not bundled**. The theme uses a system-oriented clean typography approach. You can add a licensed font manually later.

## Run
1. Install Flutter SDK
2. Run `flutter pub get`
3. Run `flutter run`

## Optional next improvements
- Replace mock AI with a real LLM API
- Replace mock destination data with backend/API data
- Add Google Sign-In later if your lecturer approves it
- Add more destination photos/assets
