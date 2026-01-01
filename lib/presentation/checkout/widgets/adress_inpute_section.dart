import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/core/utils/custom_text_form_field.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/shipping_address_entity.dart';

class AdressInputeSection extends StatelessWidget {
  const AdressInputeSection({
    super.key,
    required this.formKey,
    required this.autovalidateMode,
  });
  final GlobalKey<FormState> formKey;
  final ValueListenable<AutovalidateMode> autovalidateMode;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ValueListenableBuilder<AutovalidateMode>(
        valueListenable: autovalidateMode,
        builder:
            (context, value, child) => Form(
              key: formKey,
              autovalidateMode: value,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  CustomTextFormField(
                    onSaved: (value) {
                      final order = context.read<OrderEntity>();
                      // لو shippingAddress null، اعمله init
                      order.shippingAddress ??= ShippingAddressEntity();
                      order.shippingAddress!.name = value ?? '';
                    },
                    hintText: "Full Name",
                    textInputType: TextInputType.text,
                  ),

                  SizedBox(height: 12),
                  CustomTextFormField(
                    onSaved: (value) {
                      final order = context.read<OrderEntity>();
                      // لو shippingAddress null، اعمله init
                      order.shippingAddress ??= ShippingAddressEntity();
                      order.shippingAddress!.email = value ?? '';
                    },
                    hintText: "Email",
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(height: 12),
                  CustomTextFormField(
                    onSaved: (value) {
                      final order = context.read<OrderEntity>();
                      // لو shippingAddress null، اعمله init
                      order.shippingAddress ??= ShippingAddressEntity();
                      order.shippingAddress!.address = value ?? '';
                    },
                    hintText: "Adrress",
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(height: 12),
                  CustomTextFormField(
                    onSaved: (value) {
                      final order = context.read<OrderEntity>();
                      // لو shippingAddress null، اعمله init
                      order.shippingAddress ??= ShippingAddressEntity();
                      order.shippingAddress!.city = value ?? '';
                    },
                    hintText: "City",
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(height: 12),
                  CustomTextFormField(
                    onSaved: (value) {
                      final order = context.read<OrderEntity>();
                      // لو shippingAddress null، اعمله init
                      order.shippingAddress ??= ShippingAddressEntity();
                      order.shippingAddress!.floor = value ?? '';
                    },
                    hintText: "Floor number , apartment number",
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(height: 12),
                  CustomTextFormField(
                    onSaved: (value) {
                      final order = context.read<OrderEntity>();
                      // لو shippingAddress null، اعمله init
                      order.shippingAddress ??= ShippingAddressEntity();
                      order.shippingAddress!.phone = value ?? '';
                    },
                    hintText: "Phone number",
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(height: 12),
                ],
              ),
            ),
      ),
    );
  }
}
