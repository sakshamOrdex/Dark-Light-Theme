import 'package:flutter/material.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "New App",
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _Myhome();
}

class _Myhome extends State<Home> {
  bool isOn = false;

  void onPress() {
    setState(() {
      isOn = true;
    });
  }

  void offPress() {
    setState(() {
      isOn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Icon(
              isOn ? Icons.lightbulb : Icons.lightbulb_outline,
              size: 100,
              color: isOn ? Colors.yellow : Colors.grey,
            ),
            SizedBox(height: 30),
            ElevatedButton(child: Text("On"), onPressed: onPress),
            SizedBox(height: 30),
            ElevatedButton(child: Text("Off"), onPressed: offPress),
          ],
        ),
      ),
    );
  }
}
