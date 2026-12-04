import 'package:dart_package_1/tasks/session2.dart';

class Tasks {
  static void taskRunner() {
    int? price = Session2Tasks.getProductPrice("Laptop");
    print('Output of Laptop :$price'); // Output: null

    price = Session2Tasks.getProductPrice("Phone");
    print('Output of Phone :$price'); // Output: 8000
  }
}
