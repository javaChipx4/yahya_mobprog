import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yahya_mobprog/constants.dart';
import 'package:yahya_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    this.profileImage,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imagePath,
  });

  final String userName;
  final String? profileImage;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imagePath;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes = widget.numOfLikes;

  @override
  Widget build(BuildContext context) {
    final hasImage = widget.imagePath != null && widget.imagePath!.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(18),
          color: Colors.black,
        ),
      ),
      body: ListView(
        children: [
          if (hasImage)
            AspectRatio(aspectRatio: 1, child: loadImage(widget.imagePath)),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                avatar(widget.profileImage, 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 3),
                          const Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: 14,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(13),
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 15),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  // Enhancement 3: likes go up on every click
                  onPressed: () => setState(() => _likes++),
                  icon: const Icon(Icons.thumb_up, color: fbPrimary, size: 18),
                  label: CustomText(
                    text: _likes.toString(),
                    fontSize: ScreenUtil().setSp(12),
                    color: fbPrimary,
                  ),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.comment,
                    color: fbDarkPrimary,
                    size: 18,
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                  ),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.redo, color: fbDarkPrimary, size: 18),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
