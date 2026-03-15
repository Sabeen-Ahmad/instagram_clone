import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/post_model.dart';
import '../../providers/feed_provider.dart';
import 'caraousel_media.dart';
import 'post_header.dart';
import 'post_actions.dart';


class PostCard extends StatefulWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard>
    with SingleTickerProviderStateMixin {
  // ── Double-tap heart animation ──────────────────────────────────────────
  late final AnimationController _heartCtrl;
  late final Animation<double> _heartScale;
  late final Animation<double> _heartOpacity;
  bool _showHeart = false;

  @override
  void initState() {
    super.initState();
    _heartCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _heartScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.2), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 20),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 20),
    ]).animate(_heartCtrl);

    _heartOpacity = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 70),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 30),
    ]).animate(_heartCtrl);

    _heartCtrl.addStatusListener((s) {
      if (s == AnimationStatus.completed) {
        setState(() => _showHeart = false);
      }
    });
  }

  @override
  void dispose() {
    _heartCtrl.dispose();
    super.dispose();
  }

  void _onDoubleTap() {
    final provider = context.read<FeedProvider>();
    if (!widget.post.isLiked) {
      provider.toggleLike(widget.post.id);
    }
    setState(() => _showHeart = true);
    _heartCtrl.forward(from: 0.0);
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────

  String _formatLikes(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M likes';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K likes';
    return '$count likes';
  }

  // ─── Build ───────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header ────────────────────────────────────────────────────────
        PostHeader(post: post),

        // ── Media + double-tap ────────────────────────────────────────────
        GestureDetector(
          onDoubleTap: _onDoubleTap,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CarouselMedia(imageUrls: post.mediaUrls),
              if (_showHeart)
                AnimatedBuilder(
                  animation: _heartCtrl,
                  builder: (_, __) => Opacity(
                    opacity: _heartOpacity.value,
                    child: Transform.scale(
                      scale: _heartScale.value,
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 80,
                        shadows: [
                          Shadow(blurRadius: 20, color: Colors.black45),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        // ── Actions ───────────────────────────────────────────────────────
        Consumer<FeedProvider>(
          builder: (ctx, provider, _) {
            final currentPost = provider.posts.firstWhere(
                  (p) => p.id == post.id,
              orElse: () => post,
            );
            return PostActions(
              post: currentPost,
              onLike: () => provider.toggleLike(post.id),
              onSave: () => provider.toggleSave(post.id),
              scaffoldContext: ctx,
            );
          },
        ),

        // ── Like count ────────────────────────────────────────────────────
        Consumer<FeedProvider>(
          builder: (_, provider, __) {
            final currentPost = provider.posts.firstWhere(
                  (p) => p.id == post.id,
              orElse: () => post,
            );
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                _formatLikes(currentPost.displayLikeCount),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13.5,
                ),
              ),
            );
          },
        ),

        // ── Caption ───────────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 13.5, color: Colors.black),
              children: [
                TextSpan(
                  text: post.user.username,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const TextSpan(text: '  '),
                TextSpan(text: post.caption),
              ],
            ),
          ),
        ),

        // ── View comments ─────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'View all ${post.commentCount} comments',
            style: const TextStyle(fontSize: 13, color: Color(0xFF8E8E8E)),
          ),
        ),

        // ── Timestamp ─────────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.only(left: 12, top: 3, bottom: 10),
          child: Text(
            post.timeAgo.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF8E8E8E),
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }
}
