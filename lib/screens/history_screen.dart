import 'package:flutter/material.dart';

import '../models/history_model.dart';
import '../services/firebase_service.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  Color stateColor(String state) {
    switch (state) {
      case "NORMAL":
        return Colors.green;

      case "WARNING":
        return Colors.orange;

      case "DANGER":
        return Colors.red;

      case "IDLE":
        return Colors.grey;

      case "PREPUMP":
        return Colors.blue;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final FirebaseService firebaseService = FirebaseService();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 3,
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history),
            SizedBox(width: 8),
            Text(
              "History Records",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),

      body: StreamBuilder<List<HistoryModel>>(
        stream: firebaseService.historyStream,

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

          final history = [...snapshot.data!];

          // ล่าสุดอยู่ด้านบน
          history.sort(
            (a, b) => b.id.compareTo(a.id),
          );

          return Padding(
            padding: const EdgeInsets.all(15),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "System History",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "${history.length} Records",
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 15),

                Expanded(
                  child: Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: history.isEmpty
                        ? const Center(
                            child: Text(
                              "No history records",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          )

                        : SingleChildScrollView(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,

                              child: DataTable(
                                headingRowHeight: 55,
                                dataRowMinHeight: 55,
                                dataRowMaxHeight: 60,
                                columnSpacing: 28,
                                horizontalMargin: 18,

                                columns: const [
                                  DataColumn(
                                    label: Text(
                                      "Date",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "Time",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "State",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "Message",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "Pump",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "Valve",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "Sitting",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "FSR1",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "FSR2",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "FSR3",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "FSR4",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "FSR5",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  DataColumn(
                                    label: Text(
                                      "FSR6",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],

                                rows: history.map((item) {
                                  return DataRow(
                                    cells: [
                                      DataCell(
                                        Text(item.date),
                                      ),

                                      DataCell(
                                        Text(item.time),
                                      ),

                                      DataCell(
                                        Text(
                                          item.state,
                                          style: TextStyle(
                                            color: stateColor(
                                              item.state,
                                            ),
                                            fontWeight:
                                                FontWeight.bold,
                                          ),
                                        ),
                                      ),

                                      DataCell(
                                        SizedBox(
                                          width: 220,
                                          child: Text(
                                            item.message,
                                          ),
                                        ),
                                      ),

                                      DataCell(
                                        Row(
                                          children: [
                                            Icon(
                                              item.pump
                                                  ? Icons.check_circle
                                                  : Icons.cancel,
                                              size: 18,
                                              color: item.pump
                                                  ? Colors.green
                                                  : Colors.grey,
                                            ),

                                            const SizedBox(width: 5),

                                            Text(
                                              item.pump
                                                  ? "ON"
                                                  : "OFF",
                                            ),
                                          ],
                                        ),
                                      ),

                                      DataCell(
                                        Row(
                                          children: [
                                            Icon(
                                              item.valve
                                                  ? Icons.check_circle
                                                  : Icons.cancel,
                                              size: 18,
                                              color: item.valve
                                                  ? Colors.green
                                                  : Colors.grey,
                                            ),

                                            const SizedBox(width: 5),

                                            Text(
                                              item.valve
                                                  ? "ON"
                                                  : "OFF",
                                            ),
                                          ],
                                        ),
                                      ),

                                      DataCell(
                                        Text(
                                          "${item.sittingMinute} min",
                                        ),
                                      ),

                                      DataCell(
                                        Text(
                                          item.fsr1
                                              .toStringAsFixed(1),
                                        ),
                                      ),

                                      DataCell(
                                        Text(
                                          item.fsr2
                                              .toStringAsFixed(1),
                                        ),
                                      ),

                                      DataCell(
                                        Text(
                                          item.fsr3
                                              .toStringAsFixed(1),
                                        ),
                                      ),

                                      DataCell(
                                        Text(
                                          item.fsr4
                                              .toStringAsFixed(1),
                                        ),
                                      ),

                                      DataCell(
                                        Text(
                                          item.fsr5
                                              .toStringAsFixed(1),
                                        ),
                                      ),

                                      DataCell(
                                        Text(
                                          item.fsr6
                                              .toStringAsFixed(1),
                                        ),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ),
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