import 'package:flutter/material.dart';

class FsrGauge extends StatelessWidget {
  final String name;
  final double value;

  const FsrGauge({
    super.key,
    required this.name,
    required this.value,
  });

  Color getColor() {
    if (value < 80) {
      return Colors.green;
    } else if (value < 150) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  String getStatus() {
    if (value < 80) {
      return "NORMAL";
    } else if (value < 150) {
      return "HIGH";
    } else {
      return "DANGER";
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = getColor();

    final progress =
        (value / 200).clamp(0.0, 1.0);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 7),

        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 82,
              height: 82,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 9,
                strokeCap: StrokeCap.round,
                backgroundColor:
                    Colors.grey.shade200,
                color: color,
              ),
            ),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value.toInt().toString(),
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  "mmHg",
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 7),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 3,
          ),
          decoration: BoxDecoration(
            color: color.withOpacity(0.10),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            getStatus(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}