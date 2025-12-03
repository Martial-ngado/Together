import 'package:flutter/material.dart';

class mytextfield extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;

  const mytextfield({
    super.key,
    required this.controller,
    required this.hintText,
    required this.obscureText,


  });

  @override
  Widget build(BuildContext context) {
    return TextField(

      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(

        //border when selected

        enabledBorder:  OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(12),


        ),
        //border when not selected
        focusedBorder : OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(12),

    ),
    hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey),
        fillColor: Colors.blueGrey.shade50,
        filled: true,

        )
    );
  }
}
