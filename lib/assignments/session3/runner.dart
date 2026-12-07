import 'package:dart_package_1/assignments/session3/data.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/book.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/report.dart';
import 'package:dart_package_1/assignments/session3/library_mangment/users.dart';
import 'package:dart_package_1/assignments/session3/system_managment.dart';

class Assignment3 {
  void run() {
    Data data = Data();
    Librarian librarian = data.getLibrarianById(1) ?? Librarian('Not Found', 0);
    Student student3 =
        data.getStudentById(3) ??
        Student('Not Found', 0, []); //name match with id
    Student student1 =
        data.getStudentById(1) ??
        Student('Not Found', 0, []); //name match with id
    print('Data before edit :');
    Report.show(data);
    // Librarian librarian = data.getLibrarianById(1) ?? Librarian('Not Found', 0);

    // data.books = librarian.addBook(
    //   Book('New Book', 'Ahmed Ayman', 2023, 5),
    //   data.books,
    // );
    // Student student = data.getStudentById(1) ?? Student('Not Found', 0, []);
    // data.books = student.borrowBook(
    //   data.getBookByTitle('New Book', data.books) ??
    //       Book('Not Found', 'N/A', 0, 0),
    //   data.books,
    // );
    // data.books = student.returnBook('Clean Code', data.books);
    // data.books = librarian.removeBook('Refactoring', data.books);
    // data.books = librarian.addBook(
    //   Book.basic("Refactoring", "Martin Fowler"),
    //   data.books,
    // );
    SystemManagment system = SystemManagment();

    // test librarian system
    system.librarianAddBook(
      librarian: librarian,
      data: data,
      newBook: Book('New Book', 'Ahmed Ayman', 2023, 5),
    );
    system.librarianRemoveBook(
      librarian: librarian,
      data: data,
      title: 'Refactoring',
    );
    system.librarianAddBook(
      librarian: librarian,
      data: data,
      newBook: Book.basic('Refactoring', 'Martin Fowler'),
    );

    system.studentBorrowBook(student: student3, data: data, title: 'New Book');
    system.studentReturnBook(
      student: student1,
      data: data,
      title: 'Clean Code',
    );
    print('\nData after edit :');
    Report.show(data);
  }
}
