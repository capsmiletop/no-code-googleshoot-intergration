# Google Sheets Mobile App

A Flutter mobile application with Google Sheets integration, user authentication, push notifications, and payment processing.

## Features

- 🔐 User Authentication (Email/Password, Google Sign-In)
- 📊 Google Sheets Integration (Real-time data sync)
- 🔔 Push Notifications (Firebase Cloud Messaging)
- 💳 Payment Integration (Stripe, PayPal, Google Pay)
- 🎨 Modern & Clean UI
- 📱 Cross-platform (iOS & Android)

## Setup Instructions

### 1. Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Add Android and iOS apps to your Firebase project
3. Download configuration files:
   - `google-services.json` → `android/app/`
   - `GoogleService-Info.plist` → `ios/Runner/`
4. Enable Authentication methods (Email/Password, Google Sign-In)
5. Enable Cloud Messaging for push notifications

### 2. Google Sheets API Setup

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable Google Sheets API
4. Create credentials (OAuth 2.0 Client ID)
5. Download credentials JSON file
6. Place it in `assets/config/google_sheets_credentials.json`

### 3. Payment Setup

#### Stripe
1. Get API keys from [Stripe Dashboard](https://dashboard.stripe.com/)
2. Add to `.env` file:
   ```
   STRIPE_PUBLISHABLE_KEY=pk_test_...
   STRIPE_SECRET_KEY=sk_test_...
   ```

#### PayPal
1. Create app in [PayPal Developer Dashboard](https://developer.paypal.com/)
2. Get Client ID and Secret
3. Add to `.env` file

### 4. Installation

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

### 5. Environment Variables

Create a `.env` file in the root directory:

```
GOOGLE_SHEETS_SPREADSHEET_ID=your_sheet_id
STRIPE_PUBLISHABLE_KEY=your_stripe_key
PAYPAL_CLIENT_ID=your_paypal_id
```

## Project Structure

```
lib/
├── main.dart
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
├── features/
│   ├── auth/
│   ├── home/
│   ├── sheets/
│   ├── payments/
│   └── notifications/
├── services/
│   ├── auth_service.dart
│   ├── sheets_service.dart
│   ├── payment_service.dart
│   └── notification_service.dart
└── widgets/
    └── common/
```

## Make.com Integration

The app is designed to work with Make.com automation that:
- Reads RSS feeds
- Generates content with ChatGPT
- Writes to Google Sheets
- Triggers push notifications on new rows

See `make.com/` directory for automation scenarios.

## Publishing

See `docs/publishing.md` for detailed publishing instructions.

