mixin Walk {
  void walk(String name) {
    print("$name is walking");
  }
}

mixin Swim {
  void swim(String name) {
    print("$name is swimming");
  }
}
mixin Fly {
  void fly(String name) {
    print("$name is flying");
  }
}

class Animal {
  String name;
  Animal(this.name);
}

class Dog extends Animal with Walk {
  Dog(super.name);
}

class Fish extends Animal with Swim {
  Fish(super.name);
}

class Bird extends Animal with Fly, Walk {
  Bird(super.name);
}

class PetManagment {
  static void run() {
    Dog dog = Dog("Buddy");
    Bird bird = Bird("Tweety");
    Fish fish = Fish("Nemo");

    dog.walk(dog.name);
    bird.fly(bird.name);
    bird.walk(bird.name);
    fish.swim(fish.name);
  }
}
