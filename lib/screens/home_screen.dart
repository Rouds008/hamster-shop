import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context){
    return  Scaffold(
     appBar: AppBar(
  title: const Text('E-Commerce'),
  backgroundColor: Colors.orange,
  foregroundColor: Colors.white,
),
      body: const Center(child: Text('Home Screen')),

    );
  }


}