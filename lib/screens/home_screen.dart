import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context){
    return  Scaffold(
     appBar: AppBar(
  title: const Text('E-Commerce'),
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
),
     body: Column(
  children: [
    Text('Search here'),
  ],
),

    );
  }


}