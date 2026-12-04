class BankAccount {
  double _balance = 0;

  set deposite(double amount) {
    if (amount > 0) {
      _balance += amount;
    } else {
      print('Please Enter Correct Data');
    }
  }

  set withdraw(double amount) {
    if (_balance >= amount) {
      _balance -= amount;
    } else {
      print('You Don`t Have cover money');
    }
  }

  double get getBalance => _balance;
}
