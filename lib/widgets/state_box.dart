import 'package:flutter/material.dart';

class StateBox extends StatelessWidget {
  final String state;

  const StateBox({
    super.key,
    required this.state,
  });

  Color getColor() {
    switch (state) {
      case "NORMAL":
        return Colors.green;
      case "WARNING":
        return Colors.orange;
      case "DANGER":
        return Colors.red;
      case "PREPUMP":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = getColor();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.10),
              Colors.white,
            ],
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.12),
              ),
              child: Icon(
                Icons.monitor_heart,
                size: 42,
                color: color,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "STATE",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    state,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.verified_user_outlined,
              size: 40,
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}