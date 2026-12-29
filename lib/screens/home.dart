import 'package:bvis/widgets/counter.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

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
  void initState() {
    super.initState();
    _controller.addListener(() {
      final String text = _controller.text.toLowerCase();
      _controller.value = _controller.value.copyWith(
        text: text,
        selection: TextSelection(
          baseOffset: text.length,
          extentOffset: text.length,
        ),
        composing: TextRange.empty,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
            controller: _controller,
            decoration: InputDecoration(
              icon: Icon(Icons.numbers),
              label: Text("Number"),
              hintText: "$number",
            ),
            onChanged: (value) {
              setState(() {
                number = int.tryParse(value) ?? 0;
              });
            },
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
