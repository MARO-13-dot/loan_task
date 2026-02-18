import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomSliderCard extends StatelessWidget {
  final String title;
  final String valueText;
  final double min;
  final double max;
  final double value;
  final String minLabel;
  final String maxLabel;
  final ValueChanged<double> onChanged;
  const CustomSliderCard({super.key, required this.title, required this.valueText, required this.min, required this.max, required this.value, required this.minLabel, required this.maxLabel, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2E344B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + Value
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(color: Colors.grey, fontSize: 14)),
              Text(valueText,
                  style: const TextStyle(
                      color: Colors.teal,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
            ],
          ),

          const SizedBox(height: 16),

          // Slider
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.teal,
              inactiveTrackColor: Colors.grey.shade700,
              thumbColor: Colors.teal,
              trackHeight: 4,
            ),
            child: Slider(
              min: min,
              max: max,
              value: value,
              onChanged: onChanged,
            ),
          ),

          // Min & Max labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(minLabel,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Text(maxLabel,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}