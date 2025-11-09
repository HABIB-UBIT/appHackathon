import 'package:flutter/material.dart';
import 'package:project/auth/login.dart';
import 'package:project/auth/verificationCode.dart';
import 'package:project/widget/button.dart';

class RegisterAcc extends StatefulWidget {
  const RegisterAcc({super.key});

  @override
  State<RegisterAcc> createState() => _RegisterAccState();
}

class _RegisterAccState extends State<RegisterAcc> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('Get Into Cart'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Text(
              'Register Account Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            const Text(
              'Enter your Email so we can send you a verification code',
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Email',
                ),
              ),
            ),
            SizedBox(height: 20),
            RoundButton(
              title: 'Continue',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Verificationcode()),
                );
              },
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Already have an account? '),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => LoginAcc()),
                    );
                  },
                  child: const Text('Login'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
