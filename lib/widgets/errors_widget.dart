import 'package:flutter/material.dart';

class ErrorsWidget extends StatelessWidget {
  const ErrorsWidget({super.key,
  required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.dangerous,
          color: Colors.red,
          size: 100.0,
          ),
          SizedBox(height: 14.0,),
          Text(message,
          style: TextStyle(
            fontSize: 35.0,
            letterSpacing: 4.0,
            color: Colors.deepOrangeAccent,
            fontWeight: FontWeight.w800
          ),
          ),
      ],),
    );
  }
}