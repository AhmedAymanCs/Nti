// ignore_for_file: unused_import

import 'package:dart_package_1/tasks/session2/session2.dart';
import 'package:dart_package_1/tasks/session3/bank_account.dart';
import 'package:dart_package_1/tasks/session3/student.dart';

class Tasks {
  //  Session2Tasks session2Tasks = Session2Tasks();

  void taskRunner() {
    BankAccount account = BankAccount();
    account.deposite = 1000;
    print(account.getBalance);

    account.withdraw = 500;
    print(account.getBalance);

    account.withdraw = 2000;
    account.deposite = -1000;
  }
}
