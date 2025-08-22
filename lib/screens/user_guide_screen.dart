import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UserGuideScreen extends StatelessWidget {
  final VoidCallback onStart;

  UserGuideScreen({required this.onStart});

  Widget _ruleItem(String text, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(10),
              child: Icon(icon, size: 28, color: color),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.quicksand(fontSize: 16, fontWeight: FontWeight.w500),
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
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4facfe), Color(0xFF00f2fe), Color(0xFFf093fb)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  "🎓 How to Play",
                  style: GoogleFonts.quicksand(
                      fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "Master the Number Puzzle by matching pairs before time runs out!",
                  style: GoogleFonts.quicksand(fontSize: 18, color: Colors.white70),
                ),
                SizedBox(height: 20),

                // Rules list
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _ruleItem(
                          "Tap two cells with the same number or numbers that sum to 10.",
                          Icons.swap_horiz,
                          Colors.pinkAccent,
                        ),
                        _ruleItem(
                          "Matched cells will become faded but remain visible.",
                          Icons.check_circle_outline,
                          Colors.green,
                        ),
                        _ruleItem(
                          "You can add a new row of numbers to the grid if stuck (limited use).",
                          Icons.add,
                          Colors.deepPurple,
                        ),
                        _ruleItem(
                          "Complete each level within 2 minutes to win.",
                          Icons.timer,
                          Colors.orange,
                        ),
                        _ruleItem(
                          "Use hints wisely to reveal a matching pair.",
                          Icons.lightbulb,
                          Colors.yellow.shade700,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Start button
                Center(
                  child: ElevatedButton(
                    onPressed: onStart,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                      backgroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 6,
                    ),
                    child: Text(
                      "Start Playing",
                      style: GoogleFonts.quicksand(
                          fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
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
