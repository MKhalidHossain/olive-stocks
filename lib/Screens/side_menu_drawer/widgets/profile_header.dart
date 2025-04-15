import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundImage: AssetImage('assets/images/avatar_notification/avatar9.png'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.shade500,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Basic',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
                'Hello, Alex Mitchell',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black87),
              ),
              const Text(
                'alexmitcheel@gmail.com',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              Row(
                children: [
                  IconButton(
                  icon: const Icon(Icons.logout, size: 24, color: Colors.black,),
                  onPressed: () {
                    // handle logout
                  },
                  ),
                  const Text(
                    'Sign out',
                    style: TextStyle(fontSize: 15, color: Colors.black, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
      ],
    );
  }
}