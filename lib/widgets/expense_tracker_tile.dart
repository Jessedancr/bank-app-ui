import 'package:flutter/material.dart';

class ExpenseTrackerTile extends StatelessWidget {
  final String expenseTitle;
  final String date;
  final String amt;
  final bool debit;
  const ExpenseTrackerTile({
    super.key,
    required this.amt,
    required this.date,
    required this.expenseTitle,
    this.debit = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        // color: Colors.teal,
        border: BoxBorder.fromLTRB(bottom: BorderSide(color: Colors.grey)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                expenseTitle,
                style: TextStyle(fontSize: 14, color: Colors.black),
              ),
              Text(date, style: TextStyle(fontSize: 8, color: Colors.grey)),
            ],
          ),

          // * Amt
          Text(
            amt,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: debit ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
