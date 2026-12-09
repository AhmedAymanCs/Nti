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
      Patient(
        id: 1,
        age: 35,
        name: 'Ahmed Ali',
        medHistory: [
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
        ],
      ),
      Patient(
        id: 2,
        age: 28,
        name: 'Sara Hassan',
        medHistory: [
          MedicalHistory('Asthma', 'Inhaler', DateTime(2019, 7, 2), true),
        ],
      ),
      Patient(
        id: 3,
        age: 52,
        name: 'Omar Khaled',
        medHistory: [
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
        ],
      ),
    ];
  }

  List<Doctor> getDummyDoctors() {
    final patients = getDummyPatients();

    return [
      Doctor(
        id: 1,
        name: 'Dr. Mohamed Samir',
        specialization: Specialization.cardiology,
        patients: [patients[0], patients[2]],
      ),
      Doctor(
        id: 2,
        name: 'Dr. Shimaa Elkamash',
        specialization: Specialization.pediatrics,
        patients: [patients[1]],
      ),
      Doctor(
        id: 3,
        name: 'Dr. Youssef Hany',
        specialization: Specialization.dentist,
        patients: [patients[0]],
      ),
      Doctor(
        id: 4,
        name: 'Dr. Khaled Fathy',
        specialization: Specialization.surgery,
        patients: [patients[1], patients[2]],
      ),
      Doctor(
        id: 5,
        name: 'Dr. Nour Hamdy',
        specialization: Specialization.orthopedics,
        patients: [patients[2]],
      ),
    ];
  }

  List<Surgeon> getDummySurgeons() {
    final patients = getDummyPatients();

    return [
      Surgeon(
        id: 10,
        name: 'Dr. Khaled Fathy',
        specialization: Specialization.surgery,
        patients: [patients[0], patients[1]],
      ),
      Surgeon(
        id: 11,
        name: 'Dr. Nour Hamdy',
        specialization: Specialization.orthopedics,
      ),
    ];
  }
}
