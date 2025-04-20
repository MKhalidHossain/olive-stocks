import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/analyst_profile/data/analyst_data.dart';


class BestRatingSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = AnalystData.bestRating;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Best Rating",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text("Stock: ${data[0]}"),
            Text("Rating Type: ${data[1]}"),
            Text("Dates: ${data[2]}"),
            Text("Gain: ${data[3]}",
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
