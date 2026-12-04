import 'package:flutter/material.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Budgets")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text(
                    "Food",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(value: 0.4),
                  /*LinearProgressIndicator: this tells kitna fill hua here it is hardcoded 0.4
                  * 1200/3000 ki value fill kiya hai*/
                  const SizedBox(height: 8),
                  const Text("Spent ₹1,200 of ₹3,000"),
                  const Text ('Remaining ₹1,800'),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text(
                    "Travelling",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(value: 0.8),
                  const SizedBox(height: 8),
                  const Text("Spent ₹1,200 of ₹1500"),
                  const Text ('Remaining ₹300'),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text(
                    "Shopping",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(value: 1.0, color: Colors.red),
                  const SizedBox(height: 8),
                  const Text("Spent ₹2250 of ₹2000"),
                  const Text ('Remaining -₹250'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}