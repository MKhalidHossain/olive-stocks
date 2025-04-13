import 'package:flutter/material.dart';

class NotificationTile extends StatelessWidget {
  final Map<String, String> data;

  const NotificationTile({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        //backgroundImage: NetworkImage(data['avatar'] ?? ''),
        backgroundImage: AssetImage('assets/images/avatar_notification/avatar.png'),
      ),
      title: RichText(
        text: TextSpan(
          text: data['name'],
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.black),
          children: [
            TextSpan(
              text: ' ${data['message']}',
              style: const TextStyle(
                  fontWeight: FontWeight.normal, color: Colors.black),
            ),
          ],
        ),
      ),
      subtitle: Text(data['time'] ?? ''),
      trailing: const Icon(Icons.more_vert),
    );
  }
}