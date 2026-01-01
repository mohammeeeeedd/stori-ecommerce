import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_cubit.dart';
import 'package:flutter_ecommerce/core/configs/assets/app_vectors.dart';
import 'package:flutter_svg/svg.dart';

class SearchFieldform extends StatelessWidget {
  SearchFieldform({super.key});
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextField(
        controller: controller,
        onChanged: (value) {
          if (value.isEmpty) {
            context.read<ProductDisplayCubit>().displayinitialproducts();
          } else {
            context.read<ProductDisplayCubit>().displayproducts(params: value);
          }
        },
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(12),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          prefixIcon: SvgPicture.asset(AppVectors.search, fit: BoxFit.none),
          hintText: 'search',
        ),
      ),
    );
  }
}
