class Student {
  String name;
  int age;
  String? grade;
  String? city;

  Student({
    required this.name,
    required this.age,
    this.grade = "Not Assigned",
    this.city = "Unknown",
  });

  void displayInfo() {
    print('Name : $name \n Age : $age \n grade : $grade   \n city : $city');
  }
}
