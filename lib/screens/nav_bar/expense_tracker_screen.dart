import 'package:bank_app_ui/widgets/bank_app_bar_chart.dart';
import 'package:bank_app_ui/widgets/bank_app_pie_chart.dart';
import 'package:bank_app_ui/widgets/expense_tracker_tile.dart';
import 'package:flutter/material.dart';

class ExpenseTrackerScreen extends StatefulWidget {
  const ExpenseTrackerScreen({super.key});

  @override
  State<ExpenseTrackerScreen> createState() => _ExpenseTrackerScreenState();
}

class _ExpenseTrackerScreenState extends State<ExpenseTrackerScreen> {
  final List chipData = [
    {'label': 'Graph', 'selected': true},
    {'label': 'Pie chart', 'selected': false},
  ];

  final List expenseTrackerFilter = [
    {'label': 'All', 'selected': true},
    {'label': 'UPI', 'selected': false},
    {'label': 'Credit Card', 'selected': false},
  ];

  final List expenseTrackerTileData = [
    {
      'expenseTitle': 'Paytm Merchant via UPI',
      'date': '2024.08.18',
      'amt': '£+25,000',
      'debit': false,
    },
    {
      'expenseTitle': 'DMART via UKBankCreitCard',
      'date': '2024.08.17',
      'amt': '£+2000',
      'debit': false,
    },
    {
      'expenseTitle': 'Furnitures via UKBankCreditCard',
      'date': '2024.02.15',
      'amt': '£-10,000',
      'debit': true,
    },
    {
      'expenseTitle': 'ZARA via UKBankCreditCard',
      'date': '2024.08.18',
      'amt': '£-7000',
      'debit': true,
    },
    {
      'expenseTitle': 'MridulMohak_Gautam via UPI',
      'date': '2024.02.14',
      'amt': '£+2000',
      'debit': false,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // * APPBAR
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Expense Tracker',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0A1931),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Icon(Icons.more_horiz),
          ),
        ],
      ),

      // * BODY
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Household Budget',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      '-£6570',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFC80000),
                      ),
                    ),
                  ],
                ),

                // * Choice Chip
                SizedBox(
                  // color: Colors.teal,
                  width: double.infinity,
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 2,
                    itemBuilder: (context, index) {
                      final isSelected = chipData[index]['selected'] as bool;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: RawChip(
                          color: WidgetStatePropertyAll(
                            isSelected ? Colors.black : Colors.white,
                          ),
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Color(0xFF3C3C43).withOpacity(0.6),
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                          ),
                          selected: isSelected,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(20),
                          ),
                          side: BorderSide(color: Colors.transparent),
                          label: Text(chipData[index]['label']),
                          showCheckmark: false,
                          onSelected: (value) {
                            setState(() {
                              if (!isSelected) {
                                for (var data in chipData) {
                                  data['selected'] = false;
                                }
                                chipData[index]['selected'] = true;
                              }
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            if (chipData[0]['selected'] == true) BankAppBarChart(),

            if (chipData[1]['selected'] == true) BankAppPieChart(),
            SizedBox(height: 44),

            // * Expense Tracker Filter
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  final isSelected =
                      expenseTrackerFilter[index]['selected'] as bool;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: RawChip(
                      color: WidgetStatePropertyAll(
                        isSelected ? Colors.black : Colors.white,
                      ),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : Color(0xFF3C3C43).withOpacity(0.6),
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                      ),
                      selected: isSelected,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      side: BorderSide(color: Colors.transparent),
                      label: Text(expenseTrackerFilter[index]['label']),
                      showCheckmark: false,
                      onSelected: (value) {
                        setState(() {
                          if (!isSelected) {
                            for (var filter in expenseTrackerFilter) {
                              filter['selected'] = false;
                            }
                            expenseTrackerFilter[index]['selected'] = true;
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: expenseTrackerTileData.length,
                itemBuilder: (context, index) {
                  return ExpenseTrackerTile(
                    amt: expenseTrackerTileData[index]['amt'],
                    date: expenseTrackerTileData[index]['date'],
                    expenseTitle: expenseTrackerTileData[index]['expenseTitle'],
                    debit: expenseTrackerTileData[index]['debit'] as bool,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
