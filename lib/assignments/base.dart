import 'package:dart_package_1/assignments/session2.dart';
import 'package:dart_package_1/constants/clothing_items.dart';

class Assignments {
  static void assignmentRunner() {
    print('Without discount:');
    Assignment2.calcTotalPrice(ClothingItems.withoutDiscount);
    print('\n////////////////////////////////\n\nWith discount:');
    Assignment2.calcTotalPrice(ClothingItems.withDiscount);
  }
}
