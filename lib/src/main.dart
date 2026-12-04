import 'package:dart_package_1/assignments/run_tasks.dart';
import 'package:dart_package_1/tasks/session2.dart';

void main() {
  // taskRunner();

  int? price = Session2Tasks.getProductPrice("Laptop");
  print('Output of Laptop :$price'); // Output: null

  price = Session2Tasks.getProductPrice("Phone");
  print('Output of Phone :$price'); // Output: 8000
}
