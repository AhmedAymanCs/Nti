import 'package:dart_package_1/assignments/session4/data.dart';
import 'package:dart_package_1/assignments/session4/models/doctor.dart';
import 'package:dart_package_1/assignments/session4/models/hospital.dart';

class Assignment4 {
  static void run() {
    HospitalData data = HospitalData();
    Hospital hospital = Hospital(
      data.dummyDocData,
      data.dummyPatientData,
      data.dummpySurgeoyData,
    );
    int indexOfobject1 = 0;
    int indexOfobject2 = 1;
    List<Doctor> docEmp = hospital.getDoctorsData;
    Doctor doc1 = Doctor(
      id: docEmp[indexOfobject1].getDocId,
      name: docEmp[indexOfobject1].getDocName,
      specialization: docEmp[indexOfobject1].getDocSpecialization,
      patients: docEmp[indexOfobject1].getDocPatient,
    );
    Doctor doc2 = Doctor(
      id: docEmp[indexOfobject2].getDocId,
      name: docEmp[indexOfobject2].getDocName,
      specialization: docEmp[indexOfobject2].getDocSpecialization,
      patients: docEmp[indexOfobject2].getDocPatient,
    );

    doc1.printInfo();
  }
}
