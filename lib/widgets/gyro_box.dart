import 'package:flutter/material.dart';

class GyroBox extends StatelessWidget {
  final int gyX;
  final int gyY;

  const GyroBox({
    super.key,
    required this.gyX,
    required this.gyY,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: gyroCard(
            title: "Gyro X",
            value: "$gyX°",
            icon: Icons.swap_vert,
            color: Colors.blue,
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: gyroCard(
            title: "Gyro Y",
            value: "$gyY°",
            icon: Icons.swap_horiz,
            color: Colors.deepPurple,
          ),
        ),
      ],
    );
  }

  Widget gyroCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),

        child: Column(
          children: [

            Icon(
              icon,
              color: color,
              size: 34,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              value,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}