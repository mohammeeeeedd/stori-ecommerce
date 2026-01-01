import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_color_selection.dart';

class ProductColors extends StatelessWidget {
  final ProductEnttity productEnttity;
  const ProductColors({super.key, required this.productEnttity});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height / 2,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            Theme.of(context).brightness == Brightness.light
                ? Colors.white
                : AppColors.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 40,
            child: Stack(
              children: [
                Center(
                  child: Text(
                    "Color",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              shrinkWrap: true,
              itemBuilder:
                  (
                    context,
                    index,
                  ) => BlocBuilder<ProductColorSelectionCubit, int>(
                    builder: (context, selectindex) {
                      return GestureDetector(
                        onTap: () {
                          context
                              .read<ProductColorSelectionCubit>()
                              .selectcolor(index);
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 60,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color:
                                selectindex == index
                                    ? AppColors.primary
                                    : Theme.of(context).brightness ==
                                        Brightness.light
                                    ? Colors.grey.shade200
                                    : AppColors.secondBackground,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                productEnttity.colors[index].title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 20,
                                    width: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color.fromRGBO(
                                        productEnttity.colors[index].rgb[0],
                                        productEnttity.colors[index].rgb[1],
                                        productEnttity.colors[index].rgb[2],
                                        1,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  selectindex == index
                                      ? Icon(Icons.check, size: 30)
                                      : Container(),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: productEnttity.colors.length,
            ),
          ),
        ],
      ),
    );
  }
}
