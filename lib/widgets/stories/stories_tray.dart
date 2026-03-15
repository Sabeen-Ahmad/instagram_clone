import 'package:flutter/material.dart';
import '../../models/story_model.dart';
import 'story_avatar.dart';

class StoriesTray extends StatelessWidget {
  final List<StoryModel> stories;

  const StoriesTray({super.key, required this.stories});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: stories.length,
        itemBuilder: (_, i) => Padding(
          padding: const EdgeInsets.only(right: 6),
          child: StoryAvatar(story: stories[i]),
        ),
      ),
    );
  }
}