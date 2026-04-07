import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("About"),
        backgroundColor: Color(0xFF6C63FF),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "PayGuard Lite simulates payment-based API protection. "
              "Each request consumes credits. When credits reach zero, "
              "HTTP 402 Payment Required is triggered.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}