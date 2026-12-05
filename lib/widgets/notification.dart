import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:macaspac_mobprog/screens/detail_screen.dart';
import 'package:macaspac_mobprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imagePath,
    this.postImagePath,
    this.date = 'December 2024',
    this.numOfLikes = 0,
  });

  final String name;
  final String post;
  final String description;
  final String? imagePath;
  final String? postImagePath;
  final String date;
  final int numOfLikes;

  Widget buildFallback() {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.person, color: Colors.white),
    );
  }

  Widget buildAvatar() {
    if (imagePath == null || imagePath!.trim().isEmpty) {
      return buildFallback();
    }

    final path = imagePath!.trim();

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return ClipOval(
        child: Image.network(
          path,
          width: 44,
          height: 44,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return buildFallback();
          },
        ),
      );
    }

    return ClipOval(
      child: Image.asset(
        path,
        width: 44,
        height: 44,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return buildFallback();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: description,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: postImagePath,
              profileImageUrl: imagePath,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            buildAvatar(),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Post: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
