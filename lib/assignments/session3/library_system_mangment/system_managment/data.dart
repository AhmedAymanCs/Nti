import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/users.dart';

class Data {
  late List<Student> students;
  late List<Librarian> librarian;
  late List<Book> books;
  Data() {
    books = getFakeBooks();
    librarian = getLibrarianData();
    students = getStudentData(books);
  }
  //Data for students
  Student? getStudentById(int id) {
    for (Student student in students) {
      if (student.id == id) {
        return student;
      }
    }
    print('Student with ID $id not found');
    return null;
  }

  List<Student> getStudentData(List<Book> books) {
    return [
      Student('Alice', 1, [
        getBookByTitle('Clean Code', books),
        getBookByTitle('The Pragmatic Programmer', books),
      ]),
      Student('Bob', 2, [getBookByTitle('Design Patterns', books)]),
      Student('Charlie', 3, []),
      Student('David', 4, [
        getBookByTitle('Refactoring', books),
        getBookByTitle('Introduction to Algorithms', books),
      ]),
      Student('Eve', 5, [
        getBookByTitle('Dart Apprentice', books),
        getBookByTitle('The Mythical Man-Month', books),
        getBookByTitle('Code Complete', books),
      ]),
    ];
  }

  //Data for librarians
  Librarian? getLibrarianById(int id) {
    for (Librarian librarian in librarian) {
      if (librarian.id == id) {
        return librarian;
      }
    }
    print('Librarian with ID $id not found');
    return null;
  }

  List<Librarian> getLibrarianData() {
    return [Librarian('Librarian1', 1), Librarian('Librarian2', 2)];
  }

  //Data for books
  Book? getBookByTitle(String title, List<Book> books) {
    for (Book book in books) {
      if (book.getTitle == title) {
        return book;
      }
    }
    print('Book with title "$title" not found');
    return null;
  }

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
