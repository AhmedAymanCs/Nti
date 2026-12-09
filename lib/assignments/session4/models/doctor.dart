import 'package:dart_package_1/assignments/session4/core/enums.dart';
import 'package:dart_package_1/assignments/session4/models/patient.dart';
import 'package:dart_package_1/assignments/session4/core/print_info.dart';

class Doctor implements PrintInfo {
  int _id;
  String _name;
  Specialization _specialization;
  List<Patient> _patients;

  Doctor(this._id, this._name, this._specialization, this._patients);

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
  Specialization get getDocspecialization => _specialization;
  List<Patient> get getDocPatient => _patients;

  @override
  void printInfo() {
    print(
      'Doctor ID :$_id\nDoctor Name :$_name\nDoctor Specialization :$_specialization\nDoctor Patients :$_patients',
    );
  }
}
