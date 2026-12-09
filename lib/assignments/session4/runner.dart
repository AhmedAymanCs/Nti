// ignore_for_file: unused_local_variable

import 'package:dart_package_1/assignments/session4/core/constants.dart';
import 'package:dart_package_1/assignments/session4/data.dart';
import 'package:dart_package_1/assignments/session4/models/doctor.dart';
import 'package:dart_package_1/assignments/session4/models/hospital.dart';
import 'package:dart_package_1/assignments/session4/models/patient.dart';
import 'package:dart_package_1/assignments/session4/models/surgeon.dart';

class Assignment4 {
  static void run() {
    HospitalData data = HospitalData();
    Hospital hospital = Hospital(
      data.dummyDocData,
      data.dummyPatientData,
      data.dummpySurgeoyData,
    );

    List<Doctor> docEmp = hospital.getDoctorsData;
    List<Patient> patientEmp = hospital.getPatientsData;
    List<Surgeon> surgeonEmp = hospital.getSurgeonData;
    Doctor doc1 = Doctor(
      id: docEmp[Constants.firstIndex].getDocId,
      name: docEmp[Constants.firstIndex].getDocName,
      specialization: docEmp[Constants.firstIndex].getDocSpecialization,
      patients: docEmp[Constants.firstIndex].getDocPatients,
    );
    Doctor doc2 = Doctor(
      id: docEmp[Constants.firstIndex].getDocId,
      name: docEmp[Constants.firstIndex].getDocName,
      specialization: docEmp[Constants.firstIndex].getDocSpecialization,
      patients: docEmp[Constants.firstIndex].getDocPatients,
    );
    Patient patient1 = Patient(
      id: patientEmp[Constants.firstIndex].getPatientId,
      age: patientEmp[Constants.firstIndex].getPatientAge,
      name: patientEmp[Constants.firstIndex].getPatientName,
      medHistory: patientEmp[Constants.firstIndex].getPatientMedHistory,
    );

    Surgeon surgeon1 = Surgeon(
      id: surgeonEmp[Constants.firstIndex].getDocId,
      name: surgeonEmp[Constants.firstIndex].getDocName,
      specialization: surgeonEmp[Constants.firstIndex].getDocSpecialization,
      patients: surgeonEmp[Constants.firstIndex].getDocPatients,
    );
    doc1.printInfo();
    patient1.printInfo();
    hospital.printInfo();
    surgeon1.performSurgery(surgeon1.getDocName);
  }
}
