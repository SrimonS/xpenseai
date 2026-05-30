# Expense Tracker App — Project Context

## Project Overview
A Flutter expense tracker app with AI assistant built for a beginner developer.
The app is fully working on Android phone and ready for app store publishing.

## Project Location
```
C:\Users\srimo\OneDrive\Desktop\Expense
```

## Tech Stack
- **Framework:** Flutter 3.44.0 + Dart
- **Database:** sqflite (local SQLite)
- **State Management:** Provider
- **AI Assistant:** Groq API (llama-3.3-70b-versatile model)
- **Currency:** Indian Rupee ₹

## App Features
- Dashboard with monthly total spending
- Spending breakdown by category (Food, Transport, Shopping, Health, Entertainment, Bills, Education, Other)
- Add / Edit / Delete expenses
- Search expenses
- Swipe to delete
- AI Assistant powered by Groq (free)

## Important Files
```
lib/main.dart                          — App entry point
lib/models/expense.dart                — Expense data model
lib/models/chat_message.dart           — Chat message model
lib/database/database_helper.dart      — SQLite database (web uses in-memory)
lib/providers/expense_provider.dart    — State management
lib/services/ai_service.dart           — Groq AI integration
lib/screens/home_screen.dart           — Bottom nav container
lib/screens/dashboard_screen.dart      — Home dashboard
lib/screens/expenses_screen.dart       — Full expense list
lib/screens/add_edit_expense_screen.dart — Add/edit form
lib/screens/chat_screen.dart           — AI chat screen
lib/widgets/expense_list_item.dart     — Reusable expense card
lib/utils/constants.dart               — Colors, categories, icons
lib/utils/formatters.dart              — Date & currency (₹) helpers
```

## API Keys
- Groq API key is hardcoded in `lib/services/ai_service.dart`
- Also stored in `.env` file

## Flutter Commands
```powershell
# Run on Android phone
C:\flutter\bin\flutter.bat run -d 9634715263002E7

# Build debug APK (for testing/sharing via WhatsApp)
C:\flutter\bin\flutter.bat build apk --debug
# APK location: build\app\outputs\flutter-apk\app-debug.apk

# Build release APK (for app store)
C:\flutter\bin\flutter.bat build apk --release

# Build App Bundle (for Play Store)
C:\flutter\bin\flutter.bat build appbundle --release

# Check connected devices
C:\flutter\bin\flutter.bat devices
```

## Known Issues & Fixes
- Flutter not in PATH → use `C:\flutter\bin\flutter.bat` instead of `flutter`
- Git safe directory → run `git config --global --add safe.directory C:/flutter`
- Phone not detected → unplug/replug USB, select "Transfer files", tap Allow on phone
- Groq model decommissioned → update model name in `lib/services/ai_service.dart`

## Current Status (as of May 28, 2026)
- ✅ App fully working on Vivo Android phone (Android 13)
- ✅ All features working including AI assistant (Groq)
- ✅ Debug APK shared via WhatsApp and installed
- ✅ Release APK built successfully → `build\app\outputs\flutter-apk\app-release.apk` (50.9MB)
- ✅ Keystore created → `upload-keystore.jks` (password: expense123, alias: upload)
- ⏳ Not published to any app store yet

## Next Steps
1. ✅ ~~Build release APK~~ — DONE
2. Publish to Amazon Appstore (free) → https://developer.amazon.com/apps-and-games
   - Create free Amazon developer account
   - Click Add New App → Android
   - Upload: `build\app\outputs\flutter-apk\app-release.apk`
   - Fill app details: Title = "Expense Tracker", Category = Finance
   - Add screenshots from phone
   - Submit for review
3. Optional: Publish to Google Play Store ($25 one-time fee)

## Developer Info
- Beginner Flutter developer
- Windows 11, Vivo V2036 phone (Android 13, API 33)
- Flutter installed at C:\flutter
- Android SDK at C:\Users\srimo\AppData\Local\Android\Sdk
