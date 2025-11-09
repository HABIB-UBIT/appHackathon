import 'package:flutter/material.dart';
import 'package:project/auth/setProfile.dart';
import 'package:project/widget/button.dart';

class Verificationcode extends StatefulWidget {
  const Verificationcode({super.key});

  @override
  State<Verificationcode> createState() => _VerificationcodeState();
}

class _VerificationcodeState extends State<Verificationcode> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Verify Your Account'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Text('Verification Code', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            const Text('Enter the code so we can verify your account'),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Code',
                ),
              ),
            ),
            SizedBox(height: 20),
            RoundButton(title: 'Continue',
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> Setprofile()));
              // Handle continue action
            }),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(onPressed: (){
                  // Navigate to login screen
                },
                child: const Text('Re-send Code'),)
              ],
            )
          ],
        ),
      ),
    );
  }
}