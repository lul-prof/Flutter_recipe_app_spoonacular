import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        CircularProgressIndicator.adaptive(
          backgroundColor: Colors.deepOrangeAccent,
          trackGap: 5.0,
        ),
        SizedBox(height: 20.0,),
        Text('Loading Recipes...',
        style: TextStyle(
          color: Colors.deepOrange,
          fontWeight: FontWeight.w800,
          fontSize: 25.0
        ),
        ),
      ],),
    );
  }
}