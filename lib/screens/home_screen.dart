import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});
  
  @override
  Widget build(BuildContext context){
      final provider = context.watch<ProductProvider>();
    return  Scaffold(
     appBar: AppBar(
  title: const Text('E-Commerce'),
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
),
     body: Column(
  children: [
 Padding(
  padding: EdgeInsets.all(12),
  child: TextField(
    decoration: InputDecoration(
      hintText: 'Search products...',
     
      prefixIcon: Icon(Icons.search),
      border: OutlineInputBorder(borderSide: BorderSide(color: Colors.blue)),
      focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.blue, width: 2),
    ),
     
  ),
    onChanged: (value) =>
        context.read<ProductProvider>().setSearch(value),
  ),
),
if (provider.isLoading)
  const Center(child: CircularProgressIndicator())
else if (provider.error != null)
  Center(child: Text(provider.error!))
else
  Expanded(
    child: Center(
      child: Text('We Have  ${provider.products.length} Products'),
    ),
  ),
  ],
),

    );
  }


}