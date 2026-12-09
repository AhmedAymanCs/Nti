import 'package:dart_package_1/assignments/session4/models/doctor.dart';
import 'package:dart_package_1/assignments/session4/models/patient.dart';
import 'package:dart_package_1/assignments/session4/core/print_info.dart';

class Hospital implements PrintInfo {
  List<Patient> _patients;
  List<Doctor> _doctors;

  Hospital(this._doctors, this._patients);

  set setDoctorsLibraryData(List<Doctor> doctors) {
    _doctors = doctors;
  }

  set setPatientsLibraryData(List<Patient> patients) {
    _patients = patients;
  }

  List<Doctor> get getDoctorsLibraryData => _doctors;
  List<Patient> get getPatientsLibraryData => _patients;

  @override
  void printInfo() {
    print('Doctors :$_doctors\nPatients :$_patients');
  }
}
