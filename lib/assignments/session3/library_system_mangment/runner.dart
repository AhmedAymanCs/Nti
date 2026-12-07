import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/data.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/report.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/users.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/system_managment.dart';

class Assignment3 {
  void run() {
    Report report = Report();
    Data data = Data();
    SystemManagment system = SystemManagment();
    Librarian librarian =
        data.getLibrarianById(1) ??
        Librarian('Not Found', 0); //get librarian by id 1
    Student student3 =
        data.getStudentById(3) ??
        Student('Not Found', 0, []); //get student by id 3
    Student student1 =
        data.getStudentById(1) ??
        Student('Not Found', 0, []); //get student by id 1
    print('Data before edit :');

    report.show(data); //show data before edit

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
    //test student system
    system.studentBorrowBook(student: student3, data: data, title: 'New Book');
    system.studentReturnBook(
      student: student1,
      data: data,
      title: 'Clean Code',
    );
    print('\nData after edit :');
    report.show(
      data,
      showLibrarians: false,
    ); //show data after edit without librarians
  }
}
