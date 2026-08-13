import 'package:firebase_database/firebase_database.dart';

import '../models/dashboard_model.dart';
import '../models/history_model.dart';

class FirebaseService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  DatabaseReference get dashboard => _db.child('dashboard');

  DatabaseReference get history => _db.child('history');

  // ============================================================
  // Dashboard
  // ============================================================

  Stream<DashboardModel> get dashboardStream {
    return dashboard.onValue.map((event) {
      final data = event.snapshot.value;

      if (data is Map) {
        return DashboardModel.fromMap(data);
      }

      return DashboardModel(
        state: 'IDLE',
        message: '',
        fsr1: 0,
        fsr2: 0,
        fsr3: 0,
        fsr4: 0,
        fsr5: 0,
        fsr6: 0,
        pump: false,
        valve: false,
        sittingMinute: 0,
      );
    });
  }

  // ============================================================
  // History
  // ============================================================

  Stream<List<HistoryModel>> get historyStream {
    return history.onValue.map((event) {
      final data = event.snapshot.value;

      if (data is! Map) {
        return <HistoryModel>[];
      }

      final List<HistoryModel> records = [];

      data.forEach((key, value) {
        if (value is Map) {
          records.add(
            HistoryModel.fromMap(
              key.toString(),
              value,
            ),
          );
        }
      });


      records.sort((a, b) {
        final aNumber =
            int.tryParse(a.id.replaceFirst('record_', '')) ?? 0;

        final bNumber =
            int.tryParse(b.id.replaceFirst('record_', '')) ?? 0;

        return bNumber.compareTo(aNumber);
      });

      return records;
    });
  }
}