import 'package:dart_package_1/tasks/session4/emp_system/models/users.dart';

class EmpSystem {
  static void run() {
    FullTimeEmp fEmp = FullTimeEmp(
      inputId: 1,
      inputName: "Ahmed",
      monthSalary: 1000,
    );
    PartTimeEmp pEmp = PartTimeEmp(
      inputId: 2,
      inputName: 'Ayman',
      salaryPerHour: 500,
    );
    fEmp.setBounce = 2000;
    fEmp.calcSalary();
    pEmp.setHours = 3;
    pEmp.calcSalary();
  }
}
