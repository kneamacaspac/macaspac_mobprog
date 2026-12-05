import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:macaspac_mobprog/screens/detail_screen.dart';
import 'package:macaspac_mobprog/widgets/post_action_button.dart';
import 'package:macaspac_mobprog/widgets/post_like_button.dart';

class NewsfeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String? imagePath;
  final String? avatarPath;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
    this.imagePath,
    this.avatarPath,
  });

  Widget buildFallback({double? width, double? height, bool isAvatar = false}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: isAvatar ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: Center(
        child: Icon(
          isAvatar ? Icons.person : Icons.image_not_supported_outlined,
          color: Colors.grey[600],
          size: isAvatar ? 25 : 50,
        ),
      ),
    );
  }

  Widget buildImage(
    String? path, {
    double? width,
    double? height,
    bool isAvatar = false,
  }) {
    if (path == null || path.trim().isEmpty) {
      return buildFallback(width: width, height: height, isAvatar: isAvatar);
    }

    final imagePath = path.trim();

    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return buildFallback(
            width: width,
            height: height,
            isAvatar: isAvatar,
          );
        },
      );
    }

    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return buildFallback(width: width, height: height, isAvatar: isAvatar);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);

    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes ?? 0,
              imageUrl: imagePath,
              profileImageUrl: avatarPath,
            ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.all(screenUtilSp),
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipOval(
                    child: buildImage(
                      avatarPath,
                      width: 40,
                      height: 40,
                      isAvatar: true,
                    ),
                  ),
                  SizedBox(width: screenUtilWidth),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: TextStyle(
                            fontSize: screenUtilFontUserNameSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(date),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: screenUtilWidth),

              Text(postContent),

              if (hasImage ??
                  (imagePath != null && imagePath!.trim().isNotEmpty)) ...[
                SizedBox(height: screenUtilWidth),
                ClipRRect(
                  borderRadius: BorderRadius.circular(screenUtilSp),
                  child: buildImage(
                    imagePath,
                    width: double.infinity,
                    height: 180,
                  ),
                ),
              ],

              SizedBox(height: screenUtilWidth),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PostLikeButton(initialLikes: numOfLikes ?? 0),

                  PostActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Comment button pressed!'),
                        ),
                      );
                    },
                  ),

                  PostActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Share button pressed!')),
                      );
                    },
                  ),
                ],
              ),

              Row(
                children: [
                  const Icon(Icons.person),
                  SizedBox(width: screenUtilWidth),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenUtilWidth,
                      ),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(screenUtilSp),
                      ),
                      child: Text(
                        'Write a comment...',
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(11),
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenUtilWidth),

              Text(
                'View all comments',
                style: TextStyle(
                  fontSize: ScreenUtil().setSp(12),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
