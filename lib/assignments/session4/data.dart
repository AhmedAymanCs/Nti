import 'package:dart_package_1/assignments/session4/core/enums.dart';
import 'package:dart_package_1/assignments/session4/models/doctor.dart';
import 'package:dart_package_1/assignments/session4/models/patient.dart';
import 'package:dart_package_1/assignments/session4/models/surgeon.dart';

class HospitalData {
  late List<Patient> dummyPatientData;
  late List<Doctor> dummyDocData;
  late List<Surgeon> dummpySurgeoyData;
  HospitalData() {
    dummyDocData = getDummyDoctors();
    dummyPatientData = getDummyPatients();
    dummpySurgeoyData = getDummySurgeons();
  }
  List<Patient> getDummyPatients() {
    return [
      Patient(1, 35, 'Ahmed Ali', [
        MedicalHistory(
          'Diabetes Type 2',
          'Metformin',
          DateTime(2021, 3, 15),
          true,
        ),
        MedicalHistory(
          'Flu',
          'Rest + Paracetamol',
          DateTime(2024, 1, 10),
          false,
        ),
      ]),
      Patient(2, 28, 'Sara Hassan', [
        MedicalHistory('Asthma', 'Inhaler', DateTime(2019, 7, 2), true),
      ]),
      Patient(3, 52, 'Omar Khaled', [
        MedicalHistory(
          'Hypertension',
          'Amlodipine',
          DateTime(2020, 11, 20),
          true,
        ),
        MedicalHistory(
          'Broken arm',
          'Cast for 6 weeks',
          DateTime(2023, 5, 8),
          false,
        ),
      ]),
    ];
  }

  List<Doctor> getDummyDoctors() {
    final patients = getDummyPatients();

    return [
      Doctor(1, 'Dr. Mohamed Samir', Specialization.cardiology, [
        patients[0],
        patients[2],
      ]),
      Doctor(2, 'Dr. Mona Adel', Specialization.pediatrics, [patients[1]]),
    ];
  }

  List<Surgeon> getDummySurgeons() {
    final patients = getDummyPatients();

    return [
      Surgeon(10, 'Dr. Khaled Fathy', Specialization.surgery, [
        patients[0],
        patients[1],
      ]),
      Surgeon(11, 'Dr. Nour Hamdy', Specialization.orthopedics, []),
    ];
  }
}
