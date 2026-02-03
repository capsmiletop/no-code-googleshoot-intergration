# Assets Directory

Place your app assets in the appropriate subdirectories.

## Directory Structure

```
assets/
├── images/          # App images, backgrounds, etc.
├── icons/           # Custom icons (SVG format)
├── fonts/           # Custom fonts (TTF/OTF)
└── config/          # Configuration files (keep secure!)
```

## Important Notes

- **Never commit sensitive files** (API keys, credentials) to version control
- Add sensitive files to `.gitignore`
- Use `assets/config/` for configuration files that should be kept local

## Required Assets

### App Icon
- Create 512x512px PNG
- Place in appropriate Android/iOS directories (see `docs/assets_guide.md`)

### Fonts (Optional)
- If using custom fonts, place TTF/OTF files in `assets/fonts/`
- Update `pubspec.yaml` fonts section

### Images
- Place any app images in `assets/images/`
- Reference in code: `AssetImage('assets/images/your_image.png')`

### Icons
- Place SVG icons in `assets/icons/`
- Use `flutter_svg` package to display

## Configuration Files

**⚠️ SECURITY WARNING**

Files in `assets/config/` may contain sensitive information:
- Google Sheets API credentials
- API keys
- Configuration secrets

**DO NOT** commit these files to version control!

Add to `.gitignore`:
```
assets/config/*.json
assets/config/*.key
```

