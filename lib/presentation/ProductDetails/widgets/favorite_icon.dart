import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/favorite_icon_cubit.dart';

class FavoriteIcon extends StatelessWidget {
  final ProductEnttity product;
  const FavoriteIcon({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.read<FavoriteIconCubit>().ontap(product);
      },
      icon: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.secondBackground,
        ),
        child: BlocBuilder<FavoriteIconCubit, bool>(
          builder: (context, state) {
            return Icon(
              state ? Icons.favorite : Icons.favorite_outline,
              color: Colors.red,
              size: 20,
            );
          },
        ),
      ),
    );
  }
}
