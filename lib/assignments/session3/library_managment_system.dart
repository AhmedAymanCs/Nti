import 'package:dart_package_1/assignments/session3/library_mangment/user.dart';

class Book {
  String _title;
  String _author;
  int year;
  int availableCopies;
  Book(this._title, this._author, this.year, this.availableCopies);

  set title(String title) {
    _title = title;
  }

  set author(String author) {
    _author = author;
  }

  String get title => _title;
  String get author => _author;
}

class Student extends User {
  int borrowedBooks;
  Student(super.name, super.id, this.borrowedBooks);
}
