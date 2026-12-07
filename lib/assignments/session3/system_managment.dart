import 'package:dart_package_1/assignments/session3/data.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/book.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/users.dart';

class SystemManagment {
  //Librarian Managment
  Data librarianAddBook({
    required Librarian librarian,
    required Data data,
    required Book newBook,
  }) {
    data.books = librarian.addBook(newBook, data.books);
    return data;
  }

  Data librarianRemoveBook({
    required Librarian librarian,
    required Data data,
    required String title,
  }) {
    data.books = librarian.removeBook(title, data.books);
    return data;
  }

  //Student Managment

  Data studentBorrowBook({
    required Student student,
    required Data data,
    required String title,
  }) {
    data.books = student.borrowBook(title, data.books);
    return data;
  }

  Data studentReturnBook({
    required Student student,
    required Data data,
    required String title,
  }) {
    data.books = student.returnBook(title, data.books);
    return data;
  }
}
