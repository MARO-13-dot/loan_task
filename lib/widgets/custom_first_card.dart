import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomFirstCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String label;
  final String amount;
  const CustomFirstCard({super.key, required this.icon, required this.title, required this.subtitle, required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:  Color(0xFF2E344B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.teal, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.teal,
                child: Icon(icon,),
              ),
               SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style:  TextStyle(
                          color: Colors.grey, fontSize: 14)),
                  Text(subtitle,
                      style:  TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                ],
              )
            ],
          ),
           Divider(color: Colors.grey),
           SizedBox(height: 8),
          Text(label,
              style:  TextStyle(color: Colors.grey, fontSize: 14)),
           SizedBox(height: 4),
          Text(amount,
              style:  TextStyle(
                  color: Colors.teal,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}


