import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  final List<String> history;

  HistoryPage(this.history);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("History"),
        backgroundColor: Color(0xFF6C63FF),
      ),
      body: ListView(
        children:
        history.map((item) => ListTile(title: Text(item))).toList(),
      ),
    );
  }
}