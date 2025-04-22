import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  final String appBarTitle;
  final bool isDefaultIcon;
  final List<IconData>? customIcons;

  const CustomAppBar({
    Key? key,
    required this.appBarTitle,
    this.isDefaultIcon = true,
    this.customIcons,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final icons = isDefaultIcon
        ? const [
            Icon(Icons.search),
            SizedBox(width: 15),
            Icon(Icons.file_copy_outlined),
            SizedBox(width: 15),
            Icon(Icons.notifications_none),
          ]
        : [
            Icon(customIcons?[0]),
            const SizedBox(width: 15),
            Icon(customIcons?[1]),
            const SizedBox(width: 15),
            Icon(customIcons?[2]),
          ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
      child: Column(
        children: [
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                appBarTitle,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Row(children: icons),
            ],
          ),
        ],
      ),
    );
  }
}
