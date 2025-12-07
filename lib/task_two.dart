// ignore_for_file: avoid_print

class BankAccount {
  // ignore: prefer_final_fields
  int _balance = 0;
  int get getBalance => _balance;

  deposit(int amount) {
    if (amount > 0) {
      _balance = _balance + amount;
    } else {
      throw Exception('Please Enter a valid amount');
    }
  }

  withdraw(int amount) {
    if (amount > 0) {
      if (amount < _balance) {
        _balance = _balance - amount;
      } else {
        throw Exception(
          'You exceeded the balance , Pleas Enter a valid amount',
        );
      }
    } else {
      throw Exception('Please Enter a valid amount');
    }
  }
}

void main(){
  
  BankAccount account = BankAccount();
  print(account.getBalance);
  account.deposit(50);
  print(account.getBalance);
  account.withdraw(45);
  print(account.getBalance);

}