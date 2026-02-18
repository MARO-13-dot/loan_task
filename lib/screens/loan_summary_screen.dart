import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_13/screens/home_screen.dart';
import 'package:task_13/widgets/custom_elevated_button.dart';
import 'package:task_13/widgets/custom_second_card.dart';

import '../widgets/app_color.dart';
import '../widgets/custom_loan_card.dart';

class LoanSummaryScreen extends StatefulWidget {
  const LoanSummaryScreen({super.key});

  @override
  State<LoanSummaryScreen> createState() => _LoanSummaryScreenState();
}

class _LoanSummaryScreenState extends State<LoanSummaryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(AppColors.bgColor),
        appBar: AppBar(
          backgroundColor: Color(AppColors.appbar),
          leading: Icon(Icons.arrow_back_ios,color: Colors.white,),
          title: Center(
            child: Text("Loan Summary",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.white
            ),),
          ),
        ),
      body:Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            CustomLoanCard(title: "Estimated monthly installments", amount: "EGP 150.00", end: "/month"),
SizedBox(height: 30,),
            CustomSecondCard(amount: "EGP 14,500.00", period: "12 Months", rate: "10%", fee: "EGP 50.00"),
          SizedBox(height: 20,),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF2E344B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.info,
                color: Colors.teal,
                size: 24,
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Includes interest and administrative fees. By clicking "Confirm Loan", you agree to our Terms and Conditions.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ),
          ],
        ),
      )
          ]
      ),
    ),
      bottomNavigationBar:
      CustomElevatedButtoo(btntxt:"CONFIRM LOAN", onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
            const
            HomeScreen(),
          ),
        );
      }   ),
    );
  }
}
