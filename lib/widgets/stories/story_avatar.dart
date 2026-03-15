import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:photo_view/photo_view.dart';
import '../../models/story_model.dart';

class StoryAvatar extends StatelessWidget {
  final StoryModel story;

  const StoryAvatar({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openStoryViewer(context),
      child: SizedBox(
        width: 76,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildRing(),
            const SizedBox(height: 6),
            Text(
              story.user.username,
              style: const TextStyle(
                fontSize: 11.5,
                color: Colors.black87,
                fontWeight: FontWeight.w400,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ─── Opens the story viewer page ─────────────────────────────────────────

  void _openStoryViewer(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.transparent,
        pageBuilder: (_, __, ___) => _StoryViewerPage(story: story),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 220),
      ),
    );
  }

  // ─── Ring builders ────────────────────────────────────────────────────────

  Widget _buildRing() {
    if (story.isOwn) {
      return Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFDBDBDB), width: 1.5),
            ),
            padding: const EdgeInsets.all(2),
            child: _avatar(),
          ),
          Positioned(
            bottom: 1,
            right: 1,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: const Color(0xFF3797EF),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.add, size: 13, color: Colors.white),
            ),
          ),
        ],
      );
    }

    if (story.isSeen) {
      return Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey[350]!, width: 1.5),
        ),
        padding: const EdgeInsets.all(3),
        child: _avatar(),
      );
    }

    // Unseen — full Instagram gradient ring
    return Container(
      width: 70,
      height: 70,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            Color(0xFFFC5245),
            Color(0xFFE1306C),
            Color(0xFFBC1888),
            Color(0xFFF77737),
            Color(0xFFFFDC80),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      padding: const EdgeInsets.all(2.5),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(2.5),
        child: _avatar(),
      ),
    );
  }

  Widget _avatar() {
    return CircleAvatar(
      backgroundColor: Colors.grey[200],
      backgroundImage: CachedNetworkImageProvider(story.user.avatarUrl),
    );
  }
}

// ─── Full-screen story viewer with pinch-to-zoom ──────────────────────────────

class _StoryViewerPage extends StatefulWidget {
  final StoryModel story;

  const _StoryViewerPage({required this.story});

  @override
  State<_StoryViewerPage> createState() => _StoryViewerPageState();
}

class _StoryViewerPageState extends State<_StoryViewerPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progressCtrl;

  // High-res story image — uses a different seed so it looks like
  // a different photo from the avatar
  String get _storyImageUrl =>
      'https://picsum.photos/seed/${widget.story.user.id}_story/800/1400';

  @override
  void initState() {
    super.initState();
    // 5-second progress bar, like real Instagram stories
    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..forward();

    _progressCtrl.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  void dispose() {
    _progressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        // Tap left/right half to skip (UX hint — not wired to data)
        onTapDown: (d) {
          final half = MediaQuery.of(context).size.width / 2;
          if (d.localPosition.dx < half) {
            _progressCtrl.value = 0;
            _progressCtrl.forward();
          } else {
            Navigator.of(context).pop();
          }
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ── Pinch-to-zoom story image ───────────────────────────
            PhotoView(
              imageProvider: CachedNetworkImageProvider(_storyImageUrl),
              minScale: PhotoViewComputedScale.contained * 1.0,
              maxScale: PhotoViewComputedScale.contained * 4.0,
              initialScale: PhotoViewComputedScale.contained * 1.0,
              backgroundDecoration: const BoxDecoration(color: Colors.black),
              loadingBuilder: (_, event) => Container(
                color: Colors.black,
                child: Center(
                  child: CircularProgressIndicator(
                    value: event == null
                        ? null
                        : event.cumulativeBytesLoaded /
                        (event.expectedTotalBytes ?? 1),
                    color: Colors.white54,
                    strokeWidth: 2,
                  ),
                ),
              ),
            ),

            // ── Gradient overlay top ────────────────────────────────
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 160,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black54, Colors.transparent],
                  ),
                ),
              ),
            ),

            // ── Progress bar ────────────────────────────────────────
            Positioned(
              top: topPadding + 6,
              left: 12,
              right: 12,
              child: AnimatedBuilder(
                animation: _progressCtrl,
                builder: (_, __) => ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: _progressCtrl.value,
                    backgroundColor: Colors.white30,
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                    minHeight: 2.5,
                  ),
                ),
              ),
            ),

            // ── Header: avatar + username + time + close ────────────
            Positioned(
              top: topPadding + 18,
              left: 12,
              right: 12,
              child: Row(
                children: [
                  // Avatar
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                      Border.all(color: Colors.white70, width: 1.5),
                    ),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: widget.story.user.avatarUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Username + time
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.story.user.username,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13.5,
                          ),
                        ),
                        const Text(
                          '2 minutes ago',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Pause / more
                  const Icon(Icons.more_horiz,
                      color: Colors.white, size: 22),
                  const SizedBox(width: 8),

                  // Close
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close,
                        color: Colors.white, size: 22),
                  ),
                ],
              ),
            ),

            // ── Bottom reply bar ─────────────────────────────────────
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 16,
              left: 16,
              right: 16,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white54, width: 1),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Send message',
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.favorite_border,
                      color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  const Icon(Icons.send_outlined,
                      color: Colors.white, size: 26),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}