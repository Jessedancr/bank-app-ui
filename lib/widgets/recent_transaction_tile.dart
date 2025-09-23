import 'package:flutter/material.dart';

class RecentTransactionTile extends StatelessWidget {
  final Widget transactionIcon;
  final String transactionIconName;
  final String transactionDate;
  final String transactionAmt;
  final bool debit;
  const RecentTransactionTile({
    super.key,
    required this.transactionIcon,
    required this.transactionIconName,
    required this.transactionDate,
    required this.transactionAmt,
    this.debit = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        // color: Colors.deepPurple,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFFCFCFCF), width: 2.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // * Icon
              transactionIcon,
              SizedBox(width: 15),

              // * Icon name and date
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transactionIconName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF0A1931),
                    ),
                  ),
                  Text(
                    transactionDate,
                    style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                  ),
                ],
              ),
            ],
          ),

          // * Amt spent
          Text(
            transactionAmt,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: debit ? Color(0xFFDB1818) : Color(0xFF149C22),
            ),
          ),
        ],
      ),
    );
  }
}
