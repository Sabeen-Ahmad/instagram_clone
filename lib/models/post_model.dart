import 'user_model.dart';

class PostModel {
  final String id;
  final UserModel user;
  final List<String> mediaUrls;
  final String caption;
  final int likeCount; // base count (pre-user-like state)
  final int commentCount;
  final String timeAgo;
  final String? location;
  final bool isLiked;
  final bool isSaved;

  const PostModel({
    required this.id,
    required this.user,
    required this.mediaUrls,
    required this.caption,
    required this.likeCount,
    required this.commentCount,
    required this.timeAgo,
    this.location,
    this.isLiked = false,
    this.isSaved = false,
  });

  /// Adds +1 when liked locally so UI stays in sync without a server round-trip.
  int get displayLikeCount => isLiked ? likeCount + 1 : likeCount;

  PostModel copyWith({bool? isLiked, bool? isSaved}) {
    return PostModel(
      id: id,
      user: user,
      mediaUrls: mediaUrls,
      caption: caption,
      likeCount: likeCount,
      commentCount: commentCount,
      timeAgo: timeAgo,
      location: location,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
