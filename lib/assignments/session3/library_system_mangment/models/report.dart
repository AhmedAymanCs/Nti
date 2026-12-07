import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/data.dart';

class Report {
  static void show(Data data) {
    print("Books in the Library:");
    for (var book in data.books) {
      print(
        "Title: ${book.getTitle}, Author: ${book.getAuthor}, Year: ${book.year ?? 'Unkown'}, Available Copies: ${book.availableCopies}",
      );
    }
    print("\nStudents in the Library:");
    for (var student in data.students) {
      print(
        "Name: ${student.name}, ID: ${student.id}, Borrowed Books: ${student.borrowedBooks.map((book) => book?.getTitle).where((title) => title != null).join(', ')}",
      );
    }
    print("Users in the Library:");
    for (var user in data.librarian) {
      print("Name: ${user.name}, ID: ${user.id}");
    }
  }
}
