import 'package:flutter/material.dart';

class BuildActionButton extends StatelessWidget {
  final double width;
  final bool isPublic;
  final VoidCallback? onReplyTap;
  final VoidCallback? onLikeTap;
  final VoidCallback? onDislikeTap;
  final int likeCount;
  final int dislikeCount;
  final bool isLiked;
  final bool isDisliked;

  const BuildActionButton({
    super.key,
    required this.width,
    required this.isPublic,
    required this.onReplyTap,
    required this.onLikeTap,
    required this.onDislikeTap,
    required this.likeCount,
    required this.dislikeCount,
    required this.isLiked,
    required this.isDisliked,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "$likeCount Likes",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          "$dislikeCount Dislikes",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 8),
        if (isPublic) ...[
          GestureDetector(
            onTap: onReplyTap,
            child: Icon(Icons.reply, size: width * 0.045, color: Colors.grey),
          ),
          GestureDetector(
            onTap: onReplyTap,
            child: Text(
              " Reply",
              style: TextStyle(
                color: const Color(0xFF8991A0),
                fontSize: width * 0.035,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        const Spacer(),
        GestureDetector(
          onTap: onLikeTap,
          child: Icon(
            Icons.thumb_up,
            color: isLiked ? Colors.green : Colors.grey,
          ),
        ),
        const SizedBox(width: 5),
        GestureDetector(
          onTap: onDislikeTap,
          child: Icon(
            Icons.thumb_down,
            color: isDisliked ? Colors.red : Colors.grey,
          ),
        ),
      ],
    );
  }
}
