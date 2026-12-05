import 'dart:io';

// Extension method to format amounts with Taka symbol
extension AmountFormatter on double {
  String toTaka() {
    return '৳${toStringAsFixed(2)}';
  }
}

// Base Expense class
class Expense {
  String title;
  double amount;
  String category;

  Expense(this.title, this.amount, this.category);

  // Method to be overridden by subclasses
  void display(int index) {
    print('$index. $title - ${amount.toTaka()} - $category');
  }
}

// Food expense (inherits from Expense)
class FoodExpense extends Expense {
  FoodExpense(String title, double amount) : super(title, amount, 'Food');

  @override
  void display(int index) {
    print('$index. $title - ${amount.toTaka()} - $category');
  }
}

// Transport expense (inherits from Expense)
class TransportExpense extends Expense {
  TransportExpense(String title, double amount)
      : super(title, amount, 'Transport');

  @override
  void display(int index) {
    print('$index. $title - ${amount.toTaka()} - $category');
  }
}

// Entertainment expense (inherits from Expense)
class EntertainmentExpense extends Expense {
  EntertainmentExpense(String title, double amount)
      : super(title, amount, 'Entertainment');

  @override
  void display(int index) {
    print('$index. $title - ${amount.toTaka()} - $category');
  }
}

void main() {
  // Store expenses using parent class type (polymorphism)
  List<Expense> expenses = [];

  bool running = true;

  while (running) {
    print('\n===== Expense Tracker =====');
    print('1. Add Expense');
    print('2. View All Expenses');
    print('3. Show Total Expenses');
    print('4. Exit');
    stdout.write('Choose Option: ');

    String? choice = stdin.readLineSync();

    if (choice == '1') {
      // Add Expense
      stdout.write('\nEnter Expense Title: ');
      String title = stdin.readLineSync() ?? '';

      stdout.write('Enter Expense Amount: ');
      String amountInput = stdin.readLineSync() ?? '0';
      double amount = double.tryParse(amountInput) ?? 0.0;

      stdout.write('Enter Category: ');
      String category = stdin.readLineSync() ?? '';

      // Polymorphism: parent type reference holds child object
      Expense newExpense;

      if (category.toLowerCase() == 'food') {
        newExpense = FoodExpense(title, amount);
      } else if (category.toLowerCase() == 'transport') {
        newExpense = TransportExpense(title, amount);
      } else if (category.toLowerCase() == 'entertainment') {
        newExpense = EntertainmentExpense(title, amount);
      } else {
        newExpense = Expense(title, amount, category);
      }

      expenses.add(newExpense);
      print('Expense Added Successfully!');
    } else if (choice == '2') {
      // View All Expenses
      if (expenses.isEmpty) {
        print('\nNo expenses recorded yet.');
      } else {
        print('\n===== All Expenses =====');
        for (int i = 0; i < expenses.length; i++) {
          expenses[i].display(i + 1);
        }
      }
    } else if (choice == '3') {
      // Show Total Expenses
      double total = 0;
      for (int i = 0; i < expenses.length; i++) {
        total = total + expenses[i].amount;
      }
      print('Total Expenses: ${total.toTaka()}');
    } else if (choice == '4') {
      // Exit
      print('Thank you for using Expense Tracker!');
      running = false;
    } else {
      print('Invalid option. Please try again.');
    }
  }
}