import 'package:flutter/material.dart';

class NotificationTile extends StatelessWidget {
  final Map<String, String> data;

  const NotificationTile({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5),
        ListTile(
          leading: CircleAvatar(
            //
            //
            // need to image set using api
            //backgroundImage: NetworkImage(data['avatar'] ?? ''),
            backgroundImage: AssetImage(
              'assets/images/avatar_notification/avatar.png',
            ),
          ),
          title: RichText(
            text: TextSpan(
              text: data['name'],
              style: const TextStyle(color: Colors.black, fontSize: 14),
              children: [
                TextSpan(
                  text: ' ${data['message']}\n',
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          subtitle: Text(
            data['time'] ?? '',
            style: const TextStyle(fontSize: 12, color: Colors.black),
          ),
          trailing: const Icon(Icons.more_horiz),
        ),
        Divider(
          color: Colors.black, // Customize the color of the line
          height: 10, // Customize the total height of the divider (including padding)
          thickness: 0.5, // Customize the actual thickness of the line
          indent: 10, // Customize the space on the left side of the line
          endIndent: 10, // Customize the space on the right side of the line
        ),
      ],
    );
  }
}
