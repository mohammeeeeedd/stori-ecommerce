import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/adress_inpute_section.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/review_section.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/shipping_section.dart';

class CheckoutStepsPageView extends StatelessWidget {
  const CheckoutStepsPageView({
    super.key,
    required this.controller,
    required this.formKey,
    required this.autovalidateMode,
  });

  final PageController controller;
  final GlobalKey<FormState> formKey;
  final ValueListenable<AutovalidateMode> autovalidateMode;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: PageView.builder(
        controller: controller,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return getPages()[index];
        },
        itemCount: getPages().length,
      ),
    );
  }

  List<Widget> getPages() => [
    ShippingSection(),
    AdressInputeSection(autovalidateMode: autovalidateMode, formKey: formKey),
    ReviewSection(pageController: controller),
  ];
}
