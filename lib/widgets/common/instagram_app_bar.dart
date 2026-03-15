import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:photo_view/photo_view.dart';

class InstagramAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InstagramAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(52);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 16,
      toolbarHeight: 52,
      title: const _InstagramWordmark(),
      actions: [
        // ── Notifications ──────────────────────────────────────────
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.favorite_border, color: Colors.black, size: 26),
        ),

        // ── DM / Send ──────────────────────────────────────────────
        IconButton(
          onPressed: () {},
          icon: const _DMIcon(),
        ),

        // ── Profile avatar (tap → pinch-zoom dialog) ───────────────
        Padding(
          padding: const EdgeInsets.only(right: 14, left: 2),
          child: GestureDetector(
            onTap: () => _openProfileViewer(context),
            child: Hero(
              tag: 'profile_appbar_avatar',
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFDBDBDB), width: 1.5),
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: 'https://picsum.photos/seed/myself/150/150',
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: Colors.grey[200]),
                    errorWidget: (_, __, ___) =>
                    const Icon(Icons.person, size: 20, color: Colors.grey),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(height: 0.5, color: const Color(0xFFDBDBDB)),
      ),
    );
  }

  void _openProfileViewer(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.transparent,
        pageBuilder: (_, __, ___) => const _PinchZoomProfilePage(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 250),
      ),
    );
  }
}

// ─── Full screen pinch-zoom profile viewer ────────────────────────────────────

class _PinchZoomProfilePage extends StatelessWidget {
  const _PinchZoomProfilePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.92),
      body: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Stack(
          children: [
            // ── PhotoView ────────────────────────────────────────────
            Center(
              child: Hero(
                tag: 'profile_appbar_avatar',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.85,
                    height: MediaQuery.of(context).size.width * 0.85,
                    child: PhotoView(
                      imageProvider: const CachedNetworkImageProvider(
                        'https://picsum.photos/seed/myself/800/800',
                      ),
                      // Allow zoom from 1x up to 5x
                      minScale: PhotoViewComputedScale.contained * 1.0,
                      maxScale: PhotoViewComputedScale.contained * 5.0,
                      initialScale: PhotoViewComputedScale.contained * 1.0,
                      backgroundDecoration: const BoxDecoration(
                        color: Colors.transparent,
                      ),
                      loadingBuilder: (_, event) => Center(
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
                ),
              ),
            ),

            // ── Close button ─────────────────────────────────────────
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              right: 16,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: Colors.white24,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 20),
                ),
              ),
            ),

            // ── Username label ────────────────────────────────────────
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 40,
              left: 0,
              right: 0,
              child: const Column(
                children: [
                  Text(
                    'your_username',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Pinch to zoom · Tap anywhere to close',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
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

// ─── Instagram wordmark ───────────────────────────────────────────────────────

class _InstagramWordmark extends StatelessWidget {
  const _InstagramWordmark();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Instagram',
      style: TextStyle(
        fontFamily: 'serif',
        fontStyle: FontStyle.italic,
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: Colors.black,
        letterSpacing: -0.5,
      ),
    );
  }
}

// ─── DM icon with notification dot ───────────────────────────────────────────

class _DMIcon extends StatelessWidget {
  const _DMIcon();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(Icons.send_outlined, color: Colors.black, size: 26),
        Positioned(
          top: -3,
          right: -3,
          child: Container(
            width: 9,
            height: 9,
            decoration: const BoxDecoration(
              color: Color(0xFFE1306C),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}