// ignore_for_file: unused_import

import 'package:dart_package_1/assignments/run_assignments.dart';
import 'package:dart_package_1/tasks/session2.dart';

void main() {
  // assignmentRunner();

  int? price = Session2Tasks.getProductPrice("Laptop");
  print('Output of Laptop :$price'); // Output: null

  price = Session2Tasks.getProductPrice("Phone");
  print('Output of Phone :$price'); // Output: 8000
}
