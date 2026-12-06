class User {
  String name;
  int id;
  User(this.name, this.id);
}

class Student extends User {
  int borrowedBooks;
  Student(super.name, super.id, this.borrowedBooks);
}
