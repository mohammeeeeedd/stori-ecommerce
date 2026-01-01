import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';

class ShippingItem extends StatelessWidget {
  const ShippingItem({
    super.key,
    required this.title,
    required this.supTitle,
    required this.price,
    required this.isselected,
    required this.onTap,
  });
  final String title;
  final String supTitle;
  final String price;
  final bool isselected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.only(top: 16, left: 13, right: 28, bottom: 16),
        clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
          color: AppColors.secondBackground,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: isselected ? AppColors.primary : Colors.transparent,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              isselected ? ActiveShippingItemDot() : InActiveShippingItemDot(),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      height: 1,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    supTitle,
                    style: TextStyle(
                      color: const Color.fromARGB(255, 160, 157, 157),
                      fontWeight: FontWeight.w300,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Center(
                child: Text(
                  price,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: const Color.fromARGB(255, 161, 141, 216),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InActiveShippingItemDot extends StatelessWidget {
  const InActiveShippingItemDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 18,
      width: 18,
      decoration: ShapeDecoration(
        color: AppColors.secondBackground,
        shape: OvalBorder(
          side: BorderSide(width: 1, color: AppColors.background),
        ),
      ),
    );
  }
}

class ActiveShippingItemDot extends StatelessWidget {
  const ActiveShippingItemDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 18,
      width: 18,
      decoration: ShapeDecoration(
        color: AppColors.primary,
        shape: OvalBorder(
          side: BorderSide(width: 4, color: AppColors.background),
        ),
      ),
    );
  }
}
