import 'package:bank_app_ui/screens/transfer_screen.dart';
import 'package:bank_app_ui/widgets/account_balance_card.dart';
import 'package:bank_app_ui/widgets/quick_action_tile.dart';
import 'package:bank_app_ui/widgets/recent_transaction_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/route_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List recentTransactionsData = [
      {
        'transactionIcon': 'assets/spotify_icon.svg',
        'transactionAmt': "-£199",
        "transactionDate": "Dec 15, 2023",
        "transactionIconName": "Spotify",
        'debit': true,
      },
      {
        'transactionIcon': 'assets/netflix_icon.svg',
        'transactionAmt': "-£649",
        "transactionDate": "Jan 01, 2023",
        "transactionIconName": "Netflix",
        'debit': true,
      },
      {
        'transactionIcon': 'assets/spotify_icon.svg',
        'transactionAmt': "+£1445.90",
        "transactionDate": "Feb 12, 2023",
        "transactionIconName": "Upwork",
        'debit': false,
      },
    ];
    final List quickActionsData = [
      {
        'icon': 'assets/send_icon.svg',
        'title': 'Send',
        'onTap': () {
          Get.to(
            () => TransferScreen(),
            transition: Transition.fadeIn,
            duration: Duration(milliseconds: 400),
          );
        },
      },
      {'icon': 'assets/receive_icon.svg', 'title': 'Receive', 'onTap': () {}},
      {'icon': 'assets/lock_icon.svg', 'title': 'Lock card', 'onTap': () {}},
      {'icon': 'assets/settings_icon.svg', 'title': 'Settings', 'onTap': () {}},
    ];

    return SafeArea(
      child: Scaffold(
        // * APPBAR
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0.0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF666666),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Jessedancr',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A1931),
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: SvgPicture.asset('assets/notif_icon.svg'),
            ),
          ],
        ),

        // * BODY
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
          child: Column(
            children: [
              AccountBalanceCard(),
              SizedBox(height: 20),

              // * Quick actions tiles
              SizedBox(
                width: double.infinity,
                height: 90,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (
                      int index = 0;
                      index < quickActionsData.length;
                      index++
                    )
                      QuickActionTile(
                        onTap: quickActionsData[index]['onTap'],
                        actionTitle: quickActionsData[index]['title'],
                        child: SvgPicture.asset(
                          quickActionsData[index]['icon'],
                        ),
                      ),
                  ],
                ),
              ),

              SizedBox(height: 20),
              // * Recent transactions text
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recent transactions",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Color(0xFF0A1931),
                    ),
                  ),

                  Text(
                    'See all',
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // * Recent transactions tile
              Expanded(
                child: ListView.builder(
                  itemCount: recentTransactionsData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7.0),
                      child: RecentTransactionTile(
                        transactionIcon: SvgPicture.asset(
                          recentTransactionsData[index]['transactionIcon'],
                        ),
                        transactionAmt:
                            recentTransactionsData[index]['transactionAmt'],
                        transactionDate:
                            recentTransactionsData[index]['transactionDate'],
                        transactionIconName:
                            recentTransactionsData[index]['transactionIconName'],
                        debit: recentTransactionsData[index]['debit'],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
