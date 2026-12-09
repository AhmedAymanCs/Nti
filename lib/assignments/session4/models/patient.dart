import 'package:dart_package_1/assignments/session4/core/print_info.dart';

class Patient implements PrintInfo {
  int _id;
  String _name;
  int _age;
  List<MedicalHistory> _medHistory;
  Patient({
    required int id,
    required int age,
    required String name,
    List<MedicalHistory>? medHistory,
  }) : _id = id,
       _age = age,
       _name = name,
       _medHistory = medHistory ?? [];

  set setPatientId(int id) {
    _id = id;
  }

  set setPatientName(String name) {
    _name = name;
  }

  set setPatientage(int age) {
    _age = age;
  }

  set setPatientMedHistory(List<MedicalHistory> medHistory) {
    _medHistory = medHistory;
  }

  int get getPatientId => _id;
  String get getPatientName => _name;
  int get getPatientAge => _age;
  List<MedicalHistory> get getPatientMedHistory => _medHistory;

  @override
  void printInfo() {
    final history = _medHistory.isEmpty
        ? 'No medical history'
        : _medHistory.map((h) => '\n  - $h').join();

    print(
      'Patient ID :$_id\n'
      'Patient Name :$_name\n'
      'Patient age :$_age\n'
      'MedicalHistory :$history',
    );
  }
}

class MedicalHistory {
  String diagnosis;
  String treatment;
  DateTime date;
  bool isChronic;

  MedicalHistory(this.diagnosis, this.treatment, this.date, this.isChronic);
  @override
  String toString() {
    final d =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    return '[$diagnosis | $treatment | $d | ${isChronic ? "Chronic" : "Not chronic"}]';
  }
}
