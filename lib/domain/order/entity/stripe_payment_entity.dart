import 'package:flutter_ecommerce/domain/order/entity/payment_entity.dart';

class StripePaymentEntity {
  final int amount; // لازم يكون بالسنت (price * 100)
  final String currency;
  final String description;

  StripePaymentEntity({
    required this.amount,
    required this.currency,
    required this.description,
  });

  factory StripePaymentEntity.fromPayment(PaymentEntity entity) {
    return StripePaymentEntity(
      amount: (entity.cart.totalPrice * 100).toInt(), // Stripe requires cents
      currency: "usd", // أو نفس العملة اللي شغال عليها
      description: "Order Payment for ${entity.cart.itemCount} items",
    );
  }

  Map<String, dynamic> toJson() {
    return {"amount": amount, "currency": currency, "description": description};
  }
}
