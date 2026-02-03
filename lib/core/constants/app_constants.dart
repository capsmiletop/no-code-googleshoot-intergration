class AppConstants {
  // Google Sheets
  static const String defaultSpreadsheetId = 'YOUR_SPREADSHEET_ID';
  static const String sheetsApiScope = 'https://www.googleapis.com/auth/spreadsheets.readonly';
  
  // Payment
  static const String stripePublishableKey = 'YOUR_STRIPE_PUBLISHABLE_KEY';
  static const String paypalClientId = 'YOUR_PAYPAL_CLIENT_ID';
  
  // App Info
  static const String appName = 'Google Sheets App';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String keyUserId = 'user_id';
  static const String keyUserEmail = 'user_email';
  static const String keyAccessToken = 'access_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyFcmToken = 'fcm_token';
  
  // API Endpoints (if using backend)
  static const String baseUrl = 'https://your-api.com';
  static const String apiVersion = '/api/v1';
}

