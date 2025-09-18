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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isOn ? Icons.lightbulb : Icons.lightbulb,
              size: 200,
              color: isOn ? Colors.yellow : Colors.grey,
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 50,
              width: 100,
              child: ElevatedButton(
                  child: Text(
                    "On",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  onPressed: onPress),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 50,
              width: 100,
              child: ElevatedButton(
                  child: Text("Off",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  onPressed: offPress),
            )
          ],
        ),
      ),
    );
  }
}
