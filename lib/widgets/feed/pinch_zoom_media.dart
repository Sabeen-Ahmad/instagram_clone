import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class PinchZoomMedia extends StatefulWidget {
  final String imageUrl;
  const PinchZoomMedia({super.key, required this.imageUrl});

  @override
  State<PinchZoomMedia> createState() => _PinchZoomMediaState();
}

class _PinchZoomMediaState extends State<PinchZoomMedia>
    with SingleTickerProviderStateMixin {
  final _key = GlobalKey();
  final ValueNotifier<double> _scaleNotifier = ValueNotifier(1.0);

  late final AnimationController _animController;
  Animation<double>? _snapBackAnim;

  OverlayEntry? _overlayEntry;
  bool _isPinching = false;
  double _baseScale = 1.0;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
  }

  @override
  void dispose() {
    _removeOverlay();
    _animController.dispose();
    _scaleNotifier.dispose();
    super.dispose();
  }

  void _onScaleStart(ScaleStartDetails details) {
    if (details.pointerCount < 2) return;
    _animController.stop();
    _isPinching = true;
    _baseScale = _scaleNotifier.value;
    _showOverlay();
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    if (!_isPinching) return;
    _scaleNotifier.value = (_baseScale * details.scale).clamp(1.0, 6.0);
  }

  void _onScaleEnd(ScaleEndDetails details) {
    if (!_isPinching) return;
    _isPinching = false;
    _animateSnapBack();
  }

  void _showOverlay() {
    if (_overlayEntry != null) return;

    // Guard: context and RenderBox must exist
    final context = _key.currentContext;
    if (context == null) return;
    final box = context.findRenderObject();
    if (box == null || box is! RenderBox || !box.hasSize) return;

    final position = box.localToGlobal(Offset.zero);
    final size = box.size;

    _overlayEntry = OverlayEntry(
      builder: (_) => _ZoomOverlay(
        imageUrl: widget.imageUrl,
        origin: position,
        size: size,
        scaleNotifier: _scaleNotifier,
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _animateSnapBack() {
    final startScale = _scaleNotifier.value;
    _snapBackAnim = Tween<double>(begin: startScale, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    )
      ..addListener(() {
        if (_snapBackAnim != null) {
          _scaleNotifier.value = _snapBackAnim!.value;
        }
      })
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) _removeOverlay();
      });
    _animController.forward(from: 0.0);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _scaleNotifier.value = 1.0;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleStart: _onScaleStart,
      onScaleUpdate: _onScaleUpdate,
      onScaleEnd: _onScaleEnd,
      child: AspectRatio(
        aspectRatio: 1.0,
        key: _key,
        child: CachedNetworkImage(
          imageUrl: widget.imageUrl,
          fit: BoxFit.cover,
          placeholder: (_, __) => Container(color: const Color(0xFFEEEEEE)),
          errorWidget: (_, __, ___) => Container(
            color: const Color(0xFFEEEEEE),
            child: const Icon(Icons.broken_image_outlined,
                color: Colors.grey, size: 40),
          ),
        ),
      ),
    );
  }
}

class _ZoomOverlay extends StatelessWidget {
  final String imageUrl;
  final Offset origin;
  final Size size;
  final ValueNotifier<double> scaleNotifier;

  const _ZoomOverlay({
    required this.imageUrl,
    required this.origin,
    required this.size,
    required this.scaleNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: scaleNotifier,
      builder: (_, scale, __) {
        final bgOpacity = ((scale - 1.0) / 3.0).clamp(0.0, 0.85);
        return Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              Positioned.fill(
                child: IgnorePointer(
                  child: ColoredBox(
                    color: Colors.black.withOpacity(bgOpacity),
                  ),
                ),
              ),
              Positioned(
                left: origin.dx,
                top: origin.dy,
                width: size.width,
                height: size.height,
                child: IgnorePointer(
                  child: Transform.scale(
                    scale: scale,
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      width: size.width,
                      height: size.height,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}