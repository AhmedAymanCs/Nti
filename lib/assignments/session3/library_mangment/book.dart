class Book {
  String _title;
  String _author;
  int year;
  int availableCopies;
  Book(this._title, this._author, this.year, this.availableCopies);

  set title(String title) {
    _title = title;
  }

  set author(String author) {
    _author = author;
  }

  String get getTitle => _title;
  String get getAuthor => _author;
}
