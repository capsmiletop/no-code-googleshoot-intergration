# App Assets Guide

Guide for creating app icons, screenshots, and other assets for Google Play Store.

## App Icon

### Requirements

- Format: PNG (no transparency)
- Size: 512x512px (minimum)
- Design: Should be recognizable at small sizes
- No text (unless very minimal)

### Tools

- [Canva](https://www.canva.com/) - Free design tool
- [Figma](https://www.figma.com/) - Professional design tool
- [App Icon Generator](https://www.appicon.co/) - Generate all sizes automatically

### Android Sizes

Create these sizes and place in respective folders:

```
android/app/src/main/res/
├── mipmap-mdpi/ic_launcher.png (144x144)
├── mipmap-hdpi/ic_launcher.png (216x216)
├── mipmap-xhdpi/ic_launcher.png (288x288)
├── mipmap-xxhdpi/ic_launcher.png (432x432)
└── mipmap-xxxhdpi/ic_launcher.png (512x512)
```

### iOS Sizes

iOS uses asset catalogs. Add to `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

## Feature Graphic

### Requirements

- Size: 1024x500px
- Format: PNG or JPG
- Used on Play Store listing page
- Should showcase your app

### Design Tips

- Include app name
- Show key features
- Use brand colors
- Keep text minimal and readable

## Screenshots

### Phone Screenshots

**Required**: At least 2, up to 8

**Sizes**:
- 1080x1920px (portrait)
- 1920x1080px (landscape)

**Recommended Screenshots**:
1. Home screen / Main dashboard
2. Google Sheets integration view
3. Authentication screen
4. Payment screen
5. Notification example
6. Settings screen
7. Data visualization
8. Feature highlight

### Tablet Screenshots (Optional)

**7-inch Tablet**:
- 1200x1920px (portrait)
- 1920x1200px (landscape)

**10-inch Tablet**:
- 1600x2560px (portrait)
- 2560x1600px (landscape)

### How to Capture Screenshots

#### Android

1. Use Android Studio Emulator
2. Run app: `flutter run`
3. Take screenshot: `flutter screenshot`
4. Or use device screenshot feature

#### iOS

1. Use iOS Simulator
2. Run app: `flutter run`
3. Take screenshot: Cmd+S in Simulator
4. Or use device screenshot feature

### Screenshot Editing

Add:
- Device frames (optional)
- App name overlay
- Feature callouts
- Text descriptions

Tools:
- [Screenshot Framer](https://www.screenshotframer.com/)
- [App Mockup](https://app-mockup.com/)
- Photoshop / Figma

## App Description Templates

### Short Description (80 characters)

```
Connect to Google Sheets, get real-time updates, manage data on the go.
```

### Full Description Template

```
[App Name] - [One-line value proposition]

[Brief introduction - 2-3 sentences]

Key Features:
• Feature 1 - Brief description
• Feature 2 - Brief description
• Feature 3 - Brief description
• Feature 4 - Brief description

[Additional details about use cases]

Perfect for:
- Use case 1
- Use case 2
- Use case 3

Privacy & Security:
[Brief privacy statement]

Download now and [benefit statement]!
```

## Promotional Graphics

### Banner (Optional)

- Size: 1800x1200px
- For promotional use
- Include app branding

### Promo Video (Optional)

- Length: 30-120 seconds
- Show app in action
- Highlight key features
- Upload to YouTube and link

## Quick Asset Checklist

Before publishing:

- [ ] App icon (512x512px)
- [ ] Android launcher icons (all sizes)
- [ ] iOS app icon (all sizes)
- [ ] Feature graphic (1024x500px)
- [ ] Phone screenshots (at least 2)
- [ ] Tablet screenshots (optional)
- [ ] App description (short + full)
- [ ] Privacy policy URL
- [ ] Support email/website

## Tools and Resources

### Design Tools
- [Canva](https://www.canva.com/) - Free templates
- [Figma](https://www.figma.com/) - Professional design
- [Adobe Express](https://www.adobe.com/express/) - Quick designs

### Icon Generators
- [App Icon Generator](https://www.appicon.co/)
- [Icon Kitchen](https://icon.kitchen/)
- [MakeAppIcon](https://makeappicon.com/)

### Screenshot Tools
- [Screenshot Framer](https://www.screenshotframer.com/)
- [App Mockup](https://app-mockup.com/)
- [MockUPhone](https://mockuphone.com/)

### Stock Images
- [Unsplash](https://unsplash.com/) - Free photos
- [Pexels](https://www.pexels.com/) - Free photos
- [Pixabay](https://pixabay.com/) - Free images

## Tips

1. **Consistency**: Use consistent colors and style
2. **Clarity**: Screenshots should clearly show features
3. **Quality**: Use high-resolution images
4. **Testing**: Test how assets look on Play Store
5. **Updates**: Refresh screenshots with major updates

