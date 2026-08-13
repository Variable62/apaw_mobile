class DashboardModel {
  final String state;
  final String message;

  final double fsr1;
  final double fsr2;
  final double fsr3;
  final double fsr4;
  final double fsr5;
  final double fsr6;

  final bool pump;
  final bool valve;

  final int sittingMinute;

  DashboardModel({
    required this.state,
    required this.message,
    required this.fsr1,
    required this.fsr2,
    required this.fsr3,
    required this.fsr4,
    required this.fsr5,
    required this.fsr6,
    required this.pump,
    required this.valve,
    required this.sittingMinute,
  });

  factory DashboardModel.fromMap(Map<dynamic, dynamic> data) {
    return DashboardModel(
      state: data['state']?.toString() ?? 'IDLE',
      message: data['message']?.toString() ?? '',

      fsr1: (data['fsr1'] ?? 0).toDouble(),
      fsr2: (data['fsr2'] ?? 0).toDouble(),
      fsr3: (data['fsr3'] ?? 0).toDouble(),
      fsr4: (data['fsr4'] ?? 0).toDouble(),
      fsr5: (data['fsr5'] ?? 0).toDouble(),
      fsr6: (data['fsr6'] ?? 0).toDouble(),

      pump: data['pump'] == true,
      valve: data['valve'] == true,

      sittingMinute:
          int.tryParse(data['sittingMinute']?.toString() ?? '0') ?? 0,
    );
  }
}