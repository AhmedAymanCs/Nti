import 'package:dart_package_1/assignments/session4/core/enums.dart';
import 'package:dart_package_1/assignments/session4/models/patient.dart';
import 'package:dart_package_1/assignments/session4/core/print_info.dart';

class Doctor implements PrintInfo {
  late int _id;
  late String _name;
  late Specialization _specialization;
  late List<Patient> _patients;

  Doctor({
    required int id,
    required String name,
    required Specialization specialization,
    List<Patient> patients = const [],
  }) {
    _id = id;
    _name = name;
    _specialization = specialization;
    _patients = patients;
  }

  set setDocId(int id) {
    _id = id;
  }

  set setDocName(String name) {
    _name = name;
  }

  set setDocSpecialization(Specialization specialization) {
    _specialization = specialization;
  }

  set setDocPatients(List<Patient> patients) {
    _patients = patients;
  }

  int get getDocId => _id;
  String get getDocName => _name;
  Specialization get getDocSpecialization => _specialization;
  List<Patient> get getDocPatients => _patients;

  @override
  void printInfo() {
    final patientsNames = _patients.isEmpty
        ? 'No patients'
        : _patients.map((p) => '${p.getPatientName}  ID : ${p.getPatientId}\n');

    print(
      'Doctor ID :$_id\n'
      'Doctor Name :$_name\n'
      'Doctor Specialization :${_specialization.name}\n'
      'Doctor Patients :$patientsNames',
    );
  }
}
