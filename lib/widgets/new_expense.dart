import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense_model.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});

  final void Function(ExpenseModel expense) onAddExpense;



  @override
  State<NewExpense> createState() => _NewExpenseState();
}

class _NewExpenseState extends State<NewExpense> {
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.leisure;

  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year -1, now.month, now.day);
    final lastDate = now;
    final pickedDate = await showDatePicker(context: context,initialDate: now,  firstDate: firstDate, lastDate: lastDate);
    setState(() {
      _selectedDate = pickedDate;
    });
  }

  void _submitExpenseData() {
    final enteredPrice = double.tryParse(_priceController.text);
    final priceIsInvalid = enteredPrice == null || enteredPrice <= 0;
    if( _titleController.text.trim().isEmpty || priceIsInvalid || _selectedDate == null) {
      showDialog(
        context: context, 
        builder: (ctx) => AlertDialog(
          title: Text('Invalid Input!', style: TextStyle(fontWeight: FontWeight.bold),), 
          content: Text('Make sure that all of the list are filled'),
          actions: [
            TextButton(onPressed: () {
              Navigator.pop(ctx);
            }, child: Text('Okay'))
          ],));
          return;
    }
    widget.onAddExpense(
      ExpenseModel(
        title: _titleController.text, 
        amount: enteredPrice, 
        date: _selectedDate!, 
        category: _selectedCategory
        )
        );
      Navigator.pop(context);
  }


  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (ctx, constrains) {
      print(constrains);
      
      return Padding(
      padding: const EdgeInsetsGeometry.fromLTRB(16,48,16,16),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: InputDecoration(
              label: Text('Activity name'),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                  prefixText: 'IDR  ',
                  label: Text('Price',),   
                            ),
                ),
              ),
              const SizedBox(width: 16,),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(_selectedDate == null ? 'No Date Selected' : formatter.format(_selectedDate!)),
                    IconButton(onPressed: _presentDatePicker, icon: const Icon(Icons.calendar_month))
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: 50,),
          Row(
            children: [
              DropdownButton(
                value: _selectedCategory,
                items: Category.values.map(
                  (category) => DropdownMenuItem(
                    value: category,
                    child: Text(
                      category.name.toUpperCase(),
                    ),
                    )
                  ).toList(), 
                onChanged: (value) {
                  setState(() {
                    if (value == null){
                      return ;
                    }
                    _selectedCategory = value;
                  });
                }
                ),
                Spacer(),
              TextButton(onPressed: () {
                Navigator.pop(context);
              }, 
              child: Text('Cancel', style: TextStyle(color: Colors.redAccent),)),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: _submitExpenseData, child:const Text('Confirm', style: TextStyle(color: Color.fromARGB(255, 43, 73, 44)),))
            ],
          )
        ],
      ),
      );
    });
  }
}