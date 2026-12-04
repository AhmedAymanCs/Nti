import 'package:dart_package_1/assignments/session2.dart';
import 'package:dart_package_1/constants/clothing_items.dart';

void main() {
  print('Without discount:');
  Assignment2.calcTotalPrice(ClothingItems.WithoutDiscount);
  print('\n////////////////////////////////\n\nWith discount:');
  Assignment2.calcTotalPrice(ClothingItems.WithDiscount);
}
