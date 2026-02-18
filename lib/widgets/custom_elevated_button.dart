import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomElevatedButtoo extends StatelessWidget {
  final String btntxt;
  final VoidCallback onPressed;
  const CustomElevatedButtoo({super.key, required this.btntxt, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed:onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          child: Text(btntxt),
        ),
      ),
    );
  }
}
