import 'package:flutter/material.dart';
import 'package:macaspac_mobprog/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  Color? get appBackground => null;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'description': 'I can do this all day! #AvengersAssemble',
        'post': 'Steve Rogers posted a new photo',
        'name': 'Steve Rogers',
        'imagePath': 'assets/images/steve.jpg',
        'postImagePath': 'assets/images/captain.jpg',
        'date': 'October 11, 2026',
        'numOfLikes': 100,
      },
      {
        'description': 'I am Iron Man.',
        'post': 'Tony Stark posted a new photo',
        'name': 'Tony Stark',
        'imagePath': 'assets/images/tony.jpg',
        'postImagePath': 'assets/images/tony_post1.jpg',
        'date': 'October 12, 2026',
        'numOfLikes': 200,
      },
      {
        'description': 'Avengers, assemble!',
        'post': 'Steve Rogers posted a new photo',
        'name': 'Steve Rogers',
        'imagePath': 'assets/images/steve.jpg',
        'postImagePath': 'assets/images/cap_post2.jpg',
        'date': 'October 11, 2026',
        'numOfLikes': 100,
      },
      {
        'description': 'A little upgrade never hurts.',
        'post': 'Victor Von Doom posted a new photo',
        'name': 'Victor Von Doom',
        'imagePath': 'assets/images/victor.jpg',
        'postImagePath': 'assets/images/victor_post1.jpg',
        'date': 'October 11, 2026',
        'numOfLikes': 100,
      },
      {
        'description': 'Can\'t wait to see what the future holds!',
        'post': 'Steve Rogers posted a new photo',
        'name': 'Steve Rogers',
        'imagePath': 'assets/images/steve.jpg',
        'postImagePath': 'assets/images/captain.jpg',
        'date': 'October 11, 2026',
        'numOfLikes': 100,
      },
      {
        'description': 'Welcome to doomsday!',
        'post': 'Victor Von Doom posted a new photo',
        'name': 'Victor Von Doom',
        'imagePath': 'assets/images/victor.jpg',
        'postImagePath': 'assets/images/doomsday.jpg',
        'date': 'October 11, 2026',
        'numOfLikes': 100,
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
            postImagePath: notification['postImagePath'],
            date: notification['date'],
            numOfLikes: notification['numOfLikes'],
          );
        },
      ),
    );
  }
}
