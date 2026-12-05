import 'package:flutter/material.dart';
import 'package:macaspac_mobprog/constants.dart';
import 'package:macaspac_mobprog/widgets/custom_text.dart';
import 'package:macaspac_mobprog/widgets/post_action_button.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imageUrl,
    this.profileImageUrl,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  Widget buildImage(
    String? path, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    bool isAvatar = false,
  }) {
    Widget fallback() {
      return Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        child: Center(
          child: Icon(
            isAvatar ? Icons.person : Icons.image_not_supported_outlined,
            color: Colors.grey,
            size: isAvatar ? 25 : 50,
          ),
        ),
      );
    }

    if (path == null || path.trim().isEmpty) {
      return fallback();
    }

    final imagePath = path.trim();

    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => fallback(),
      );
    }

    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => fallback(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: 20,
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildImage(
              widget.imageUrl,
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.58,
            ),

            if (widget.postContent.trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  ClipOval(
                    child: buildImage(
                      widget.profileImageUrl,
                      width: 42,
                      height: 42,
                      isAvatar: true,
                    ),
                  ),
                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: widget.date,
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),

                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),
            ),

            const Divider(height: 1),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PostActionButton(
                    icon: isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_alt_outlined,
                    label: '$likes',
                    onPressed: toggleLike,
                  ),
                  PostActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                  PostActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
