import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/users.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/data.dart';

class Report {
  // get borrowed books titles from list of books
  String _getBorrowedBooksTitles(List<Book?> borrowedBooks) {
    return borrowedBooks
        .map((book) => book?.getTitle)
        .where((title) => title != null)
        .join(', ');
  }

  // show full report of the library LibraryData including books, students, and users
  void show(LibraryData LibraryData, {bool showLibrarians = true}) {
    // Display the report of the books
    print("\nBooks in the Library:");
    for (Book book in LibraryData.books) {
      print(
        "Title: ${book.getTitle}, Author: ${book.getAuthor}, Year: ${book.year ?? 'Unkown'}, Available Copies: ${book.availableCopies == 0 ? 'Unkwon' : book.availableCopies}",
      );
    }
    // Display the report of the students
    print("\nStudents in the Library:");
    for (Student student in LibraryData.students) {
      String borrowedBooksTitles = _getBorrowedBooksTitles(
        student.borrowedBooks,
      );
      print(
        "Name: ${student.name}, ID: ${student.id}, Number of borrowed books :${student.borrowedBooks.length}, Borrowed Books: $borrowedBooksTitles",
      );
    }
    if (showLibrarians) {
      // Display the report of librarians
      print("\nLibrarians in the Library:");
      for (Librarian user in LibraryData.librarian) {
        print("Name: ${user.name}, ID: ${user.id}");
      }
    }
  }
}
