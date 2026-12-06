import 'package:dart_package_1/assignments/session2/session2.dart';
import 'package:dart_package_1/constants/clothing_items.dart';

class Assignments {
  Assignment2 assignment2 = Assignment2();
  void assignmentRunner() {
    print('Without discount:');
    assignment2.calcTotalPrice(ClothingItems.withoutDiscount);
    print('\n////////////////////////////////\n\nWith discount:');
    assignment2.calcTotalPrice(ClothingItems.withDiscount);
  }
}
