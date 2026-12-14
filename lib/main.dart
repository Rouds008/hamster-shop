import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/product_provider.dart';
import 'screens/home_screen.dart';
import 'providers/cart_provider.dart';
import 'providers/auth_provider.dart';
import 'screens/login_screen.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ProductProvider()..loadData(),
        ),
        ChangeNotifierProvider(
          create: (context) => CartProvider(),
        ),
        ChangeNotifierProvider(
    create: (context) => AuthProvider()..loadSession(),
),
      ],
      child: MaterialApp(
        title: 'E-Commerce',
        theme: ThemeData(
          colorSchemeSeed: Colors.blue,
          useMaterial3: true,
        ),
        home: Consumer<AuthProvider>(
  builder: (context, auth, child) {
    return auth.isLoggedIn ? const HomeScreen() : const LoginScreen();
  },
),
      ),
    ),
  );
}


