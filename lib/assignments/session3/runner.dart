import 'package:dart_package_1/assignments/session3/data.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/book.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/report.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/users.dart';

class Assignment3 {
  void run() {
    Data data = Data();
    print('Data before edit :');
    Report.show(data);
    Librarian librarian = data.getLibrarianById(1) ?? Librarian('Not Found', 0);

    data.books = librarian.addBook(
      Book('New Book', 'Ahmed Ayman', 2023, 5),
      data.books,
    );
    Student student = data.getStudentById(1) ?? Student('Not Found', 0, []);
    data.books = student.borrowBook(
      data.getBookByTitle('New Book', data.books) ??
          Book('Not Found', 'N/A', 0, 0),
      data.books,
    );
    data.books = student.returnBook('Clean Code', data.books);
    data.books = librarian.removeBook('Refactoring', data.books);
    data.books = librarian.addBook(
      Book.basic("Refactoring", "Martin Fowler"),
      data.books,
    );
    print('\n\n\nData after edit :');
    Report.show(data);
  }
}
