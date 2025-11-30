import 'package:flutter/material.dart';
import 'Diary_screen.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(context,MaterialPageRoute(builder: (context)=> DiaryScreen()),);
        },
        label: Text("Add Today’s Diary Entry"),
        icon: Icon(Icons.edit),
        backgroundColor: Colors.deepPurple,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 1. WELCOME TITLE
              Text(
                "Welcome Back!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 25),

              /// 2. AI SUMMARY BOX
              Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Color(0xFFF1ECFF),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "AI Summary",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Your diary suggests you're a bit stressed today, "
                      "but you're staying focused and motivated.",
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              /// 3. SMART TOOLS SECTION TITLE
              Text(
                "Smart Tools",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              /// SMART TOOLS ROW
              Row(
                children: [
                  Expanded(child: toolCard("Semantic Analysis", Colors.blue)),
                  SizedBox(width: 12),
                  Expanded(child: toolCard("Mood Tracker", Colors.purple)),
                ],
              ),

              SizedBox(height: 12),

              Row(
                children: [
                  Expanded(child: toolCard("Financial Tracker", Colors.green)),
                  SizedBox(width: 12),
                  Expanded(child: toolCard("Reminders", Colors.orange)),
                ],
              ),

              SizedBox(height: 35),

              /// 4. WEEKLY MOOD GRAPH TITLE
              Text(
                "Weekly Mood Overview",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              ///  GRAPH PLACEHOLDER
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Color(0xFFF5F6FA),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "Mood Graph Placeholder",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

              SizedBox(height: 100), // To avoid FAB overlap
            ],
          ),
        ),
      ),
    );
  }

  /// SMART TOOL CARD WIDGET
  Widget toolCard(String title, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.widgets, color: color, size: 28),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}
