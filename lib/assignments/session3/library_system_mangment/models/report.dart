import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/users.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/data.dart';

class Report {
  String _getBorrowedBooksTitles(List<Book?> borrowedBooks) {
    return borrowedBooks
        .map((book) => book?.getTitle)
        .where((title) => title != null)
        .join(', ');
  }

  void show(Data data) {
    print("\nBooks in the Library:");
    for (Book book in data.books) {
      print(
        "Title: ${book.getTitle}, Author: ${book.getAuthor}, Year: ${book.year ?? 'Unkown'}, Available Copies: ${book.availableCopies}",
      );
    }
    print("\nStudents in the Library:");
    for (Student student in data.students) {
      String borrowedBooksTitles = _getBorrowedBooksTitles(
        student.borrowedBooks,
      );
      print(
        "Name: ${student.name}, ID: ${student.id}, Borrowed Books: $borrowedBooksTitles",
      );
    }
    print("\nUsers in the Library:");
    for (Librarian user in data.librarian) {
      print("Name: ${user.name}, ID: ${user.id}");
    }
  }
}
