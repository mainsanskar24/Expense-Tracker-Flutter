import 'package:flutter/material.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  bool isExpense = true;
  String selectedCategory = 'Food';
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Row(
            children: [
              ChoiceChip(label: const Text("Expense"),
                selected: isExpense,
                onSelected: (bool value){
                setState(() {
                  isExpense = true;
                  String selectedCategory = 'Food';
                                });
                },
              ),
              const SizedBox(width: 12),
              ChoiceChip(label: const Text("Income"),
                  selected: !isExpense,
              onSelected: (bool value){
                setState(() {
                                  isExpense = false;
                                });
              }),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text ("Date"),
              subtitle: Text(
                '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
              ),
              onTap: () async{
                final DateTime? picked = await showDatePicker(context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100)
                );
                if (picked != null){
                  setState(() {
                    selectedDate = picked;
                  });
                }
              },
            ),
          ),
          const SizedBox(height: 24),
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Amount',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Category',
                  border: OutlineInputBorder(),
            ),
            items: const[
              DropdownMenuItem(value: 'Food', child: Text("Food")),
              DropdownMenuItem(value: 'Travel', child: Text('Travel')),
              DropdownMenuItem(value: 'Shopping', child: Text('Shopping')),
              DropdownMenuItem(value: 'Other', child: Text('Other')),
            ],
            onChanged: (String? newValue){
              setState((){
                selectedCategory = newValue!;
              });
            },
          ),
          const SizedBox(height:16),
          const TextField(
            maxLines: 3,
            decoration: InputDecoration(
              labelText: "Description (Optional)",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}