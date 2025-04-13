import 'package:flutter/material.dart';
import 'notification_tile.dart';

class NotificationList extends StatelessWidget {
  const NotificationList({Key? key}) : super(key: key);

  final List<Map<String, String>> notifications = const [
    {
      'name': 'Lorem ipsum',
      'message':
          'dolor sit amet, consectetur adipiscing elit. Nulla lorem ex, maximus nec malesuada vitae, vestibulum sed ipsum.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar.png',
    },
    {
      'name': 'John Doe',
      'message':
          'sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar1.png',
    },
    {
      'name': 'Lorem ipsum',
      'message':
          'dolor sit amet, consectetur adipiscing elit. Nulla lorem ex, maximus nec malesuada vitae, vestibulum sed ipsum.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar2.png',
    },
    {
      'name': 'John Doe',
      'message':
          'sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar3.png',
    },
    {
      'name': 'Lorem ipsum',
      'message':
          'dolor sit amet, consectetur adipiscing elit. Nulla lorem ex, maximus nec malesuada vitae, vestibulum sed ipsum.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar4.png',
    },
    {
      'name': 'John Doe',
      'message':
          'sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar5.png',
    },
    {
      'name': 'Lorem ipsum',
      'message':
          'dolor sit amet, consectetur adipiscing elit. Nulla lorem ex, maximus nec malesuada vitae, vestibulum sed ipsum.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar6.png',
    },
    {
      'name': 'John Doe',
      'message':
          'sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar7.png',
    },
    {
      'name': 'Lorem ipsum',
      'message':
          'dolor sit amet, consectetur adipiscing elit. Nulla lorem ex, maximus nec malesuada vitae, vestibulum sed ipsum.',
      'time': '1hr ago',
      'avatar': 'assets/images/avatar_notification/avatar8.png',
    },
       // Add more mock notifications as needed...
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        return NotificationTile(data: notifications[index]);
      },
    );
  }
}