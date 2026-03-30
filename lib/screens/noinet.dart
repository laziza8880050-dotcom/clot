import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Noinet extends StatefulWidget {
  const Noinet({super.key});

  @override
  State<Noinet> createState() => _NoinetState();
}

class _NoinetState extends State<Noinet> {
  @override
  
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        // * back button
        floatingActionButton: IconButton(
          onPressed: () {},
          icon: Icon(Icons.refresh),
        ),
        body: Center(child: Text('Internet yoq !')),
      ),
    );
  }
    
  }
