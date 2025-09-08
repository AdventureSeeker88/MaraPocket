import 'package:flutter/material.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'Budget/CreatebudgetScreen.dart';
import 'BudgetViewScreen.dart';
import 'Business/AddProductScreen.dart';
import 'Business/BusinessScreen.dart';
import 'HomeScreen.dart';
import 'Profile/ProfileScreen.dart';
import 'colors.dart';


class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const BudgetViewScreen(),
    const BusinessScreen(businessName: 'Ali Medical Store',),
    const ProfileScreen(),
  ];

  final List<IconData> _iconList = [
    Icons.home,
    Icons.checklist_sharp,
    Icons.business,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.ButtonColor,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () {
          if(_currentIndex==1){
            Navigator.push(context, MaterialPageRoute(builder: (context) => CategoryCreateScreen(),));

          }else{
            Navigator.push(context, MaterialPageRoute(builder: (context) => AddProductScreen(),));

          }
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: _iconList,
        activeIndex: _currentIndex,
        gapLocation: GapLocation.center,
        backgroundColor: Colors.black,
        activeColor: AppColors.ButtonColor,
        inactiveColor: Colors.white70,
        notchSmoothness: NotchSmoothness.smoothEdge,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}





class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text("Reports", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text("Wallet", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}


