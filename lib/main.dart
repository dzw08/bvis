import 'package:bvis/screens/home.dart';
import 'package:flutter/material.dart';

void main() => runApp(const BVis());

class BVis extends StatelessWidget {
  const BVis({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Binary Visualiser",
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
