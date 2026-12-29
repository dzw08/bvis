import 'package:bvis/models/binary.dart';
import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const new({super.key, required this.number});

  final int number;

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  List<Widget> buildCircles(String bits) {
    List<Widget> circles = [SizedBox(width: 16)];
    for (var i = 0; i < bits.length; i++) {
      circles.addAll([
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: bits[i] == '1' ? Colors.blueAccent : Colors.grey,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 16),
      ]);
    }
    return circles;
  }

  @override
  Widget build(BuildContext context) {
    final circles = buildCircles(widget.number.toBinary());
    return Flexible(child: Row(children: circles));
  }
}
