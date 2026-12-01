class Post {
  final String name;
  final String date;
  final String text;
  final String? image; // null means the post has no image

  const Post({
    required this.name,
    required this.date,
    required this.text,
    this.image,
  });
}

const List<Post> posts = [
  Post(
    name: 'Mark Manuel',
    date: 'Nov 20, 2026',
    text: 'My first post on my new app!',
  ),
  Post(
    name: 'Classmate',
    date: 'Nov 20, 2026',
    text: 'Hello from my classmate.',
  ),
  Post(
    name: 'Anna Cruz',
    date: 'Nov 19, 2026',
    text: 'Beach day with friends.',
  ),
  Post(name: 'Ben Reyes', date: 'Nov 19, 2026', text: 'Studying for the exam.'),
  Post(
    name: 'Carla Santos',
    date: 'Nov 18, 2026',
    text: 'Cooking pasta tonight.',
  ),
  Post(name: 'David Lim', date: 'Nov 18, 2026', text: 'New game just dropped.'),
  Post(name: 'Ella Garcia', date: 'Nov 17, 2026', text: 'Coffee and coding.'),
  Post(name: 'Felix Tan', date: 'Nov 17, 2026', text: 'Weekend plans are set.'),
  Post(name: 'Grace Lee', date: 'Nov 16, 2026', text: 'Happy birthday to me!'),
  Post(name: 'Henry Ong', date: 'Nov 16, 2026', text: 'Finished my project.'),
];
