import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:pay/pay.dart' as pay;
import '../core/constants/app_constants.dart';

class PaymentService {
  static bool _initialized = false;

  // Initialize Stripe
  static Future<void> initializeStripe() async {
    if (_initialized) return;

    Stripe.publishableKey = AppConstants.stripePublishableKey;
    await Stripe.instance.applySettings();
    _initialized = true;
  }

  // Process Stripe payment
  static Future<Map<String, dynamic>> processStripePayment({
    required String amount,
    required String currency,
    required String paymentMethodId,
  }) async {
    try {
      // In production, create payment intent on your backend
      // For now, this is a placeholder
      final paymentIntent = await Stripe.instance.confirmPayment(
        paymentMethodId,
        PaymentIntentParams(
          amount: (double.parse(amount) * 100).toInt(), // Convert to cents
          currency: currency.toLowerCase(),
        ),
      );

      return {
        'success': paymentIntent.status == PaymentIntentStatus.Succeeded,
        'paymentIntentId': paymentIntent.id,
        'status': paymentIntent.status.toString(),
      };
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }

  // Create payment method from card details
  static Future<PaymentMethod?> createPaymentMethod({
    required String cardNumber,
    required String expiryDate,
    required String cvc,
    String? cardholderName,
  }) async {
    try {
      final expiry = expiryDate.split('/');
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(
              name: cardholderName,
            ),
          ),
        ),
      );

      return paymentMethod;
    } catch (e) {
      print('Error creating payment method: $e');
      return null;
    }
  }

  // Process Google Pay
  static Future<Map<String, dynamic>> processGooglePay({
    required String amount,
    required String currency,
  }) async {
    try {
      // Google Pay configuration
      const googlePayConfig = pay.GooglePayConfiguration(
        environment: pay.GooglePayEnvironment.test,
        merchantName: AppConstants.appName,
        countryCode: 'US',
        currencyCode: currency,
      );

      // Payment items
      final paymentItems = [
        pay.PaymentItem(
          label: 'Total',
          amount: amount,
          status: pay.PaymentItemStatus.finalPrice,
        ),
      ];

      // Process payment
      final result = await pay.Pay.useGooglePay(
        paymentConfiguration: googlePayConfig,
        paymentItems: paymentItems,
      );

      return {
        'success': result != null,
        'result': result,
      };
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }

  // Process Apple Pay (iOS only)
  static Future<Map<String, dynamic>> processApplePay({
    required String amount,
    required String currency,
  }) async {
    try {
      const applePayConfig = pay.ApplePayConfiguration(
        merchantIdentifier: 'merchant.com.yourapp',
        countryCode: 'US',
        currencyCode: currency,
      );

      final paymentItems = [
        pay.PaymentItem(
          label: 'Total',
          amount: amount,
          status: pay.PaymentItemStatus.finalPrice,
        ),
      ];

      final result = await pay.Pay.useApplePay(
        paymentConfiguration: applePayConfig,
        paymentItems: paymentItems,
      );

      return {
        'success': result != null,
        'result': result,
      };
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }

  // Process PayPal (requires backend integration)
  static Future<Map<String, dynamic>> processPayPal({
    required String amount,
    required String currency,
  }) async {
    // PayPal integration typically requires backend API calls
    // This is a placeholder - implement with PayPal SDK or API
    try {
      // TODO: Implement PayPal payment processing
      return {
        'success': false,
        'error': 'PayPal integration requires backend setup',
      };
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }
}

