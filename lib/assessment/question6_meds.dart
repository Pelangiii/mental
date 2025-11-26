import 'package:flutter/material.dart';

class Question6Medication extends StatefulWidget {
  @override
  _Question6MedicationState createState() => _Question6MedicationState();
}

class _Question6MedicationState extends State<Question6Medication> {
  String? selected;

  Widget medOption({
    required String value,
    required IconData icon,
    required String label,
  }) {
    bool isSelected = selected == value;

    return GestureDetector(
      onTap: () => setState(() => selected = value),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.shade200 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(18),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.black12, blurRadius: 6)]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: Colors.brown),
            SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.brown,
                fontWeight: FontWeight.w600,
              ),
            ),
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
              "Are you taking any\nmedications?",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),

            SizedBox(height: 24),

            // GRID 2x2
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.2,
                children: [
                  medOption(
                    value: "prescribed",
                    icon: Icons.medical_services_outlined,
                    label: "Prescribed Medication",
                  ),
                  medOption(
                    value: "supplements",
                    icon: Icons.healing_outlined,
                    label: "Over the Counter\nSupplements",
                  ),
                  medOption(
                    value: "none",
                    icon: Icons.close,
                    label: "I'm not taking any",
                  ),
                  medOption(
                    value: "skip",
                    icon: Icons.help_outline,
                    label: "Prefer not to say",
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: selected == null
                  ? null
                  : () => Navigator.pushNamed(context, "/q7"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                disabledBackgroundColor: Colors.brown.withOpacity(0.3),
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Continue →"),
            ),
          ],
        ),
      ),
    );
  }
}
