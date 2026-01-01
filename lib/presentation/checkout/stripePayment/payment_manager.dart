import 'package:dio/dio.dart';
import 'package:flutter_ecommerce/presentation/checkout/stripePayment/stripe_keys.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

abstract class PaymentManager {
  static Future<void> makePayment(int amount, String currency) async {
    try {
      String clientSecret = await getClientSecret(amount.toString(), currency);
      await initializePaymentSheet(clientSecret);
      await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      print('Payment failed: $e');
    }
  }

  static Future<void> initializePaymentSheet(String clientsecret) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientsecret,
        merchantDisplayName: 'Mohammed',
      ),
    );
  }

  static Future<String> getClientSecret(String amount, String currency) async {
    Dio dio = Dio();
    var response = await dio.post(
      'https://api.stripe.com/v1/payment_intents',
      options: Options(
        headers: {
          'Authorization': 'Bearer ${ApiKeys.secretKey}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      ),
      data: {
        'amount': amount, // integer, بالـ cents
        'currency': currency,
        'payment_method_types[]': 'card', // مهم جدًا
      },
    );
    print("Stripe Response: ${response.data}");
    return response.data['client_secret'];
  }
}
