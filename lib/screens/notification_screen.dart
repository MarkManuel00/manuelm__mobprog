import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    {
      'name': 'flowG',
      'post': 'a new photo',
      'description': 'flowG shared a photo from the concert.',
      'imageUrl': 'assets/images/flowg.jpg',
    },
    {
      'name': 'Loonie',
      'post': 'a status',
      'description': 'Loonie updated his status.',
      'imageUrl': 'assets/images/loonie.jpg',
    },
    {
      'name': 'karla Estrada',
      'post': 'a video',
      'description': 'karla uploaded a cooking video.',
      'imageUrl': 'assets/images/karla.jpg',
    },
    {
      'name': 'David Lim',
      'post': 'a comment',
      'description': 'David commented on your post.',
    },
    {
      'name': 'Ella Garcia',
      'post': 'a new photo',
      'description': 'Ella added photos to her album.',
    },
    {
      'name': 'Felix Tan',
      'post': 'a status',
      'description': 'Felix is feeling happy today.',
    },
    {
      'name': 'Grace Lee',
      'post': 'an event',
      'description': 'Grace invited you to her birthday.',
    },
    {
      'name': 'Henry Ong',
      'post': 'a link',
      'description': 'Henry shared a news article.',
    },
    {
      'name': 'Ivy Flores',
      'post': 'a new photo',
      'description': 'Ivy changed her profile picture.',
    },
    {
      'name': 'Jake Mendoza',
      'post': 'a status',
      'description': 'Jake started a new job.',
    },
    {
      'name': 'Kim Park',
      'post': 'a video',
      'description': 'Kim shared a dance video.',
    },
    {
      'name': 'Leo Diaz',
      'post': 'a comment',
      'description': 'Leo replied to your comment.',
    },
    {
      'name': 'Mia Torres',
      'post': 'a new photo',
      'description': 'Mia posted a sunset photo.',
    },
    {
      'name': 'Noel Bautista',
      'post': 'a status',
      'description': 'Noel finished his project.',
    },
    {
      'name': 'Olivia Ramos',
      'post': 'an event',
      'description': 'Olivia is going to a concert.',
    },
    {
      'name': 'Paul Aquino',
      'post': 'a link',
      'description': 'Paul shared a study tip.',
    },
    {
      'name': 'Queen Villar',
      'post': 'a new photo',
      'description': 'Queen posted a group photo.',
    },
    {
      'name': 'Rico Castro',
      'post': 'a status',
      'description': 'Rico is at the gym.',
    },
    {
      'name': 'Sofia Navarro',
      'post': 'a video',
      'description': 'Sofia uploaded a travel vlog.',
    },
    {
      'name': 'Tom Salazar',
      'post': 'a comment',
      'description': 'Tom liked your photo.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final n = notifications[index];
          return CustomInformation(
            name: n['name']!,
            post: 'Posted: ${n['post']}',
            description: n['description']!,
            imageUrl: n['imageUrl'],
          );
        },
      ),
    );
  }
}
