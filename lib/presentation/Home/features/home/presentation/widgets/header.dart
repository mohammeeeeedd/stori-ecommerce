import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/core/configs/assets/app_images.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/auth/Entity/user_entity.dart';
import 'package:flutter_ecommerce/presentation/cart/pages/cart.dart';
import 'package:flutter_ecommerce/presentation/setting/bloc/profile_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../bloc/user_info_display_cubit.dart';
import '../bloc/user_info_display_state.dart';

ValueNotifier<int> cartCount = ValueNotifier<int>(0);

class Header extends StatefulWidget {
  const Header({super.key});

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  @override
  void initState() {
    super.initState();
    context.read<UserInfoDisplayCubit>().getUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
      child: BlocBuilder<UserInfoDisplayCubit, UserInfoDisplayState>(
        builder: (context, state) {
          final isLoading = state is UserInfoloading;

          final user =
              isLoading
                  ? UserEntity(
                    uid: 'skeleton',
                    firstName: 'Loading',
                    lastName: 'User',
                    email: 'loading@email.com',
                    image: '',
                    gender: 1,
                  )
                  : (state as UserInfoLoaded).userEntity;

          return Skeletonizer(
            enabled: isLoading,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _profileImage(context, user),
                const SizedBox(width: 25),
                _gender(user),
                const SizedBox(width: 25),
                _card(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _profileImage(BuildContext context, UserEntity user) {
    return BlocBuilder<ProfileImageCubit, String?>(
      bloc: context.read<ProfileImageCubit>(),
      builder: (context, imageUrl) {
        return Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.secondBackground,
            image: DecorationImage(
              image:
                  imageUrl != null && imageUrl.isNotEmpty
                      ? NetworkImage(imageUrl)
                      : (user.image.isEmpty
                              ? const AssetImage(AppImages.profile)
                              : NetworkImage(user.image))
                          as ImageProvider,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }

  Widget _gender(UserEntity user) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.secondBackground,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: Text(
          user.gender == 1 ? 'Women' : 'Men',
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
      ),
    );
  }

  Widget _card(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigator.push(context, CartPage());
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.card_giftcard, color: Colors.white),
          ),
          Positioned(
            top: -5,
            right: -5,
            child: ValueListenableBuilder<int>(
              valueListenable: cartCount,
              builder: (context, value, _) {
                return value == 0
                    ? const SizedBox.shrink()
                    : Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$value',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
              },
            ),
          ),
        ],
      ),
    );
  }
}
