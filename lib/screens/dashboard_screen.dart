import 'package:flutter/material.dart';

import '../models/dashboard_model.dart';
import '../services/firebase_service.dart';
import '../widgets/state_box.dart';
import '../widgets/led_status_box.dart';
import '../widgets/fsr_grid_box.dart';
import '../widgets/compact_status_box.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FirebaseService firebaseService = FirebaseService();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 3,
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.monitor_heart),
            SizedBox(width: 8),
            Text(
              "APAW Dashboard",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),

      body: StreamBuilder<DashboardModel>(
        stream: firebaseService.dashboardStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Firebase Error:\n${snapshot.error}",
                textAlign: TextAlign.center,
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final dashboard = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                StateBox(
                  state: dashboard.state,
                ),

                const SizedBox(height: 6),

                LedStatusBox(
                  state: dashboard.state,
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    Expanded(
                      child: CompactStatusBox(
                        title: "Pump",
                        value: dashboard.pump ? "ON" : "OFF",
                        color: dashboard.pump
                            ? Colors.green
                            : Colors.grey,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Expanded(
                      child: CompactStatusBox(
                        title: "Valve",
                        value: dashboard.valve ? "ON" : "OFF",
                        color: dashboard.valve
                            ? Colors.orange
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                FsrGridBox(
                  fsr1: dashboard.fsr1,
                  fsr2: dashboard.fsr2,
                  fsr3: dashboard.fsr3,
                  fsr4: dashboard.fsr4,
                  fsr5: dashboard.fsr5,
                  fsr6: dashboard.fsr6,
                ),

                const SizedBox(height: 10),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.timer),
                        const SizedBox(width: 10),

                        const Text(
                          "Sitting Time",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Spacer(),

                        Text(
                          "${dashboard.sittingMinute} min",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      dashboard.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}