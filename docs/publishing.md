# Publishing Guide for Google Play Store

This guide will help you publish your Flutter app to the Google Play Store.

## Prerequisites

1. Google Play Console account (one-time $25 registration fee)
2. App signing key (for production)
3. App icons and screenshots
4. Privacy policy URL
5. App description and metadata

## Step 1: Prepare App Assets

### App Icon

1. Create app icon (1024x1024px PNG)
2. Place in:
   - `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png` (512x512)
   - `android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png` (432x432)
   - `android/app/src/main/res/mipmap-xhdpi/ic_launcher.png` (288x288)
   - `android/app/src/main/res/mipmap-hdpi/ic_launcher.png` (216x216)
   - `android/app/src/main/res/mipmap-mdpi/ic_launcher.png` (144x144)

### Feature Graphic

- Size: 1024x500px
- Format: PNG or JPG
- Used on Play Store listing

### Screenshots

Required screenshots:
- Phone: At least 2, up to 8 (16:9 or 9:16 aspect ratio)
- Tablet (7-inch): Optional, up to 8
- Tablet (10-inch): Optional, up to 8

Recommended sizes:
- Phone: 1080x1920px or 1920x1080px
- Tablet: 1200x1920px or 1920x1200px

## Step 2: Configure Android App

### Update `android/app/build.gradle`

```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        applicationId "com.yourcompany.googlesheetsapp"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
    }
    
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
        }
    }
}
```

### Create Keystore

```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

### Create `android/key.properties`

```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<path-to-keystore>
```

### Update `android/app/build.gradle` to use keystore

Add at the top:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}
```

## Step 3: Build Release APK/AAB

### Build App Bundle (Recommended)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### Build APK (Alternative)

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

## Step 4: Create Google Play Console Listing

### 1. Create New App

1. Go to [Google Play Console](https://play.google.com/console)
2. Click "Create app"
3. Fill in:
   - App name: "Google Sheets App"
   - Default language: English
   - App or game: App
   - Free or paid: Choose
   - Declarations: Accept

### 2. Store Listing

Fill in:
- **App name**: Google Sheets App
- **Short description**: (80 characters max)
  "Connect to Google Sheets, get real-time updates, and manage your data on the go."
  
- **Full description**: (4000 characters max)
  ```
  Google Sheets App is a powerful mobile application that seamlessly integrates with Google Sheets, providing you with real-time access to your data wherever you go.

  Features:
  • Real-time Google Sheets synchronization
  • User authentication with email and Google Sign-In
  • Push notifications for new content
  • Secure payment processing (Stripe, PayPal, Google Pay)
  • Modern and intuitive interface
  • Automatic updates from RSS feeds and AI-generated content

  Perfect for managing your spreadsheets, tracking data, and staying updated with the latest information from your automated workflows.

  Privacy and Security:
  Your data is securely stored and encrypted. We use industry-standard security practices to protect your information.
  ```

- **App icon**: Upload 512x512px icon
- **Feature graphic**: Upload 1024x500px graphic
- **Screenshots**: Upload required screenshots
- **Category**: Productivity or Business
- **Contact details**: Your email and website

### 3. Content Rating

1. Complete content rating questionnaire
2. Get rating certificate
3. Save certificate

### 4. Privacy Policy

- Required for apps that collect user data
- Create privacy policy page
- Add URL to Store Listing

### 5. Data Safety

Fill in:
- Data collection: Yes (if you collect data)
- Data types collected:
  - Personal info (email, name)
  - App activity
  - Device identifiers
- Data usage: App functionality, analytics
- Data sharing: Specify if data is shared

## Step 5: Upload App Bundle

1. Go to "Production" → "Create new release"
2. Upload `app-release.aab`
3. Add release notes:
   ```
   Initial release
   - Google Sheets integration
   - User authentication
   - Push notifications
   - Payment processing
   ```
4. Review release
5. Save

## Step 6: Complete App Information

### App Access

- If app is restricted, set up access
- Otherwise, leave as "All users"

### Ads

- Specify if app contains ads
- Our app: No ads

### Content Rating

- Complete if not done
- Get rating

### Target Audience

- Select age groups
- Content guidelines

## Step 7: Review and Publish

1. Review all sections:
   - ✓ Store listing
   - ✓ App content
   - ✓ Pricing & distribution
   - ✓ Content rating
   - ✓ Data safety
   - ✓ Production release

2. Click "Start rollout to Production"

3. App will be reviewed (usually 1-3 days)

4. Once approved, app goes live!

## Step 8: Post-Publishing

### Monitor

- Check app performance in Play Console
- Monitor crash reports
- Review user ratings and reviews
- Track installs and uninstalls

### Updates

To update your app:

1. Increment version in `pubspec.yaml` and `build.gradle`
2. Build new app bundle
3. Upload to Play Console
4. Add release notes
5. Roll out update

## Troubleshooting

### Common Issues

1. **App rejected**: Check email for reason, fix issues, resubmit
2. **Build errors**: Check Flutter version, dependencies
3. **Signing errors**: Verify keystore configuration
4. **API errors**: Check API keys and permissions

### Resources

- [Google Play Console Help](https://support.google.com/googleplay/android-developer)
- [Flutter Publishing Guide](https://docs.flutter.dev/deployment/android)
- [Play Store Policies](https://play.google.com/about/developer-content-policy/)

## Checklist

Before publishing, ensure:

- [ ] App icon created and added
- [ ] Screenshots prepared
- [ ] App description written
- [ ] Privacy policy created
- [ ] Keystore created and secured
- [ ] Release build created
- [ ] All API keys configured
- [ ] Firebase configured
- [ ] Testing completed
- [ ] Content rating completed
- [ ] Data safety form filled
- [ ] Store listing complete
- [ ] App bundle uploaded
- [ ] Release notes added

Good luck with your app launch! 🚀

