import 'package:flutter/material.dart';
import 'package:macaspac_mobprog/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  Color? get appBackground => null;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Steve Rogers',
        'imagePath': 'assets/images/steve.jpg',
      },
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Tony Stark',
        'imagePath': 'assets/images/tony.jpg',
      },
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Steve Rogers',
        'imagePath': 'assets/images/steve.jpg',
      },
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Tony Stark',
        'imagePath': 'assets/images/tony.jpg',
      },
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Unknown User',
        'imagePath': null,
      },
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Unknown User',
        'imagePath': null,
      },
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Unknown User',
        'imagePath': null,
      },
      {
        'description': 'Sample description to',
        'post': 'Sample Post',
        'name': 'Unknown User',
        'imagePath': null,
      },
    ];

    return Container(
      color: appBackground,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) {
          return const Divider();
        },
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return NotificationWidget(
            description: notification['description'],
            post: notification['post'],
            name: notification['name'],
            imagePath: notification['imagePath'],
          );
        },
      ),
    );
  }
}
