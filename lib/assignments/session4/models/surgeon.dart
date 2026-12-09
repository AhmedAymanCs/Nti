import 'package:dart_package_1/assignments/session4/models/doctor.dart';

mixin PerformSurgery {
  void performSurgery(String name) {
    print('Doctor $name perform surgeory');
  }
}
mixin TrackNumberOfSurgeries {
  void trackNumberOfSurgeries(int numberOfSurgeories) {
    print(
      'Number of surgeries : ${numberOfSurgeories == 0 ? 'No Surgeries' : numberOfSurgeories}',
    );
  }
}

class Surgeon extends Doctor with PerformSurgery, TrackNumberOfSurgeries {
  Surgeon({
    required super.id,
    required super.name,
    required super.specialization,
    super.patients,
  });
}
