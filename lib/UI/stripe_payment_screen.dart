import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_stripe/flutter_stripe.dart';
import '../Utilize/Utilize.dart';

class StripePaymentScreen extends StatefulWidget {
  const StripePaymentScreen({super.key});

  @override
  State<StripePaymentScreen> createState() => _StripePaymentScreenState();
}

class _StripePaymentScreenState extends State<StripePaymentScreen> {
  Map<String, dynamic>? paymentIntent;
  bool _isLoading = false;

  // 🔴 PASTE YOUR SECRET KEY HERE (Starts with sk_test_...)
  final String stripeSecretKey = 'YOUR_STRIPE_SECRET_KEY';

  void makePayment() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // 1. Create Payment Intent
      paymentIntent = await createPaymentIntent('20', 'USD');

      // 🛡️ SAFETY CHECK: Intercept silent Stripe API errors
      if (paymentIntent == null) {
        throw Exception("Payment Intent is null.");
      }
      if (paymentIntent!['error'] != null) {
        throw Exception(paymentIntent!['error']['message']); // Throws exact Stripe error
      }
      if (paymentIntent!['client_secret'] == null) {
        throw Exception("Client secret is missing from the response.");
      }

      // 2. Initialize the Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntent!['client_secret'],
          style: ThemeMode.light,
          merchantDisplayName: 'NexGen Builds',
        ),
      );

      // 3. Display the Payment Sheet
      await displayPaymentSheet();

    } catch (e) {
      if (mounted) {
        Utilize().toastmessage(context, "Payment Setup Failed: ${e.toString()}");
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<Map<String, dynamic>> createPaymentIntent(String amount, String currency) async {
    try {
      Map<String, dynamic> body = {
        'amount': calculateAmount(amount),
        'currency': currency,
        'payment_method_types[]': 'card'
      };

      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $stripeSecretKey',
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: body,
      ).timeout(const Duration(seconds: 15)); // ⏱️ Added timeout to prevent infinite hanging

      return jsonDecode(response.body);
    } catch (err) {
      throw Exception("Network Error: ${err.toString()}");
    }
  }

  Future<void> displayPaymentSheet() async {
    try {
      // Removed buggy .then().onError() mix in favor of clean try/catch
      await Stripe.instance.presentPaymentSheet();

      if (mounted) {
        Utilize().toastmessage(context, "Payment Successful!");
        setState(() {
          paymentIntent = null;
          _isLoading = false;
        });
      }
    } on StripeException catch (e) {
      if (mounted) {
        Utilize().toastmessage(context, "Payment Cancelled: ${e.error.localizedMessage}");
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        Utilize().toastmessage(context, "Unexpected Error: ${e.toString()}");
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String calculateAmount(String amount) {
    final calculatedAmount = (int.parse(amount)) * 100; // Convert to cents
    return calculatedAmount.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assignment 3: Stripe Payment')),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
          ),
          onPressed: _isLoading ? null : makePayment,
          child: _isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text('Pay \$20.00', style: TextStyle(fontSize: 20, color: Colors.white)),
        ),
      ),
    );
  }
}