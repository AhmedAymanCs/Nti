// ignore_for_file: unused_import

import 'package:dart_package_1/tasks/session2/session2.dart';
import 'package:dart_package_1/tasks/session3/animal.dart';
import 'package:dart_package_1/tasks/session3/bank_account.dart';
import 'package:dart_package_1/tasks/session3/student.dart';
import 'package:dart_package_1/tasks/session4/pet_managment.dart';

class Tasks {
  //  Session2Tasks session2Tasks = Session2Tasks();

  void taskRunner() {
    Dog dog = Dog("Buddy");
    Bird bird = Bird("Tweety");
    Fish fish = Fish("Nemo");

    dog.walk(dog.name);
    bird.fly(bird.name);
    bird.walk(bird.name);
    fish.swim(fish.name);
  }
}
