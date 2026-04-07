import 'package:flutter/material.dart';
import 'history_page.dart';
import 'about_page.dart';

class DashboardPage extends StatefulWidget {
  final String username;

  DashboardPage({required this.username});

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int credits = 20;
  String message = "";
  List<String> history = [];

  void callApi() {
    setState(() {
      if (credits <= 0) {
        message = "❌ 402 Payment Required";
      } else {
        credits -= 5;
        message = "✅ 200 OK";
        history.add("Used 5 credits");
      }
    });
  }

  void recharge() {
    setState(() {
      credits += 20;
      message = "💰 Recharged";
      history.add("Added 20 credits");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Color(0xFF6C63FF),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text("History"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => HistoryPage(history)),
                );
              },
            ),
            ListTile(
              title: Text("About"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutPage()),
                );
              },
            ),
          ],
        ),
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6C63FF), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10)
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shield, size: 40, color: Color(0xFF6C63FF)),

                SizedBox(height: 10),

                Text(
                  "Welcome, ${widget.username}",
                  style: TextStyle(color: Colors.grey),
                ),

                Text(
                  "PayGuard Lite",
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6C63FF)),
                ),

                SizedBox(height: 10),

                Text("Credits: $credits", style: TextStyle(fontSize: 22)),

                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: callApi,
                  child: Text("Call API"),
                ),

                ElevatedButton(
                  onPressed: recharge,
                  child: Text("Recharge"),
                ),

                SizedBox(height: 20),

                Text(
                  message,
                  style: TextStyle(
                    fontSize: 16,
                    color: message.contains("402")
                        ? Colors.red
                        : Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}