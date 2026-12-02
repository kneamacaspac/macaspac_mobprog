import 'package:flutter/material.dart';
import 'package:macaspac_mobprog/constants.dart';
import 'package:macaspac_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String avatarImage;

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.grey[300],
              backgroundImage: NetworkImage(avatarImage),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 12,
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.bold,
                  ),

                  const SizedBox(height: 5),

                  CustomText(
                    text: post,
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),

                  const SizedBox(height: 4),

                  CustomText(
                    text: description,
                    fontSize: 12,
                    color: Colors.grey[700]!,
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
