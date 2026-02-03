# Setup Guide

Complete setup instructions for the Google Sheets Flutter App.

## Prerequisites

- Flutter SDK (3.0.0 or higher)
- Android Studio / Xcode (for iOS)
- Firebase account
- Google Cloud account
- Stripe account (for payments)
- PayPal account (for payments)

## Step 1: Clone and Install

```bash
# Install Flutter dependencies
flutter pub get

# Verify Flutter installation
flutter doctor
```

## Step 2: Firebase Setup

### 2.1 Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Enter project name
4. Enable Google Analytics (optional)
5. Create project

### 2.2 Add Android App

1. Click "Add app" → Android
2. Package name: `com.example.google_sheets_app` (change to your package)
3. Download `google-services.json`
4. Place in `android/app/`

### 2.3 Add iOS App

1. Click "Add app" → iOS
2. Bundle ID: `com.example.googleSheetsApp` (change to your bundle ID)
3. Download `GoogleService-Info.plist`
4. Place in `ios/Runner/`

### 2.4 Enable Authentication

1. Go to Authentication → Sign-in method
2. Enable:
   - Email/Password
   - Google Sign-In
3. Configure OAuth consent screen for Google Sign-In

### 2.5 Enable Cloud Messaging

1. Go to Cloud Messaging
2. Note your Server Key (for Make.com)
3. Enable Cloud Messaging API

## Step 3: Google Sheets API Setup

### 3.1 Create Google Cloud Project

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create new project or select existing
3. Enable Google Sheets API

### 3.2 Create Credentials

1. Go to APIs & Services → Credentials
2. Create OAuth 2.0 Client ID
3. Application type: Android / iOS
4. Download credentials JSON
5. Place in `assets/config/google_sheets_credentials.json`

### 3.3 Get Spreadsheet ID

1. Open your Google Sheet
2. URL format: `https://docs.google.com/spreadsheets/d/SPREADSHEET_ID/edit`
3. Copy `SPREADSHEET_ID`
4. Update in `lib/core/constants/app_constants.dart`

## Step 4: Payment Setup

### 4.1 Stripe

1. Sign up at [Stripe](https://stripe.com/)
2. Get API keys from Dashboard
3. Update in `lib/core/constants/app_constants.dart`:
   ```dart
   static const String stripePublishableKey = 'pk_test_...';
   ```

### 4.2 PayPal

1. Sign up at [PayPal Developer](https://developer.paypal.com/)
2. Create app
3. Get Client ID
4. Update in `lib/core/constants/app_constants.dart`:
   ```dart
   static const String paypalClientId = 'your_client_id';
   ```

### 4.3 Google Pay

1. Follow [Google Pay setup guide](https://developers.google.com/pay/api/android/guides/setup)
2. Configure merchant ID
3. Test in sandbox mode first

## Step 5: Configure App

### 5.1 Update Package Name (Android)

1. Edit `android/app/build.gradle`:
   ```gradle
   applicationId "com.yourcompany.googlesheetsapp"
   ```

2. Update package in `MainActivity.kt`

### 5.2 Update Bundle ID (iOS)

1. Edit `ios/Runner.xcodeproj/project.pbxproj`
2. Change `PRODUCT_BUNDLE_IDENTIFIER`

### 5.3 Update App Constants

Edit `lib/core/constants/app_constants.dart`:
```dart
static const String defaultSpreadsheetId = 'YOUR_SPREADSHEET_ID';
static const String stripePublishableKey = 'YOUR_STRIPE_KEY';
static const String paypalClientId = 'YOUR_PAYPAL_ID';
```

## Step 6: Build and Run

### Android

```bash
# Run on connected device/emulator
flutter run

# Build release APK
flutter build apk --release

# Build release App Bundle
flutter build appbundle --release
```

### iOS

```bash
# Install pods
cd ios && pod install && cd ..

# Run on connected device/simulator
flutter run

# Build for release
flutter build ios --release
```

## Step 7: Make.com Integration

See `make.com/README.md` for detailed Make.com automation setup.

Key points:
1. Set up RSS feed monitoring
2. Configure ChatGPT content generation
3. Set up Google Sheets write operations
4. Configure push notification webhooks

## Step 8: Testing

### Test Authentication

1. Test email/password registration
2. Test email/password login
3. Test Google Sign-In
4. Test password reset

### Test Google Sheets

1. Verify sheet data loads
2. Test real-time updates
3. Verify data formatting

### Test Payments

1. Test Stripe (use test cards)
2. Test Google Pay
3. Test PayPal (sandbox)

### Test Notifications

1. Send test notification from Firebase Console
2. Verify notification appears
3. Test notification tap handling

## Troubleshooting

### Firebase Issues

- **Error: Missing google-services.json**: Ensure file is in `android/app/`
- **Error: Google Sign-In fails**: Check OAuth consent screen configuration
- **Error: FCM not working**: Verify Cloud Messaging API is enabled

### Google Sheets Issues

- **Error: Permission denied**: Check API credentials and permissions
- **Error: Spreadsheet not found**: Verify spreadsheet ID is correct
- **Error: Rate limit**: Implement rate limiting or caching

### Payment Issues

- **Error: Stripe payment fails**: Check API keys and test mode
- **Error: Google Pay not available**: Ensure device supports Google Pay
- **Error: PayPal integration**: Verify backend setup for PayPal

### Build Issues

- **Error: Gradle sync fails**: Run `flutter clean && flutter pub get`
- **Error: iOS build fails**: Run `cd ios && pod install && cd ..`
- **Error: Signing issues**: Verify keystore configuration

## Next Steps

1. Complete Make.com automation setup
2. Prepare app assets (icons, screenshots)
3. Follow publishing guide (`docs/publishing.md`)
4. Test thoroughly before release
5. Monitor app performance after launch

## Support

For issues or questions:
- Check Flutter documentation
- Review Firebase documentation
- Check Google Sheets API documentation
- Review payment provider documentation

