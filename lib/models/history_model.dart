class HistoryModel {
  final String id;
  final String date;
  final String time;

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

  HistoryModel({
    required this.id,
    required this.date,
    required this.time,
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

  factory HistoryModel.fromMap(
    String id,
    Map<dynamic, dynamic> data,
  ) {
    return HistoryModel(
      id: id,

      date: data['date']?.toString() ?? '',
      time: data['time']?.toString() ?? '',

      state: data['state']?.toString() ?? 'IDLE',

      message: data['message']?.toString() ?? '',

      fsr1: double.tryParse(
            data['fsr1']?.toString() ?? '0',
          ) ??
          0,

      fsr2: double.tryParse(
            data['fsr2']?.toString() ?? '0',
          ) ??
          0,

      fsr3: double.tryParse(
            data['fsr3']?.toString() ?? '0',
          ) ??
          0,

      fsr4: double.tryParse(
            data['fsr4']?.toString() ?? '0',
          ) ??
          0,

      fsr5: double.tryParse(
            data['fsr5']?.toString() ?? '0',
          ) ??
          0,

      fsr6: double.tryParse(
            data['fsr6']?.toString() ?? '0',
          ) ??
          0,

      pump: data['pump'] == true,

      valve: data['valve'] == true,

      sittingMinute: int.tryParse(
            data['sittingMinute']?.toString() ?? '0',
          ) ??
          0,
    );
  }
}