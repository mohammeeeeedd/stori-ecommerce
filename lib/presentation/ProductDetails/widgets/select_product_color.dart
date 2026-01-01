import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/bottomsheet/app_bottom_sheet.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_color_selection.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/product_color.dart';

class SelectProductColor extends StatelessWidget {
  final ProductEnttity productEntity;
  const SelectProductColor({super.key, required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppBottomSheet.display(
          context,
          BlocProvider.value(
            value: context.read<ProductColorSelectionCubit>(),
            child: ProductColors(productEnttity: productEntity),
          ),
        );
      },
      child: Container(
        height: 60,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color:
              Theme.of(context).brightness == Brightness.light
                  ? Colors.grey.shade200
                  : AppColors.secondBackground,

          borderRadius: BorderRadius.circular(100),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SizedBox(
            child: Row(
              children: [
                Text(
                  "Color",
                  style: const TextStyle(
                    fontWeight: FontWeight.w200,
                    fontSize: 20,
                  ),
                ),
                Spacer(),
                Row(
                  children: [
                    BlocBuilder<ProductColorSelectionCubit, int>(
                      builder:
                          (context, state) => Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(
                                productEntity.colors[state].rgb[0],
                                productEntity.colors[state].rgb[1],
                                productEntity.colors[state].rgb[2],
                                1,
                              ),
                              shape: BoxShape.circle,
                            ),
                          ),
                    ),

                    const SizedBox(width: 15),
                    const Icon(Icons.keyboard_arrow_down, size: 30),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
