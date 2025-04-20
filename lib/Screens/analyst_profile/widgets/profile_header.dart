import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/analyst_profile/data/analyst_data.dart';
import 'package:rafimssarwa/common_widgets/cutom_profile_image.dart';

class HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = AnalystData.headerInfo;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),  
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileAvatarWithBadge(
                imagePath: "assets/images/man.jpeg",
                badgeNumber: 11,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data[0],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(data[1], style: const TextStyle(fontSize: 14)),
                    Text(
                      data[2],
                      style: const TextStyle(fontSize: 14, color: Colors.green),
                    ),
                    Text(data[3], style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 4),
                  ],
                ),
              ),
            ],
          ),
          Text(data[4], style: const TextStyle(fontSize: 13)),
          const SizedBox(height: 4),
          Text(
            "Find the Analysts’ top stocks",
            style: TextStyle(color: Colors.blue),
          ),
        ],
      ),
    );
  }
}
