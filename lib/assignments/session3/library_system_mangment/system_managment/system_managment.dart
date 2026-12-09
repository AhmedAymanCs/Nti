import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/users.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/data.dart';

class SystemManagment {
  //Librarian Managment
  LibraryData librarianAddBook({
    required Librarian librarian,
    required LibraryData LibraryData,
    required Book newBook,
  }) {
    LibraryData.books = librarian.addBook(newBook, LibraryData.books);
    return LibraryData;
  }

  LibraryData librarianRemoveBook({
    required Librarian librarian,
    required LibraryData LibraryData,
    required String title,
  }) {
    LibraryData.books = librarian.removeBook(title, LibraryData.books);
    return LibraryData;
  }

  //Student Managment

  LibraryData studentBorrowBook({
    required Student student,
    required LibraryData LibraryData,
    required String title,
  }) {
    LibraryData.books = student.borrowBook(title, LibraryData.books);
    return LibraryData;
  }

  LibraryData studentReturnBook({
    required Student student,
    required LibraryData LibraryData,
    required String title,
  }) {
    LibraryData.books = student.returnBook(title, LibraryData.books);
    return LibraryData;
  }
}
