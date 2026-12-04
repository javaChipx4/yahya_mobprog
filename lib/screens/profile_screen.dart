import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yahya_mobprog/constants.dart';
import 'package:yahya_mobprog/widgets/custom_button.dart';
import 'package:yahya_mobprog/widgets/custom_text.dart';
import 'package:yahya_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const int followers = 1200;
  static const int following = 85;

  static const List<String> _photos = [
    'assets/images/iron_man.jpg',
    'assets/images/steve rogers.jpg',
    'assets/images/tony stark.jpg',
    'assets/images/avatar.jpg',
    'https://picsum.photos/id/237/300',
    'https://picsum.photos/id/1025/300',
    '',
    'assets/images/iron_man.jpg',
    'assets/images/avatar.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _header()),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              child: const TabBar(
                labelColor: fbPrimary,
                unselectedLabelColor: Colors.black54,
                indicatorColor: fbPrimary,
                tabs: [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(children: [_postsTab(), _aboutTab(), _photosTab()]),
      ),
    );
  }

  Widget _header() {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                height: ScreenUtil().setHeight(170),
                width: double.infinity,
                child: loadImage('assets/images/iron_man.jpg'),
              ),
              Positioned(
                left: 15,
                bottom: -40,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: avatar('assets/images/avatar.jpg', 42),
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(50)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: profileName,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text: '$followers followers  ·  $following following',
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
                Row(
                  children: const [
                    Expanded(child: CustomButton(label: 'Follow', filled: true)),
                    SizedBox(width: 10),
                    Expanded(child: CustomButton(label: 'Message')),
                  ],
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _postsTab() {
    return ListView(
      children: const [
        PostCard(
          userName: profileName,
          profileImage: 'assets/images/avatar.jpg',
          postContent: 'My first post on Avinger!',
          date: 'Dec 4, 2026',
          numOfLikes: 25,
        ),
        PostCard(
          userName: profileName,
          profileImage: 'assets/images/avatar.jpg',
          postContent: 'Finished the profile screen for our mobprog lab.',
          date: 'Dec 3, 2026',
          numOfLikes: 40,
          hasImage: true,
          imagePath: 'assets/images/iron_man.jpg',
        ),
      ],
    );
  }

  Widget _aboutTab() {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.all(15),
        children: const [
          _AboutRow(icon: Icons.school, text: 'Studies at National University'),
          _AboutRow(
            icon: Icons.code,
            text: 'Interested in mobile programming and networking',
          ),
          _AboutRow(icon: Icons.location_on, text: 'Lives in the Philippines'),
          _AboutRow(icon: Icons.email, text: 'mohammadaliyahya05@gmail.com'),
        ],
      ),
    );
  }

  Widget _photosTab() {
    return GridView.builder(
      padding: const EdgeInsets.all(2),
      itemCount: _photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
      ),
      itemBuilder: (context, index) => loadImage(_photos[index]),
    );
  }
}

class _AboutRow extends StatelessWidget {
  const _AboutRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: fbPrimary),
          const SizedBox(width: 12),
          Expanded(
            child: CustomText(
              text: text,
              fontSize: ScreenUtil().setSp(14),
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}