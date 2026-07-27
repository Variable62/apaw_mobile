import 'package:flutter/material.dart';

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
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> history = [
      {
        "date": "27/07/2026",
        "time": "19:20:11",
        "state": "NORMAL",
        "pressure": "2.95",
        "fsr1": "110",
        "fsr2": "98",
        "fsr3": "120",
        "fsr4": "115",
        "fsr5": "100",
        "fsr6": "95",
        "pump": "OFF",
        "valve": "OFF",
        "gyx": "2",
        "gyy": "-1",
      },
      {
        "date": "27/07/2026",
        "time": "20:10:08",
        "state": "WARNING",
        "pressure": "3.00",
        "fsr1": "130",
        "fsr2": "135",
        "fsr3": "125",
        "fsr4": "120",
        "fsr5": "118",
        "fsr6": "122",
        "pump": "ON",
        "valve": "OFF",
        "gyx": "4",
        "gyy": "0",
      },
    ];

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
      body: Padding(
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
                child: SingleChildScrollView(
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
                            label: Text("Date",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("Time",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("State",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("Pressure",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("Pump",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("Valve",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("GyX",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("GyY",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("FSR1",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("FSR2",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("FSR3",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("FSR4",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("FSR5",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),

                        DataColumn(
                            label: Text("FSR6",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold))),
                      ],

                      rows: history.map((item) {
                        return DataRow(
                          cells: [

                            DataCell(Text(item["date"])),

                            DataCell(Text(item["time"])),

                            DataCell(
                              Text(
                                item["state"],
                                style: TextStyle(
                                  color: stateColor(item["state"]),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            DataCell(
                              Text("${item["pressure"]} PSI"),
                            ),

                            DataCell(
                              Row(
                                children: [
                                  Icon(
                                    item["pump"] == "ON"
                                        ? Icons.check_circle
                                        : Icons.cancel,
                                    size: 18,
                                    color: item["pump"] == "ON"
                                        ? Colors.green
                                        : Colors.grey,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(item["pump"]),
                                ],
                              ),
                            ),

                            DataCell(
                              Row(
                                children: [
                                  Icon(
                                    item["valve"] == "ON"
                                        ? Icons.check_circle
                                        : Icons.cancel,
                                    size: 18,
                                    color: item["valve"] == "ON"
                                        ? Colors.green
                                        : Colors.grey,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(item["valve"]),
                                ],
                              ),
                            ),

                            DataCell(Text("${item["gyx"]}°")),
                            DataCell(Text("${item["gyy"]}°")),

                            DataCell(Text(item["fsr1"])),
                            DataCell(Text(item["fsr2"])),
                            DataCell(Text(item["fsr3"])),
                            DataCell(Text(item["fsr4"])),
                            DataCell(Text(item["fsr5"])),
                            DataCell(Text(item["fsr6"])),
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
      ),
    );
  }
}