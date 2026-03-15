import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'pinch_zoom_media.dart';

class CarouselMedia extends StatefulWidget {
  final List<String> imageUrls;
  const CarouselMedia({super.key, required this.imageUrls});

  @override
  State<CarouselMedia> createState() => _CarouselMediaState();
}

class _CarouselMediaState extends State<CarouselMedia> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;

    if (widget.imageUrls.length == 1) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Card(
          elevation: 4,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: PinchZoomMedia(imageUrl: widget.imageUrls[0]),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Card(
        elevation: 4,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // ── Fixed height PageView ─────────────────────────────
            SizedBox(
              width: size - 24,
              height: size - 24,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: widget.imageUrls.length,
                physics: const ClampingScrollPhysics(),
                itemBuilder: (_, i) =>
                    PinchZoomMedia(imageUrl: widget.imageUrls[i]),
              ),
            ),

            // ── Gradient overlay at bottom ────────────────────────
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 56,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black45, Colors.transparent],
                  ),
                ),
              ),
            ),

            // ── Page counter badge (top right) ────────────────────
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_currentPage + 1} / ${widget.imageUrls.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),

            // ── Dot indicator (bottom centre) ─────────────────────
            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Center(
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: widget.imageUrls.length,
                  effect: const WormEffect(
                    dotHeight: 7,
                    dotWidth: 7,
                    spacing: 6,
                    activeDotColor: Colors.white,
                    dotColor: Colors.white38,
                    type: WormType.thin,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}