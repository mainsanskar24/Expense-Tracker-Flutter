import 'package:flutter/material.dart';
import 'register_screen.dart';
import 'main_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Welcome Back',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const TextField(
              decoration: InputDecoration(
                labelText:'Email',
                border: OutlineInputBorder(),
              ),
            ),
            /*TextField is the typing box. Its decoration: slot takes an InputDecoration(...) object,
            the same slot-then-object pattern as style: and TextStyle.
            labelText is the floating label, and OutlineInputBorder() draws a box around it*/
            const SizedBox(height: 16),
            const TextField(
              obscureText: true,//shows dots instead of text
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height :24),
            ElevatedButton(onPressed: () {
              Navigator.pushReplacement(
                context,
              MaterialPageRoute(builder: (context) => const MainScreen()));
            },
                child: const Text ('Login'),
            ),
            /*ElevatedButton is a raised button, and TextButton is a flat text-only one.
            Both need two things: child: (what's written on it) and onPressed: (what happens when tapped).*/
            /*onPressed: () {} is a function with nothing inside.
            It means "do nothing when tapped". It has to be there, because a button with no onPressed shows as greyed out and disabled.
            Today the buttons look right but do nothing. In the next step we'll make them navigate.*/
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute (builder: (context) => const RegisterScreen()),//MaterialPageRoute is the standard slide-in animation for the new screen.
                );
              },//builder: (context) => const RegisterScreen() is a small function that says what screen to build. The => is a short way to write a function that returns one value. It's the same as (context) { return const RegisterScreen(); }.
              /*Flutter keeps screens in a stack, like a pile of papers.
              Navigator.push puts a new screen on top of the pile,
              and Navigator.pop removes the top one, which reveals the screen underneath
              context is a value Flutter hands to build (you've seen BuildContext context in every screen). It tells Navigator where in the app you are. You just pass it along.*/
              child: const Text("Don't have an account? Register"),
            ),
          ],
        ),
      ),
    );
  }
}