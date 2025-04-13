import 'package:flutter/material.dart';

class BottomSubscribeSection extends StatelessWidget {
  const BottomSubscribeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Save BDT 15,200.00", style: TextStyle(color: Colors.grey,fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text(
          "BDT 22,800.00 Per Year",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          "40% OFF!",
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            // Handle subscribe logic
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          ),
          child: Text("Subscribe Now"),
        ),
        SizedBox(height: 8),
        Text(
          "Billed Annually",
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
      ],
    );
  }
}
