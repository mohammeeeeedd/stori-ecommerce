import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/bottomsheet/app_bottom_sheet.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_size_selection.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/product_size.dart';

class SelectProductSize extends StatelessWidget {
  final ProductEnttity productEnttity;
  const SelectProductSize({super.key, required this.productEnttity});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppBottomSheet.display(
          context,

          BlocProvider.value(
            value: context.read<ProductSizeSelectionCubit>(),
            child: ProductSizes(productEntity: productEnttity),
          ),
        );
      },
      child: Container(
        height: 60,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color:
              Theme.of(context).brightness == Brightness.light
                  ? Colors.grey.shade200
                  : AppColors.secondBackground,

          borderRadius: BorderRadius.circular(100),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Text(
                "Size",
                style: const TextStyle(
                  fontWeight: FontWeight.w200,
                  fontSize: 20,
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<ProductSizeSelectionCubit, int>(
                    builder: (context, state) {
                      return Text(
                        productEnttity.sizes[state],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 15),
                  Icon(Icons.keyboard_arrow_down, size: 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
