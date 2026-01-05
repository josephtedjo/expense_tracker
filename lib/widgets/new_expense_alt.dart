import 'package:flutter/material.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key});

  @override
  State<NewExpense> createState() => _NewExpenseState();
}

class _NewExpenseState extends State<NewExpense> {
  var _enteredTitle = '';

  void _saveInputActivityName(String inputValue) {
    _enteredTitle = inputValue;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.all(16),
      child: Column(
        children: [
          TextField(
            onChanged: _saveInputActivityName,
            maxLength: 50,
            decoration: InputDecoration(
              label: Text('Activity name'),
            ),
          ),
          Row(
            children: [
              ElevatedButton(onPressed: () {
                print(_enteredTitle);
              }, child:const Text('Confirm'))
            ],
          )
        ],
      ),
      );
  }
}