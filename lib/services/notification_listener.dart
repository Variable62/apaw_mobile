    import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import 'notification_service.dart';

class NotificationListenerService {
  final DatabaseReference _dashboard =
      FirebaseDatabase.instance.ref().child('dashboard');

  StreamSubscription<DatabaseEvent>? _subscription;

  String? _lastState;

  void start() {
    _subscription = _dashboard.onValue.listen((event) {
      final data = event.snapshot.value;

      if (data is! Map) {
        return;
      }

      final state = data['state']?.toString().toUpperCase();

      if (state == null) {
        return;
      }

      print('APAW State: $_lastState -> $state');

      // ครั้งแรกที่เปิดแอป
      // จำ state ไว้ก่อน แต่ไม่แจ้งเตือนทันที
      if (_lastState == null) {
        _lastState = state;
        return;
      }

      // State ไม่เปลี่ยน → ไม่ทำอะไร
      if (_lastState == state) {
        return;
      }

      // State เปลี่ยน
      if (state == 'WARNING') {
        NotificationService.showWarning();
      }

      if (state == 'DANGER') {
        NotificationService.showDanger();
      }

      // กลับ NORMAL / IDLE แล้ว
      // ครั้งต่อไปที่เข้า WARNING/DANGER จะแจ้งใหม่ได้
      _lastState = state;
    });

    print('APAW Notification Listener Started');
  }

  void stop() {
    _subscription?.cancel();
    _subscription = null;

    print('APAW Notification Listener Stopped');
  }
}