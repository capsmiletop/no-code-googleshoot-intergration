# Quick Start Guide

Get your Google Sheets Flutter app up and running in minutes!

## 🚀 Quick Setup (5 Steps)

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Firebase Setup (5 minutes)

1. Create Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Add Android app → Download `google-services.json` → Place in `android/app/`
3. Add iOS app → Download `GoogleService-Info.plist` → Place in `ios/Runner/`
4. Enable Authentication (Email/Password + Google)
5. Enable Cloud Messaging

### 3. Google Sheets API (3 minutes)

1. Go to [Google Cloud Console](https://console.cloud.google.com)
2. Enable Google Sheets API
3. Create OAuth 2.0 credentials
4. Update `SPREADSHEET_ID` in `lib/core/constants/app_constants.dart`

### 4. Payment Keys (2 minutes)

1. Get Stripe key from [dashboard.stripe.com](https://dashboard.stripe.com)
2. Get PayPal Client ID from [developer.paypal.com](https://developer.paypal.com)
3. Update in `lib/core/constants/app_constants.dart`

### 5. Run the App

```bash
flutter run
```

## 📋 Configuration Checklist

- [ ] Firebase project created
- [ ] `google-services.json` added to `android/app/`
- [ ] `GoogleService-Info.plist` added to `ios/Runner/`
- [ ] Authentication enabled in Firebase
- [ ] Google Sheets API enabled
- [ ] Spreadsheet ID updated
- [ ] Stripe key added
- [ ] PayPal Client ID added
- [ ] App runs successfully

## 🎯 Next Steps

1. **Test Features**
   - Register/Login
   - View Google Sheets
   - Test payments (use test cards)
   - Send test notification

2. **Set Up Make.com**
   - Follow `make.com/README.md`
   - Configure RSS feeds
   - Set up ChatGPT automation
   - Test notifications

3. **Prepare for Publishing**
   - Create app icons (see `docs/assets_guide.md`)
   - Take screenshots
   - Write app description
   - Follow `docs/publishing.md`

## 🆘 Need Help?

- **Setup Issues**: See `SETUP.md` for detailed instructions
- **Make.com**: See `make.com/README.md`
- **Publishing**: See `docs/publishing.md`
- **Assets**: See `docs/assets_guide.md`

## 📱 Features Included

✅ User Authentication (Email + Google)  
✅ Google Sheets Integration  
✅ Push Notifications  
✅ Payment Processing (Stripe, PayPal, Google Pay)  
✅ Modern UI with Dark Mode  
✅ Real-time Data Updates  

## 🔧 Common Issues

**"Missing google-services.json"**
→ Download from Firebase Console and place in `android/app/`

**"Google Sign-In not working"**
→ Check OAuth consent screen in Google Cloud Console

**"Sheets API error"**
→ Verify API is enabled and credentials are correct

**"Payment fails"**
→ Check API keys and ensure test mode is enabled

---

**Ready to build?** Start with Step 1 above! 🎉

