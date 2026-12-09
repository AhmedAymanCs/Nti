import 'package:dart_package_1/assignments/session4/data.dart';
import 'package:dart_package_1/assignments/session4/models/hospital.dart';

class Assignment4 {
  static void run() {
    HospitalData data = HospitalData();
    Hospital hospital = Hospital(
      data.dummyDocData,
      data.dummyPatientData,
      data.dummpySurgeoyData,
    );
  }
}
