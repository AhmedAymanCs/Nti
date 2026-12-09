import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/users.dart';

class LibraryData {
  late List<Student> students;
  late List<Librarian> librarian;
  late List<Book> books;
  void libraryData() {
    books = getFakeBooks();
    librarian = getLibrarianLibraryData();
    students = getStudentLibraryData(books);
  }

  //LibraryData for students
  Student? getStudentById(int id) {
    for (Student student in students) {
      if (student.id == id) {
        return student;
      }
    }
    print('Student with ID $id not found');
    return null;
  }

  List<Student> getStudentLibraryData(List<Book> books) {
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

  //LibraryData for librarians
  Librarian? getLibrarianById(int id) {
    for (Librarian librarian in librarian) {
      if (librarian.id == id) {
        return librarian;
      }
    }
    print('Librarian with ID $id not found');
    return null;
  }

  List<Librarian> getLibrarianLibraryData() {
    return [Librarian('Librarian1', 1), Librarian('Librarian2', 2)];
  }

  //LibraryData for books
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
      Book('Clean Code', 'Robert C. Martin', 2008, 3),
      Book('The Pragmatic Programmer', 'Andrew Hunt', 1999, 2),
      Book('Design Patterns', 'Erich Gamma', 1994, 4),
      Book('Refactoring', 'Martin Fowler', 1999, 2),
      Book('Introduction to Algorithms', 'Thomas H. Cormen', 2009, 5),
      Book('Dart Apprentice', 'Jonathan Sande', 2022, 3),
      Book('The Mythical Man-Month', 'Fred Brooks', 1975, 1),
      Book.basic(
        'Code Complete',
        'Steve McConnell',
        inputYear: 1999,
        inputAvailableCopies: 2,
      ),
      Book('Head First Java', 'Kathy Sierra', 2005, 3),
      Book.basic(
        'Flutter in Action',
        'Eric Windmill',
        inputAvailableCopies: 3,
      ), // named constructor
      Book.basic('Learning Python', 'Mark Lutz'),
    ];
  }
}
