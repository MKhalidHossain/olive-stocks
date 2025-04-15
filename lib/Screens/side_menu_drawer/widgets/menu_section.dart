// import 'package:flutter/material.dart';
// import 'package:rafimssarwa/Screens/side_menu_drawer/widgets/menu_item_data.dart';
// import 'menu_item.dart';


// class MenuSection extends StatelessWidget {
//   final String title;
//   final List<MenuItemData> items;

//   const MenuSection({
//     super.key,
//     required this.title,
//     required this.items,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 14,
//             color: Colors.black87,
//           ),
//         ),
//         const SizedBox(height: 8),
//         ...items.map((item) => MenuItem(data: item)).toList(),
//       ],
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/side_menu_drawer/widgets/menu_item_data.dart';
import 'menu_item.dart';

class MenuSection extends StatelessWidget {
  final String title;
  final List<MenuItemData> items;

  const MenuSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => MenuItem(data: item)).toList(),
      ],
    );
  }
}