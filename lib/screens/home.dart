import 'package:bvis/widgets/counter.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int number = 0;
  void increase() {
    setState(() {
      number++;
    });
  }

  void decrease() {
    setState(() {
      number--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("bvis", style: TextStyle(color: Colors.deepPurpleAccent)),
        ),
      ),
      body: ListView(
        children: [
          number < 0 ? Text("Negative:") : Text("Binary"),
          Counter(number: number),
          SizedBox(height: 16),
          TextFormField(
            decoration: InputDecoration(
              icon: Icon(Icons.numbers),
              label: Text("Number"),
              hintText: "$number",
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.icon(
                icon: Icon(Icons.add),
                onPressed: increase,
                label: Text("Add"),
                style: ButtonStyle(
                  backgroundColor: WidgetStateColor.fromMap({
                    WidgetState.any: Colors.green,
                  }),
                ),
              ),
              SizedBox(width: 16),
              FilledButton.icon(
                icon: Icon(Icons.remove),
                onPressed: decrease,
                label: Text("Subtract"),
                style: ButtonStyle(
                  backgroundColor: WidgetStateColor.fromMap({
                    WidgetState.any: Colors.red,
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
