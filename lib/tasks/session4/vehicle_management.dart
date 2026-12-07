mixin Drive {
  void drive(String name) {
    print("$name is driving");
  }
}

mixin Fly {
  void fly(String name) {
    print("$name is flying");
  }
}
mixin Sail {
  void sail(String name) {
    print("$name is sailing");
  }
}

class Vehicle {
  String name;
  Vehicle(this.name);
}

class Car extends Vehicle with Drive {
  Car(super.name);
}

class Boat extends Vehicle with Sail {
  Boat(super.name);
}

class Airplane extends Vehicle with Fly {
  Airplane(super.name);
}

class VehicleManagement {
  static void run() {
    Car car = Car("Toyota");
    Boat boat = Boat("Yacht");
    Airplane airplane = Airplane("Boeing");

    car.drive(car.name);
    boat.sail(boat.name);
    airplane.fly(airplane.name);
  }
}
