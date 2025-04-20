import 'package:flutter/material.dart';

class ProfileAvatarWithBadge extends StatelessWidget {
  final String imagePath;
  final int badgeNumber;

  const ProfileAvatarWithBadge({
    Key? key,
    required this.imagePath,
    required this.badgeNumber,
  }) : super(key: key);

  static const double radius = 35.0;
  static const Color green = Colors.green;
  static const Color white = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: radius * 2,
          height: radius * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: green, width: 2),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -4,
          right: 0,
          child: Icon(
            Icons.star,
            color: green,
            size: 30,
          ),
        ),
        Positioned(
          bottom: 4,
          right: 11,
          child: Text(
            badgeNumber.toString(),
            style: TextStyle(
              color: white,
              fontWeight: FontWeight.w500,
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }
}
