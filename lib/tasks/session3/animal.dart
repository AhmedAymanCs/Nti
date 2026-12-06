class Animal {
  String name;
  int age;
  Animal(this.name, this.age);
  void eat() {
    print("Animal $name is eating");
  }
}

class Lion extends Animal {
  bool isWild;
  Lion(super.name, super.age, this.isWild);
  void roar() {
    print('Lion ${super.name} is roaring');
  }
}

class Elephant extends Animal {
  double tuskLenght;
  Elephant(super.name, super.age, this.tuskLenght);
  void sprayWater() {
    print('Elephant ${super.name} is spraying water with trunk');
  }
}
