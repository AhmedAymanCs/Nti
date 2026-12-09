import 'package:dart_package_1/assignments/session3/library_system_mangment/models/book.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/report.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/models/users.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/data.dart';
import 'package:dart_package_1/assignments/session3/library_system_mangment/system_managment/system_managment.dart';

class Assignment3 {
  void run() {
    Report report = Report();
    LibraryData libraryData = LibraryData();
    SystemManagment system = SystemManagment();
    Librarian librarian =
        libraryData.getLibrarianById(1) ??
        Librarian('Not Found', 0); //get librarian by id 1
    Student student3 =
        libraryData.getStudentById(3) ??
        Student('Not Found', 0, []); //get student by id 3
    Student student1 =
        libraryData.getStudentById(1) ??
        Student('Not Found', 0, []); //get student by id 1
    print('LibraryData before edit :');

    report.show(libraryData); //show LibraryData before edit

    // test librarian system
    system.librarianAddBook(
      librarian: librarian,
      LibraryData: libraryData,
      newBook: Book('New Book', 'Ahmed Ayman', 2023, 5),
    );
    system.librarianRemoveBook(
      librarian: librarian,
      LibraryData: libraryData,
      title: 'Refactoring',
    );
    system.librarianAddBook(
      librarian: librarian,
      LibraryData: libraryData,
      newBook: Book.basic('Refactoring', 'Martin Fowler'),
    );
    //test student system
    system.studentBorrowBook(
      student: student3,
      LibraryData: libraryData,
      title: 'New Book',
    );
    system.studentReturnBook(
      student: student1,
      LibraryData: libraryData,
      title: 'Clean Code',
    );
    print('\nLibraryData after edit :');
    report.show(
      libraryData,
      showLibrarians: false,
    ); //show LibraryData after edit without librarians
  }
}
