import 'package:flutter/material.dart';

class PersonalPage extends StatelessWidget {
  const PersonalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Personal Detail")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            TextField(decoration: InputDecoration(labelText: "Email")),
            TextField(decoration: InputDecoration(labelText: "Fullname")),
            TextField(decoration: InputDecoration(labelText: "Address")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: null, child: Text("Save"))
          ],
        ),
      ),
    );
  }
}