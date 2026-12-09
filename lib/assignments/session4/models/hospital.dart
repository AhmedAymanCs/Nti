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
    final doctorsInfo = _doctors.isEmpty
        ? 'No doctors'
        : _doctors
              .map(
                (d) =>
                    '\n  - [${d.getDocId}] ${d.getDocName} (${d.getDocSpecialization.name})',
              )
              .join();

    final patientsInfo = _patients.isEmpty
        ? 'No patients'
        : _patients
              .map((p) => '\n  - [${p.getPatientId}] ${p.getPatientName}')
              .join();

    print('Doctors :$doctorsInfo\nPatients :$patientsInfo');
  }
}
