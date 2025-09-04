import 'package:flutter/material.dart';
import 'package:learning/home/home.dart';
import 'stepper.dart'; // <-- Import the stepper widget

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left,
            size: 35.0,
          ),
          color: const Color.fromARGB(255, 147, 233, 116),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'KYC Registration Form',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(10),
        child: HomePage(),
      ),
    );
  }
}
