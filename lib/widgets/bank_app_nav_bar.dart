import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BankAppNavBar extends StatefulWidget {
  final void Function(int)? onTap;
  final int selectedIndex;

  const BankAppNavBar({
    super.key,
    required this.onTap,
    required this.selectedIndex,
  });

  @override
  State<BankAppNavBar> createState() => _BankAppNavBarState();
}

class _BankAppNavBarState extends State<BankAppNavBar> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: widget.selectedIndex,
      onTap: widget.onTap,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey[600],
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(
          icon: SvgPicture.asset('assets/home_icon.svg'),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset('assets/transfer_icon.svg'),
          label: 'Transfer',
        ),
        BottomNavigationBarItem(
          icon: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.black,
            child: SvgPicture.asset('assets/qr_code_icon.svg'),
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset('assets/cards_icon.svg'),
          label: 'Cards',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset('assets/account_icon.svg'),
          label: 'Account',
        ),
      ],
    );
  }
}
