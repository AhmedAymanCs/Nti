import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';

class User {
  String name;
  int id;
  User(this.name, this.id);
}

class Student extends User {
  List<Book?> borrowedBooks;
  Student(super.name, super.id, this.borrowedBooks);

  List<Book> borrowBook(String title, List<Book> books) {
    for (Book item in books) {
      if (item.getTitle == title) {
        borrowedBooks.add(item);
        item.decreaseAvailableCopies();
      }
    }
    return books;
  }

  List<Book> returnBook(String title, List<Book> books) {
    if (borrowedBooks.isNotEmpty) {
      borrowedBooks.removeWhere((item) => item!.getTitle == title);
      for (Book item in books) {
        if (item.getTitle == title) {
          item.increaseAvailableCopies();
        }
      }
    } else {
      print("No borrowed books to return.");
    }
    return books;
  }
}

class Librarian extends User {
  Librarian(super.name, super.id);

  List<Book> addBook(Book newBook, List<Book> booksList) {
    booksList.add(newBook);
    return booksList;
  }

  List<Book> removeBook(String title, List<Book> booksList) {
    booksList.removeWhere((item) => item.getTitle == title);
    return booksList;
  }
}
