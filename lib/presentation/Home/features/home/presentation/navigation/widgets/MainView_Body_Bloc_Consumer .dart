import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/Main_View_Body.dart';

class MainViewBodyBlocConsumer extends StatelessWidget {
  const MainViewBodyBlocConsumer({super.key, required this.currentViewIndex});

  final int currentViewIndex;

  @override
  Widget build(BuildContext context) {
    return MainViewBody(currentViewIndex: currentViewIndex);
  }
}
