import 'package:flutter/material.dart';

class OptionTile extends StatelessWidget {
  final String option;
  final String description;
  final String correctAnswer;
  final String optionSelected;

  const OptionTile({
    required this.option,
    required this.description,
    required this.correctAnswer,
    required this.optionSelected,
    super.key, required Color tileColor,
  });

  @override
  Widget build(BuildContext context) {
    // Determine border and text colors based on conditions
    Color borderColor = Colors.grey;
    Color textColor = Colors.grey;

    if (description == optionSelected) {
      if (optionSelected == correctAnswer) {
        borderColor = Colors.green.withOpacity(0.7);
        textColor = Colors.green.withOpacity(0.7);
      } else {
        borderColor = Colors.red.withOpacity(0.7);
        textColor = Colors.red.withOpacity(0.7);
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8), // Add spacing between options
      child: Row(
        children: [
          Container(
            width: 40, // Adjust width for consistent size
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: borderColor, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              option,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded( // Allow text to wrap properly
            child: Text(
              description,
              style: const TextStyle(fontSize: 17, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}



class StatTile extends StatelessWidget {
  final String label;
  final int value;

  const StatTile({
    required this.label,
    required this.value,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}

