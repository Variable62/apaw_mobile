import 'package:flutter/material.dart';

import 'fsr_gauge.dart';

class FsrGridBox extends StatelessWidget {
  final double fsr1;
  final double fsr2;
  final double fsr3;
  final double fsr4;
  final double fsr5;
  final double fsr6;

  const FsrGridBox({
    super.key,
    required this.fsr1,
    required this.fsr2,
    required this.fsr3,
    required this.fsr4,
    required this.fsr5,
    required this.fsr6,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        child: Column(
          children: [
            const Text(
              "FSR Sensor",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,

              // ความสูงของ FSR แต่ละช่อง
              mainAxisExtent: 155,

              // ระยะระหว่างแถว
              mainAxisSpacing: 10,

              // ระยะระหว่างซ้าย-ขวา
              crossAxisSpacing: 16,

              children: [
                FsrGauge(
                  name: "FSR1",
                  value: fsr1,
                ),
                FsrGauge(
                  name: "FSR2",
                  value: fsr2,
                ),
                FsrGauge(
                  name: "FSR3",
                  value: fsr3,
                ),
                FsrGauge(
                  name: "FSR4",
                  value: fsr4,
                ),
                FsrGauge(
                  name: "FSR5",
                  value: fsr5,
                ),
                FsrGauge(
                  name: "FSR6",
                  value: fsr6,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}