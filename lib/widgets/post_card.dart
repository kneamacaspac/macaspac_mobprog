import 'package:flutter/material.dart';
import 'package:macaspac_mobprog/constants.dart';
import 'package:macaspac_mobprog/widgets/custom_text.dart';
import 'package:macaspac_mobprog/widgets/post_action_button.dart';
import 'package:macaspac_mobprog/widgets/post_image.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarImage,
    this.postImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;

  final FocusNode commentFocusNode = FocusNode();

  final TextEditingController commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
    commentFocusNode.dispose();
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  void submitComment() {
    if (commentController.text.trim().isEmpty) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Comment submitted!')));

    commentController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile information and options
            Row(
              children: [
                CircleAvatar(
                  radius: 19,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: NetworkImage(widget.avatarImage),
                ),
                const SizedBox(width: 8),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 13,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 2),
                      CustomText(
                        text: widget.date,
                        fontSize: 10,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz, color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Post content
            CustomText(
              text: widget.postContent,
              fontSize: 13,
              color: Colors.black,
            ),

            // Optional post image
            if (widget.postImage != null)
              PostImage(imagePath: widget.postImage!),

            const SizedBox(height: 8),

            // Likes count
            Row(
              children: [
                Icon(Icons.thumb_up, size: 14, color: fbDarkPrimary),
                const SizedBox(width: 5),
                CustomText(
                  text: likes.toString(),
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ],
            ),

            const Divider(height: 15),

            // Like, Comment, and Share buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                PostActionButton(
                  icon: isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  label: isLiked ? 'Liked' : 'Like',
                  onPressed: toggleLike,
                ),

                PostActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onPressed: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                  },
                ),

                PostActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Post shared!')),
                    );
                  },
                ),
              ],
            ),

            const Divider(height: 10),

            // Comment input
            Row(
              children: [
                const CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, size: 18, color: Colors.white),
                ),
                const SizedBox(width: 8),

                Expanded(
                  child: TextField(
                    controller: commentController,
                    style: const TextStyle(
                      fontSize: 11,
                      fontFamily: 'Frutiger',
                    ),
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      hintStyle: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => submitComment(),
                  ),
                ),

                IconButton(
                  onPressed: submitComment,
                  icon: Icon(Icons.send, color: fbDarkPrimary, size: 18),
                ),
              ],
            ),

            const SizedBox(height: 5),

            CustomText(
              text: 'View comments',
              fontSize: 11,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}
