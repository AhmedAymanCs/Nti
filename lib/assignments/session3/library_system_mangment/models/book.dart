class Book {
  String _title;
  String _author;
  int? year;
  int availableCopies = 0;
  Book(
    this._title,
    this._author,
    this.year,
    this.availableCopies,
  ); //Positional Constructor for full book details

  Book.basic(
    this._title,
    this._author, {
    int? inputYear,
    int? inputAvailableCopies,
  }) {
    year = inputYear;
    availableCopies = inputAvailableCopies ?? 0;
  } //Named Constructor for basic book details

  // Getter and Setter for title
  set setTitle(String title) {
    title.trim().isNotEmpty ? _title = title : print("Title cannot be empty.");
  }

  String get getTitle => _title;

  // Getter and Setter for author
  set setAuthor(String author) {
    author.trim().isNotEmpty
        ? _author = author
        : print("Author cannot be empty.");
  }

  String get getAuthor => _author;
  // decrease available copies
  void decreaseAvailableCopies() {
    if (availableCopies > 0) {
      availableCopies--;
    } else {
      print("No available copies to decrease.");
    }
  }

  // increase available copies
  void increaseAvailableCopies() {
    availableCopies++;
  }
}
