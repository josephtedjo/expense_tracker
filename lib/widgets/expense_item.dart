import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense_model.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem(this.expense, {super.key});

  final ExpenseModel expense;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              expense.title,
              style: Theme.of(context).textTheme.titleLarge,
              ),
            SizedBox(height: 5,),
            Row(
              children: [
                Text(
                  'IDR ${expense.amount.toStringAsFixed(3)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.primary
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(categoryIcons[expense.category]),
                    const SizedBox(width: 8,),
                    Text(expense.formattedDate)
                  ],
                )
                ],
            )
          ],
        ),
      ),
    );
  }
}