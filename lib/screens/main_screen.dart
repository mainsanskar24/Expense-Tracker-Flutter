import 'package:expense_tracker/screens/statistics_screen.dart';
import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'transactions_screen.dart';
import 'budget_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();

}

class _MainScreenState extends State<MainScreen>{
  int selectedIndex = 0;//is the state,It's a number that records which tab is active, and 0 is the first tab (Home). Lists count from 0
  final List<Widget> screens = [
    const DashboardScreen(),
    const TransactionsScreen(),
    const BudgetScreen(),
    const StatisticsScreen(),
  ];//final List<Widget> screens = [...] is a list of the four screens, in the same order as the buttons

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Transactions'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet), label: 'Budgets'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Statistics'),
        ],
      ),
    );
  }
}
