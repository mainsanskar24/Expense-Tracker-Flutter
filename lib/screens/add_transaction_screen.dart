import 'package:flutter/material.dart';

class AddTransactionScreen extends StatelessWidget {
  const AddTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Transactions")),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder()
            ),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: "Title",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
              onPressed: () {
            Navigator.pop(context);
          },
              child: const Text("Save")
          ),
        ],
      ),
    );
  }
}