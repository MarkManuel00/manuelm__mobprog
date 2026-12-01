import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Mark Anthony L. Manuel',
      date: 'October 11',
      text: 'TUBEROOOOOOO!!!!!!!!',
      likes: 100,
      imageAsset: null,
      avatarAsset: 'assets/images/avatar.jpg',
    ),
    Post(
      authorName: "Charley Terciano",
      date: 'December 2',
      text: 'Felt cute, might MoveIt! later.',
      likes: 200,
      imageAsset: 'assets/images/post_image.jpeg',
      avatarAsset: 'assets/images/avatar_classmate.jpg',
    ),
    Post(
      authorName: 'Ako si Dogie',
      date: 'December 3',
      text: 'Bagong sakal!',
      likes: 45,
      imageAsset: 'assets/images/dogie_post.jpg',
      avatarAsset: 'assets/images/dogie.jpg',
    ),
    Post(
      authorName: 'Ch4knu',
      date: 'july 19',
      text: 'Happy Father Days',
      likes: 12,
      imageAsset: 'assets/images/chak_post.jpg',
      avatarAsset: 'assets/images/chak.jpg',
    ),
    Post(
      authorName: 'Renejay',
      date: 'December 19',
      text: 'Ako lang toh',
      likes: 78,
      imageAsset: 'assets/images/rene_post.jpg',
      avatarAsset: 'assets/images/rene.jpg',
    ),
    Post(
      authorName: 'H2WO',
      date: 'October 2',
      text: 'Tulog ang tomboy',
      likes: 33,
      imageAsset: 'assets/images/h2_post.jpg',
      avatarAsset: 'assets/images/h2.jpg',
    ),
    Post(
      authorName: 'Yawi',
      date: 'January 17',
      text: 'Me and my jowa',
      likes: 60,
      imageAsset: 'assets/images/yawi_post.jpg',
      avatarAsset: 'assets/images/yawi.jpeg',
    ),
    Post(
      authorName: 'OHEB',
      date: 'April 13',
      text: 'HULI!!!',
      likes: 21,
      imageAsset: 'assets/images/oheb_post.jpg',
      avatarAsset: 'assets/images/oheb.jpg',
    ),
    Post(
      authorName: 'Mommy Oni',
      date: 'December 6',
      text: 'DADDY ROB',
      likes: 150,
      imageAsset: null,
      avatarAsset: 'assets/images/oni.jpg',
    ),
    Post(
      authorName: 'OHMYVEE',
      date: 'April 19',
      text: 'Finally met my Jowa',
      likes: 90,
      imageAsset: 'assets/images/vee_post.jpg',
      avatarAsset: 'assets/images/vee.png',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
