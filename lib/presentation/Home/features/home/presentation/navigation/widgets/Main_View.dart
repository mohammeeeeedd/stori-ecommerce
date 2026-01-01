import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/pages/Custom_Bottom_Navigation_Bar.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/MainView_Body_Bloc_Consumer%20.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  static const routeName = 'home_view';

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int currentViewIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavigationBar(
        onItemTapped: (index) {
          currentViewIndex = index;

          setState(() {});
        },
      ),
      body: SafeArea(
        child: MainViewBodyBlocConsumer(currentViewIndex: currentViewIndex),
      ),
    );
  }
}
