import 'package:dart_package_1/assignments/session3/data.dart';

class Report {
  static void show() {
    Data data = Data();
    print("Books in the Library:");
    for (var book in data.books) {
      print(
        "Title: ${book.getTitle}, Author: ${book.getAuthor}, Year: ${book.year}, Available Copies: ${book.availableCopies}",
      );
    }
    print("Users in the Library:");
    for (var user in data.librarian) {
      print("Name: ${user.name}, ID: ${user.id}");
    }
  }
}
