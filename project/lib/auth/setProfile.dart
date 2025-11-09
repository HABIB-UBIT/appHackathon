import 'package:flutter/material.dart';
import 'package:project/Screens/home.dart';
import 'package:project/widget/button.dart';

class Setprofile extends StatefulWidget {
  const Setprofile({super.key});

  @override
  State<Setprofile> createState() => _SetprofileState();
}

class _SetprofileState extends State<Setprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Lets Set Up Your Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Text('Profile Setup', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            const Text('Enter your name and set password for your account'),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Name',
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              ),
            ),
            SizedBox(height: 20),
            RoundButton(title: 'Continue', onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()),);
              // Handle continue action
            }),
            ],
        ),
      ),
    );
  }
}