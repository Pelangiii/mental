import 'package:flutter/material.dart';

class Question7Stress extends StatefulWidget {
  @override
  _Question7StressState createState() => _Question7StressState();
}

class _Question7StressState extends State<Question7Stress> {
  double stress = 3;

  String label() {
    switch (stress.toInt()) {
      case 1:
        return "Very Calm";
      case 2:
        return "Slightly Stressed";
      case 3:
        return "Moderately Stressed";
      case 4:
        return "Very Stressed";
      case 5:
        return "Extremely Stressed Out";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Assessment"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.brown,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "How would you rate your stress level?",
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown),
            ),
            SizedBox(height: 20),

            Text(
              stress.toInt().toString(),
              style: TextStyle(fontSize: 90, color: Colors.brown),
            ),

            Slider(
              value: stress,
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (v) => setState(() => stress = v),
            ),

            Text(
              label(),
              style: TextStyle(fontSize: 18),
            ),

            Spacer(),

            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Finish"),
            )
          ],
        ),
      ),
    );
  }
}
