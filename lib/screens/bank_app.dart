import 'package:bank_app_ui/screens/nav_bar/account_screen.dart';
import 'package:bank_app_ui/screens/nav_bar/cards_screen.dart';
import 'package:bank_app_ui/screens/nav_bar/expense_tracker_screen.dart';
import 'package:bank_app_ui/screens/nav_bar/home_screen.dart';
import 'package:bank_app_ui/screens/nav_bar/qr_code_screen.dart';
import 'package:bank_app_ui/widgets/bank_app_nav_bar.dart';
import 'package:flutter/material.dart';

class BankApp extends StatefulWidget {
  const BankApp({super.key});

  @override
  State<BankApp> createState() => _BankAppState();
}

class _BankAppState extends State<BankApp> {
  int _selectedIndex = 0;
  void _navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _screens = [
    HomeScreen(),
    ExpenseTrackerScreen(),
    QrCodeScreen(),
    CardsScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BankAppNavBar(
        onTap: _navigateBottomBar,
        selectedIndex: _selectedIndex,
      ),
    );
  }
}
