import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/favorite_icon_cubit.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/pages/produuct_details.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Productcard extends StatelessWidget {
  final ProductEnttity product;
  const Productcard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoriteIconCubit()..isFavorite(product.productId),
      child: BlocBuilder<FavoriteIconCubit, bool>(
        builder: (context, isFav) {
          return Container(
            width: 180,
            height: 250,
            decoration: BoxDecoration(
              color: AppColors.secondBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 🧱 الصورة
                Expanded(
                  flex: 4,
                  child: GestureDetector(
                    onTap: () {
                      AppNavigator.push(
                        context,
                        ProduuctDetails(productEnttity: product),
                      );
                    },
                    child: Stack(
                      children: [
                        Skeletonizer(
                          enabled: product.image.isEmpty,
                          child: CachedNetworkImage(
                            imageUrl:
                                product.image.isNotEmpty
                                    ? product.image.first
                                    : '',
                            imageBuilder:
                                (context, imageProvider) => Container(
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10),
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10),
                                    ),
                                    child: Image(
                                      image: imageProvider,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    ),
                                  ),
                                ),
                            errorWidget:
                                (context, url, error) => Container(
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10),
                                    ),
                                    color: Colors.grey.shade300,
                                  ),
                                  child: const Icon(
                                    Icons.error,
                                    color: Colors.red,
                                  ),
                                ),
                          ),
                        ),

                        // ❤️ Favorite Icon
                        Positioned(
                          top: 0,
                          right: 0,
                          child: IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              context.read<FavoriteIconCubit>().ontap(product);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 🏷️ تفاصيل المنتج
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Skeletonizer(
                      enabled: product.title.isEmpty,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                product.discountedPrice == 0
                                    ? "${product.price}\$"
                                    : "${product.discountedPrice}\$",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 10),
                              if (product.discountedPrice != 0)
                                Text(
                                  "${product.price}\$",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
// import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
// import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
// import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/favorite_icon_cubit.dart';
// import 'package:flutter_ecommerce/presentation/ProductDetails/pages/produuct_details.dart';

// class Productcard extends StatelessWidget {
//   final ProductEnttity product;
//   const Productcard({super.key, required this.product});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => FavoriteIconCubit()..isFavorite(product.productId),
//       child: BlocBuilder<FavoriteIconCubit, bool>(
//         builder: (context, isFav) {
//           return Container(
//             width: 180,
//             height: 250,
//             decoration: BoxDecoration(
//               color: AppColors.secondBackground,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // 🧱 الصورة داخل Stack
//                 Expanded(
//                   flex: 4,
//                   child: GestureDetector(
//                     onTap: () {
//                       AppNavigator.push(
//                         context,
//                         ProduuctDetails(productEnttity: product),
//                       );
//                     },
//                     child: Stack(
//                       children: [
//                         // ✅ الصورة
//                         CachedNetworkImage(
//                           imageUrl:
//                               product.image.isNotEmpty
//                                   ? product.image.first
//                                   : '',
//                           imageBuilder:
//                               (context, imageProvider) => Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: const BorderRadius.only(
//                                     topLeft: Radius.circular(10),
//                                     topRight: Radius.circular(10),
//                                   ),
//                                   image: DecorationImage(
//                                     image: imageProvider,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                           placeholder:
//                               (context, url) => const Center(
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2,
//                                 ),
//                               ),
//                           errorWidget:
//                               (context, url, error) => Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: const BorderRadius.only(
//                                     topLeft: Radius.circular(10),
//                                     topRight: Radius.circular(10),
//                                   ),
//                                   color: Colors.grey.shade300,
//                                 ),
//                                 child: const Icon(
//                                   Icons.error,
//                                   color: Colors.red,
//                                 ),
//                               ),
//                         ),

//                         // ❤️ أيقونة المفضلة
//                         Positioned(
//                           top: 0,
//                           right: 0,
//                           child: IconButton(
//                             icon: Icon(
//                               isFav ? Icons.favorite : Icons.favorite_border,
//                               color: Colors.red,
//                             ),
//                             onPressed: () {
//                               context.read<FavoriteIconCubit>().ontap(product);
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 // 🏷️ تفاصيل المنتج
//                 Expanded(
//                   flex: 1,
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           product.title,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.w400,
//                             fontSize: 14,
//                           ),
//                         ),
//                         Row(
//                           children: [
//                             Text(
//                               product.discountedPrice == 0
//                                   ? "${product.price}\$"
//                                   : "${product.discountedPrice}\$",
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             if (product.discountedPrice != 0)
//                               Text(
//                                 "${product.price}\$",
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   decoration: TextDecoration.lineThrough,
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
