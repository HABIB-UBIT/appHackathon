import 'package:flutter/material.dart';


/// This is a round button component. and it can be reuse anywhere in the app.
class RoundButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool loading;
  const RoundButton({Key? key, 
    required this.title, 
    required this.onTap,
    this.loading=false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Inkwell is used to make any non clickable widget clickable.
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: loading? CircularProgressIndicator(strokeWidth: 3, color: Colors.white,) :Text(title, style: TextStyle(color: Colors.white),),
        ),
      ),
    );
  }
}