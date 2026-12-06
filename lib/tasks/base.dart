// ignore_for_file: unused_import

import 'package:dart_package_1/tasks/session2/session2.dart';
import 'package:dart_package_1/tasks/session3/animal.dart';
import 'package:dart_package_1/tasks/session3/bank_account.dart';
import 'package:dart_package_1/tasks/session3/student.dart';

class Tasks {
  //  Session2Tasks session2Tasks = Session2Tasks();

  void taskRunner() {
    Lion lion = Lion('Scar', 10, true);
    lion.eat();

    Elephant elephant = Elephant('Bigg', 10, 20);

    elephant.sprayWater();
  }
}
