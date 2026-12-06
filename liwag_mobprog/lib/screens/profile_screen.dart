import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Change these to your own info.
  // The pictures can be a web link (starts with http) or an asset path.
  final String profileName = PROFILE_NAME;
  final String followers = '250';
  final String following = '180';
  final String coverUrl = 'assets/images/cover.jpeg';
  final String avatarUrl = 'assets/images/profile.png';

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
              // Cover photo and profile picture
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: _buildImage(coverUrl),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey[300],
                          child: ClipOval(
                            child: SizedBox(
                              width: 100,
                              height: 100,
                              child: _buildImage(avatarUrl),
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

              // Name, followers, following, buttons
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                          backgroundColor: FB_BUTTON_PRIMARY,
                          fontColor: Colors.white,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                          outlineColor: FB_BUTTON_PRIMARY,
                          fontColor: FB_BUTTON_PRIMARY,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),

              // Tabs
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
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
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // POSTS TAB: reuses the PostCard widget.
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'craving some coffee right now, care to join me?',
          date: 'December 4',
          numOfLikes: 25,
          numOfComments: 3,
          avatarPath: 'assets/images/profile.png',
        ),
        PostCard(
          userName: profileName,
          postContent: 'best coffee for me rn',
          date: 'December 3',
          numOfLikes: 40,
          numOfComments: 8,
          hasImage: true,
          imagePath: 'assets/images/seattle.png',
          avatarPath: 'assets/images/profile.png',
        ),
      ],
    );
  }

  // ABOUT TAB: reuses the CustomInformation widget.
  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Studies at',
          post: 'National University',
          description: 'Since 2024',
          label: '',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        const CustomInformation(
          name: 'Lives in',
          post: 'Pasig',
          description: 'Philippines',
          label: '',
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Cars and motorcycles',
          description: 'Live, laugh, full throttle.',
          label: '',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  // PHOTOS TAB: uses GridView.
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        _buildImage('assets/images/tambike.jpeg'),
        _buildImage('assets/images/motor.jpeg'),
        _buildImage('assets/images/car.jpeg'),
        _buildImage('assets/images/max.jpeg'),
        _buildImage('assets/images/newyear.jpeg'),
        _buildImage('assets/images/baguio.jpeg'),
        _buildImage(''), // empty on purpose: shows the fallback
      ],
    );
  }

  // Shows one picture. Works for web links and asset files.
  // Shows a grey box with an icon when the value is empty or fails to load.
  Widget _buildImage(String path) {
    final Widget fallback = Container(
      color: Colors.grey[300],
      child: const Icon(Icons.image, color: Colors.grey),
    );

    if (path.isEmpty) {
      return fallback;
    }

    if (path.startsWith('http')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }

    return Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}