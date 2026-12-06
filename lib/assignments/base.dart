import 'package:dart_package_1/assignments/session2/session2.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/book.dart';
import 'package:dart_package_1/constants/clothing_items.dart';

class Assignments {
  void assignmentRunner() {}

  List<Book> getFakeBooks() {
    return [
      Book('Clean Code', 'Robert C. Martin', 3, 2008),
      Book('The Pragmatic Programmer', 'Andrew Hunt', 2, 1999),
      Book('Design Patterns', 'Erich Gamma', 4, 1994),
      Book('Refactoring', 'Martin Fowler', 2, 1999),
      Book('Introduction to Algorithms', 'Thomas H. Cormen', 5, 2009),
      Book('Dart Apprentice', 'Jonathan Sande', 3, 2022),
      Book('The Mythical Man-Month', 'Fred Brooks', 1, 1975),
      Book.basic('Code Complete', 'Steve McConnell', availableCopies: 2),
      Book('Head First Java', 'Kathy Sierra', 3, 2005),
      Book.basic('Flutter in Action', 'Eric Windmill'), // named constructor
      Book.basic('Learning Python', 'Mark Lutz'),
    ];
  }
}
