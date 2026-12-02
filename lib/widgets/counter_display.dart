
import 'package:flutter/material.dart';

const Color displayMaroon = Color(0xFF800020);
const Color displaySoftMaroon = Color(0xFFF7E9ED);

class CounterDisplay extends StatelessWidget {
  final int counter;

  const CounterDisplay({
    super.key,
    required this.counter,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 38,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: displaySoftMaroon,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: displayMaroon.withValues(alpha: 0.18)
        ),
      ),
      child: Column(
        children: [
          const Text(
            'NILAI COUNTER',
            style: TextStyle(
              color: displayMaroon,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$counter',
            style: const TextStyle(
              color: displayMaroon,
              fontSize: 64,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
