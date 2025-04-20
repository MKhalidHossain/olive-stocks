import 'package:flutter/material.dart';
import 'package:rafimssarwa/common_widgets/cutom_profile_image.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ProfileAvatarWithBadge(
                imagePath: "assets/images/man.jpeg",
                badgeNumber: 11,
              ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Alex Mitchell',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black87),
                ),
                const Text(
                  'alexmitcheel@gmail.com',
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
              
          ],
        ),
        const SizedBox(height: 12),
        
      ],
    );
  }
}