import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_cubit.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/favorite_icon_cubit.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_color_selection.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_quantity_cubit.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_size_selection.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/add_to_bag.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/favorite_icon.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/select_product_color.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/product_image.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/product_price.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/product_quantity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/select_product_size.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/widgets/product_title.dart';

class ProduuctDetails extends StatelessWidget {
  final ProductEnttity productEnttity;
  const ProduuctDetails({super.key, required this.productEnttity});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductQuantityCubit()),
        BlocProvider(create: (context) => ProductSizeSelectionCubit()),
        BlocProvider(create: (context) => ProductColorSelectionCubit()),
        BlocProvider(create: (context) => ButtonCubit()),
        BlocProvider(
          create:
              (context) =>
                  FavoriteIconCubit()..isFavorite(productEnttity.productId),
        ),
      ],
      child: Scaffold(
        appBar: BasicAppbar(
          hideBack: false,
          action: FavoriteIcon(product: productEnttity),
        ),
        bottomNavigationBar: AddToBagpage(productEntity: productEnttity),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductImage(productEnttity: productEnttity),
              SizedBox(height: 10),
              ProductTitle(productEnttity: productEnttity),
              SizedBox(height: 10),
              ProductPrice(productEnttity: productEnttity),
              SizedBox(height: 10),
              SelectProductSize(productEnttity: productEnttity),
              SizedBox(height: 10),
              SelectProductColor(productEntity: productEnttity),
              SizedBox(height: 10),
              ProductQuantity(),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
