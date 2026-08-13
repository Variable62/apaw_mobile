import 'package:flutter/material.dart';

class LedStatusBox extends StatelessWidget {
  final String state;

  const LedStatusBox({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.lightbulb_outline,
                  color: Colors.blue,
                ),
                SizedBox(width: 8),
                Text(
                  "LED State",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                led(
                  "NORMAL",
                  Colors.green,
                  state == "NORMAL",
                ),
                led(
                  "WARNING",
                  Colors.orange,
                  state == "WARNING",
                ),
                led(
                  "DANGER",
                  Colors.red,
                  state == "DANGER",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget led(
    String name,
    Color color,
    bool active,
  ) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: active ? 48 : 40,
          height: active ? 48 : 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? color : Colors.grey.shade300,
            boxShadow: active
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.45),
                      blurRadius: 16,
                      spreadRadius: 3,
                    ),
                  ]
                : [],
          ),
        ),

        const SizedBox(height: 10),

        Text(
          name,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: active ? color : Colors.black45,
          ),
        ),
      ],
    );
  }
}