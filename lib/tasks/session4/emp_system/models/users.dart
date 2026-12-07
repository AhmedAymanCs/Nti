abstract class Employee {
  late int id;
  late String name;
  Employee({required int inputId, required String inputName}) {
    id = inputId;
    name = inputName;
  }
  void calcSalary() {}
}

class FullTimeEmp extends Employee {
  double _bounce = 0;
  double monthSalary;
  FullTimeEmp({
    required super.inputId,
    required super.inputName,
    required this.monthSalary,
  });
  set setBounce(double bounce) {
    _bounce = bounce > 0 ? bounce : 0;
  }

  double get getBounce => _bounce;

  @override
  void calcSalary() {
    double salary = monthSalary + _bounce;
    print('Salary ${super.name}  : \$$salary');
  }
}

class PartTimeEmp extends Employee {
  double _hours = 0;
  double salaryPerHour;
  PartTimeEmp({
    required super.inputId,
    required super.inputName,
    required this.salaryPerHour,
  });
  set setHours(double hours) {
    _hours = hours > 0 ? hours : 0;
  }

  double get getHours => _hours;

  @override
  void calcSalary() {
    double salary = salaryPerHour * _hours;
    print('Salary ${super.name}  : \$$salary');
  }
}
