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
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "LED State",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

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
          width: active ? 42 : 34,
          height: active ? 42 : 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? color : Colors.grey.shade300,
            boxShadow: active
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.6),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ]
                : [],
          ),
        ),

        const SizedBox(height: 10),

        Text(
          name,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: active ? color : Colors.black54,
          ),
        ),
      ],
    );
  }
}