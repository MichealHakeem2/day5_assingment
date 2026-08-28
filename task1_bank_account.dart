class BankAccount {
  static int _idCounter = 1;
  late int accountID;
  double balance;

  BankAccount([this.balance = 0.0]) {
    accountID = _idCounter++;
  }

  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
    }
  }

  void withdraw(double amount) {
    if (amount > 0 && balance >= amount) {
      balance -= amount;
    }
  }
}

void main() {
  BankAccount acc1 = BankAccount();
  BankAccount acc2 = BankAccount(500);

  print("Acc1 initial balance: ${acc1.balance}");
  acc1.deposit(200);
  print("Acc1 after deposit 200: ${acc1.balance}");
  acc1.withdraw(50);
  print("Acc1 after withdraw 50: ${acc1.balance}");

  print("Acc2 initial balance: ${acc2.balance}");
  acc2.withdraw(600);
  print("Acc2 after trying withdraw 600: ${acc2.balance}");
}
