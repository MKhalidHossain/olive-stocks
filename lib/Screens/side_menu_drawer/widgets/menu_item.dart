// // widgets/menu_item.dart
// import 'package:flutter/material.dart';
// import 'package:rafimssarwa/Screens/side_menu_drawer/widgets/menu_item_data.dart';


// class MenuItem extends StatelessWidget {
//   final MenuItemData data;

//   const MenuItem({super.key, required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: ElevatedButton(
//         onPressed: () {
//           Navigator.pushNamed(context, data.route);
//         },
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//           backgroundColor: Colors.white,
//           foregroundColor: Colors.black87,
//           elevation: 0,
//           alignment: Alignment.centerLeft,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//             side: const BorderSide(color: Color(0xFFE0E0E0)),
//           ),
//         ),
//         child: Row(
//           children: [
//             Image.asset(
//               data.iconPath,
//               height: 20,
//               width: 20,
//               fit: BoxFit.contain,
//             ),
//             const SizedBox(width: 12),
//             Text(
//               data.title,
//               style: const TextStyle(fontSize: 14),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/side_menu_drawer/widgets/menu_item_data.dart';

class MenuItem extends StatelessWidget {
  final MenuItemData data;

  const MenuItem({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, data.route);
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
          alignment: Alignment.centerLeft,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
        ),
        child: Row(
          children: [
            Icon(data.icon, size: 18, color: Colors.black87),
            const SizedBox(width: 12),
            Text(
              data.title,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}