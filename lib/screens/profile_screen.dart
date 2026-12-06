import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text ('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'Sanskar',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 24),
          const Card(
            child: ListTile(
              leading: Icon(Icons.email),
              title:Text('Email'),
              subtitle: Text ('sanskar@gmail.com'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.info),
              title: Text('App Version'),
              subtitle: Text('1.0.0'),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: (){
              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text("Are you sure you want to logout?"),
                  actions:[
                      TextButton(
                        onPressed: (){
                          Navigator.pop(dialogContext);
                        },
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                          onPressed: (){
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => const LoginScreen()),
                                (route) => false,//true, nothing was removed, so the stack was:[Main, Profile, Dialog, Login]
                            );
                      },
                        /*The dialog is a layer on the stack too, so pressing back from Login peeled off one layer and showed the
                        "Are you sure?" dialog again. With false, every layer was removed and only [Login] was left, which is why the app exited*/
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
              );
            },
            child: const Text("Logout"),
          )
        ],
      )
    );
  }
}