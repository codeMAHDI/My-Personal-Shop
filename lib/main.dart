import 'package:crud_app/Screen/ProductGridViewScreen.dart';
import 'package:crud_app/Screen/ProductUpdateScreen.dart';
import 'package:flutter/material.dart';

import 'Screen/ProductCreateScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner:false,
        title: 'Flutter CRUD App',
        home: Productgridviewscreen());
  }
}
