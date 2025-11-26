import 'package:flutter/material.dart';

class Question5Physical extends StatefulWidget {
  @override
  _Question5PhysicalState createState() => _Question5PhysicalState();
}

class _Question5PhysicalState extends State<Question5Physical> {
  String? selectedOption;

  Widget optionTile({
    required String label,
    required String description,
    required String value,
  }) {
    final bool isSelected = selectedOption == value;

    return GestureDetector(
      onTap: () {
        setState(() => selectedOption = value);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        margin: EdgeInsets.only(bottom: 14),
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.shade200 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(18),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.black12, blurRadius: 6)]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: Colors.brown,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 6),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            )
          ],
        ),
      ),
    );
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
        padding: EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Are you experiencing any\nphysical distress?",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            SizedBox(height: 24),

            // OPTION 1
            optionTile(
              label: "Yes, one or multiple",
              description:
                  "I'm experiencing physical pain in different places over my body.",
              value: "yes",
            ),

            // OPTION 2
            optionTile(
              label: "No Physical Pain At All",
              description: "I'm not experiencing any physical pain in my body at all :)",
              value: "no",
            ),

            Spacer(),

            ElevatedButton(
              onPressed: selectedOption == null
                  ? null
                  : () => Navigator.pushNamed(context, "/q6"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                disabledBackgroundColor: Colors.brown.withOpacity(0.3),
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Continue →"),
            )
          ],
        ),
      ),
    );
  }
}
