import 'package:flutter/material.dart';

class Question1Goal extends StatefulWidget {
  @override
  _Question1GoalState createState() => _Question1GoalState();
}

class _Question1GoalState extends State<Question1Goal> {
  String? selected;

  List<Map<String, dynamic>> goals = [
    {"icon": Icons.favorite_border, "text": "I wanna reduce stress"},
    {"icon": Icons.psychology_alt, "text": "I wanna try AI Therapy"},
    {"icon": Icons.flag_outlined, "text": "I want to cope with trauma"},
    {"icon": Icons.person_outline, "text": "I want to be a better person"},
    {"icon": Icons.coffee, "text": "Just trying out the app, mate!"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1EB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF5F1EB),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.brown),
          onPressed: () => Navigator.pop(context),
        ),
        title: const SizedBox(),   // <-- Tidak ada tulisan
        centerTitle: true,
      ),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                const Text(
                  "What's your health goal\nfor today?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF4B2E23),
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: goals.length,
                    padding: const EdgeInsets.only(top: 10),
                    itemBuilder: (context, index) {
                      final item = goals[index];
                      final String text = item["text"];
                      final IconData icon = item["icon"];
                      final bool isSelected = selected == text;

                      return GestureDetector(
                        onTap: () => setState(() => selected = text),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          margin: const EdgeInsets.only(bottom: 14),
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 18),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFB7D8A7)
                                : const Color(0xFFEDEAE6),
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 10,
                                      offset: Offset(0, 4),
                                    )
                                  ]
                                : [],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(icon,
                                  color:
                                      isSelected ? Colors.white : Colors.grey),
                              SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  text,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF4B2E23),
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                              Icon(
                                isSelected
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_off,
                                color: isSelected ? Colors.white : Colors.brown,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: selected == null
                      ? null
                      : () {
                          Navigator.pushNamed(context, "/q2");
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4B2E23),
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: const Text(
                    "Continue  →",
                    style: TextStyle(
                        fontSize: 18,
                         fontWeight: FontWeight.bold,
                         color: Colors.white
                         ),
                  ),
                ),

                const SizedBox(height: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
