import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomLoanCard extends StatelessWidget {
  final String title;
  final String amount;
  final String end;

  const CustomLoanCard({
    super.key,
    required this.title,
    required this.amount,
    required this.end,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150,
      padding:  EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:  Color(0xFF2E344B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.teal, width: 2),
      ),
      child: Column(
        children: [
          Text(title,
              style:  TextStyle(color: Colors.grey, fontSize: 14)),
           SizedBox(height: 8),
          Text(amount,
              style:  TextStyle(
                  color: Colors.teal,
                  fontSize: 28,
                  fontWeight: FontWeight.bold)),
           SizedBox(height: 4),
          Text(end,
              style:  TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}
