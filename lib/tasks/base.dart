import 'package:dart_package_1/tasks/session2/session2.dart';

class Tasks {
  Session2Tasks session2Tasks = Session2Tasks();

  void taskRunner() {
    int? price = session2Tasks.getProductPrice("Laptop");
    print('Output of Laptop :$price'); // Output: null

    price = session2Tasks.getProductPrice("Phone");
    print('Output of Phone :$price'); // Output: 8000
  }
}
