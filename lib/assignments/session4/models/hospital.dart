import 'package:dart_package_1/assignments/session4/models/doctor.dart';
import 'package:dart_package_1/assignments/session4/models/patient.dart';
import 'package:dart_package_1/assignments/session4/core/print_info.dart';
import 'package:dart_package_1/assignments/session4/models/surgeon.dart';

class Hospital implements PrintInfo {
  List<Patient> _patients;
  List<Doctor> _doctors;
  List<Surgeon> _surgeon;
  Hospital(this._doctors, this._patients, this._surgeon);

  set setDoctorsData(List<Doctor> doctors) {
    _doctors = doctors;
  }

  set setSurgeonsData(List<Surgeon> surgeon) {
    _surgeon = surgeon;
  }

  set setDoctorsLibraryData(List<Doctor> doctors) {
    _doctors = doctors;
  }

  set setPatientsData(List<Patient> patients) {
    _patients = patients;
  }

  List<Doctor> get getDoctorsData => _doctors;
  List<Patient> get getPatientsData => _patients;
  List<Surgeon> get getSurgeonData => _surgeon;

  @override
  void printInfo() {
    print('Doctors :$_doctors\nPatients :$_patients');
  }
}
