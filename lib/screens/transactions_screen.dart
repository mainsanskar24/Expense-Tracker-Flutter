import 'package:flutter/material.dart';
import 'add_transaction_screen.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 1'),
              subtitle: Text('Food'),
              trailing: Text('-\$12.50'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 2'),
              subtitle: Text('Food'),
              trailing: Text('-\$15.00'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 3'),
              subtitle: Text('Food'),
              trailing: Text('-\$10.25'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 4'),
              subtitle: Text('Food'),
              trailing: Text('-\$18.00'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 5'),
              subtitle: Text('Food'),
              trailing: Text('-\$9.50'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 6'),
              subtitle: Text('Food'),
              trailing: Text('-\$14.75'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 7'),
              subtitle: Text('Food'),
              trailing: Text('-\$11.00'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 8'),
              subtitle: Text('Food'),
              trailing: Text('-\$20.00'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 9'),
              subtitle: Text('Food'),
              trailing: Text('-\$13.40'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.fastfood),
              title: Text('Lunch 10'),
              subtitle: Text('Food'),
              trailing: Text('-\$16.80'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context,
        MaterialPageRoute(builder: (context) => const AddTransactionScreen()),
        );
      },
      child: const Icon(Icons.add)),
    );
  }
}
