import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/provider/provider.dart';
import 'package:provider_app/view/Home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      
      create: (context) => PhotosProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen()),
    );
  }
}
