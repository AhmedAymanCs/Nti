import 'package:dart_package_1/assignments/session4/core/print_info.dart';

class Patient implements PrintInfo {
  int _id;
  String _name;
  int _age;
  List<MedicalHistory> _medHistory;
  Patient(this._id, this._age, this._name, this._medHistory);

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
    print(
      'Patient ID :$_id\nPatient Name :$_name\nPatient age :$_age\nMedicalHistory :$_medHistory',
    );
  }
}

class MedicalHistory {
  String diagnosis;
  String treatment;
  DateTime date;
  bool isChronic;

  MedicalHistory(this.diagnosis, this.treatment, this.date, this.isChronic);
}
