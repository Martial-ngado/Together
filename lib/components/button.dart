import 'package:flutter/material.dart';

class button extends StatelessWidget {
  final void Function()? onTap;
  final String text;

  const button({super.key,
    this.onTap,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(right: 50,left: 50,top: 10,bottom: 20),
        decoration: BoxDecoration(
          color: Colors.blue.shade900,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(child: Text(text,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),)),

      ),
    );
    
    
  }
}
