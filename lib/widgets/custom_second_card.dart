import 'package:flutter/material.dart';

class CustomSecondCard extends StatelessWidget {
  final String amount;
  final String period;
  final String rate;
  final String fee;

  const CustomSecondCard ({
    super.key,
    required this.amount,
    required this.period,
    required this.rate,
    required this.fee,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2E344B), // نفس لون الكاريد اللي فات
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Loan Amount Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Loan Amount", style: TextStyle(color: Colors.grey, fontSize: 16)),
              Text(amount, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),

          // Loan Period Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Loan Period", style: TextStyle(color: Colors.grey, fontSize: 16)),
              Text(period, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 16),

          // Interest Rate Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Interest Rate", style: TextStyle(color: Colors.grey, fontSize: 16)),
              Text(rate, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 16),

          // Admin Fee Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Admin Fee", style: TextStyle(color: Colors.grey, fontSize: 16)),
              Text(fee, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}