import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expense_list.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  final List<ExpenseModel> _registeredExpenses = [
    ExpenseModel(
      title: 'Wizz Mie', 
      amount: 22.000, 
      date: DateTime.now(), 
      category: Category.food
      ),
    ExpenseModel(
      title: 'Cinema', 
      amount: 19.99, 
      date: DateTime.now(), 
      category: Category.leisure
      ),
  ];

  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      // isScrollControlled: true,
      context: context, 
      builder: (ctx) => NewExpense(onAddExpense: _addExpense,)
      );
  }

  void _addExpense(ExpenseModel expense) {
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void _removeExpense(ExpenseModel expense){
    final expenseIndex = _registeredExpenses.indexOf(expense);
    setState(() {
      _registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Expense Deleted'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(label: 'Undo', onPressed: () {
          setState(() {
            _registeredExpenses.insert(expenseIndex, expense);
          });
        }),
        )
      );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    print(width);
    final height = MediaQuery.of(context).size.height;


    final isDarkMode = 
      MediaQuery.of(context).platformBrightness == Brightness.dark;

    Widget mainContent = Center(
      child: Text('No expenses found, Let\'s start add a new one!',
      style: TextStyle(color: Colors.grey),
      ),
    );

    if (_registeredExpenses.isNotEmpty) {
      mainContent = ExpenseList(expenses: _registeredExpenses, onRemoveExpense: _removeExpense,);
    }
    return Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(onPressed: _openAddExpenseOverlay, icon: Icon(Icons.add))
          ],
          title: Text('ExpTracker'),
        ),      
          body: width < 700 ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chart(expenses: _registeredExpenses),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                    child: Text(
                      'Your Expenses', 
                      style: TextStyle(
                        fontSize: 28, 
                        fontWeight: FontWeight.w500, 
                        color: isDarkMode ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.primary
                        ),
                      ),
                  ),
                  SizedBox(height: 18,),
                  Expanded(child: mainContent,),
              ],
          ) : Row(
              children: [
                Container(
                  width: 300,
                  child: Column(
                    children: [
                      Text(
                            'Your Expenses', 
                            style: TextStyle(
                              fontSize: 28, 
                              fontWeight: FontWeight.w500, 
                              color: isDarkMode ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.primary
                              ),
                            ),
                            SizedBox(height: 10),
                        mainContent,
                    ],
                  ),
                ),
                Expanded(child: Chart(expenses: _registeredExpenses)),
                  
              ],
          )
      );
  }
}