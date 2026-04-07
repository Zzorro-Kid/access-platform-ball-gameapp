import 'package:flutter/material.dart';

class ScoreRow extends StatelessWidget {
  final String label;
  final int score;

  const ScoreRow({super.key, required this.label, required this.score});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildLabelText(), _buildScoreText()],
    );
  }

  Text _buildLabelText() {
    return Text(
      label,
      style: const TextStyle(fontSize: 18, color: Colors.white70),
    );
  }

  Text _buildScoreText() {
    return Text(
      '$score',
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}
