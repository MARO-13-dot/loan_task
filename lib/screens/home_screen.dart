import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_13/screens/loan_summary_screen.dart';
import 'package:task_13/widgets/app_color.dart';
import 'package:task_13/widgets/custom_first_card.dart';
import 'package:task_13/widgets/custom_slider_card.dart';

import '../widgets/custom_elevated_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  double loanAmount = 14500;
  double loanPeriod = 12;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(AppColors.bgColor),
      appBar: AppBar(
        backgroundColor: Color(AppColors.appbar),
        title: Center(
          child: Text(
            "Loan Calculator",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20
          ),),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            CustomFirstCard(icon: Icons.directions_bike, title:"Vehicle Details", subtitle:"Nissan Sunny 2026", label:"Maximum Funding", amount:"EGP 17,484.50"),
            SizedBox(height: 30,),
            CustomSliderCard(title:"Loan Amount",
                valueText:"EGP ${loanAmount.toStringAsFixed(0)}",
                min:1000, max:17500, value: loanAmount, minLabel:"Min EGP 1k", maxLabel:"Max EGP 17.5k", onChanged: (val) {
                setState(() {
                  loanAmount = val;
                });
              }
            ),
            SizedBox(height:
              30,),
            CustomSliderCard(title:"Loan Period", valueText: "${loanPeriod.toStringAsFixed(0)} Months", min: 3, max: 36, value: loanPeriod, minLabel: "3 Months", maxLabel: "36 Months", onChanged: (val) {
              setState(() {
                loanPeriod = val;
              });
            },
            ),
          ],
        ),
      ),
        bottomNavigationBar: CustomElevatedButtoo(btntxt:"APPLY LOAN", onPressed: () { Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const LoanSummaryScreen(),
          ),
        );
        }, ),
    );
  }
}
