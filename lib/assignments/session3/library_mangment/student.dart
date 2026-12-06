import 'package:dart_package_1/assignments/session3/library_mangment/user.dart';

class Student extends User {
  int borrowedBooks;
  Student(super.name, super.id, this.borrowedBooks);
}
