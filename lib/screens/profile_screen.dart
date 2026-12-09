import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _tabIndex = 0;

  static const String _name = 'Mark Anthony L. Manuel';
  static const String _followers = '22k';
  static const String _following = '590';
  static const String _avatar = 'assets/images/avatar.jpg';
  static const String _cover = 'assets/images/background.jpg';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  const AppImage(
                    path: _cover,
                    width: double.infinity,
                    height: 200,
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          padding: const EdgeInsets.all(3),
                          child: const ClipOval(
                            child: AppImage(
                              path: _avatar,
                              width: 90,
                              height: 90,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _name,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: Theme.of(context).colorScheme.primary,
                onTap: (index) => setState(() => _tabIndex = index),
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              if (_tabIndex == 0) _posts(),
              if (_tabIndex == 1) _about(),
              if (_tabIndex == 2) _photos(),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: reuse the post card for wall posts
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          authorName: _name,
          date: 'October 11',
          text: 'TUBEROOOOOOO!!!!!!!!',
          likes: 100,
          imageAsset: null,
          avatarAsset: _avatar,
          onLike: () {},
        ),
        PostCard(
          authorName: _name,
          date: 'april 11',
          text: 'My pogi DAWG',
          likes: 50,
          imageAsset: 'assets/images/pogi_dawg.jpg',
          avatarAsset: _avatar,
          onLike: () {},
        ),
        PostCard(
          authorName: _name,
          date: 'december 16',
          text: 'Sarap ni Jabi',
          likes: 75,
          imageAsset: 'assets/images/jabi.jpg',
          avatarAsset: _avatar,
          onLike: () {},
        ),
      ],
    );
  }

  // Enhancement 4: About tab (edit these to your own info)
  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Student',
          description: 'Mobile programming class',
          icon: Icon(Icons.work, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Studies',
          post: 'National University',
          description: 'BS Information Technology',
          icon: Icon(Icons.school, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Quezon City',
          description: 'Philippines',
          icon: Icon(Icons.home, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Hobbies',
          post: 'Sports & Gaming',
          description: 'Since birth',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab with GridView
  Widget _photos() {
    const photos = [
      'assets/images/buddies.jpg',
      'assets/images/pusi.jpg',
      'assets/images/ocean.jpg',
      'assets/images/shelbam.jpg',
      'assets/images/cat.jpg',
      'assets/images/calby.jpg',
    ];

    return GridView.count(
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        for (final p in photos)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AppImage(path: p),
          ),
      ],
    );
  }
}
