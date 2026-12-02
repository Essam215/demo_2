import 'package:demo_2/Providers/AuthProvider.dart';
import 'package:demo_2/Providers/CartProvider.dart';
import 'package:demo_2/Providers/ProductProvider.dart';
import 'package:demo_2/Screens/HomeScreen.dart';
import 'package:demo_2/Screens/SignUpScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => RegistrationProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SignUpScreen(),
      ),
    );
  }
}
