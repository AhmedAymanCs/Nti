import 'package:dart_package_1/assignments/session2.dart';
import 'package:dart_package_1/constants/constants.dart';

void main() {
  print('Without discount:');
  Assignment2.calcTotalPrice(Constants.clothingItems);
  print('\n////////////////////////////////\nWith discount:');
  Assignment2.calcTotalPrice(Constants.clothingItemsWithDiscount);
}
