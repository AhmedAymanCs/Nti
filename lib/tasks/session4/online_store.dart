class Product {
  double price;
  String name;
  Product(this.price, this.name);
  void discount() {}
}

class Book extends Product {
  Book(super.price, super.name);

  @override
  void discount() {
    print("Book 10% discount applied");
  }
}

class Electronic extends Product {
  Electronic(super.price, super.name);

  @override
  void discount() {
    print("Electronic Book 20% discount applied");
  }
}

class Clothes extends Product {
  Clothes(super.price, super.name);

  @override
  void discount() {
    print("Clothes 15% discount applied");
  }
}

class OnlineStore {
  static void run() {
    Book book = Book(10, 'Book Name');
    Electronic electronic = Electronic(20, 'Electronic');
    Clothes clothes = Clothes(15, 'Clothes Name');

    book.discount();
    electronic.discount();
    clothes.discount();
  }
}
