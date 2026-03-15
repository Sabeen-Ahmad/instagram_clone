import 'package:flutter/material.dart';
import '../../models/post_model.dart';

class PostActions extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLike;
  final VoidCallback onSave;
  final BuildContext scaffoldContext;

  const PostActions({
    super.key,
    required this.post,
    required this.onLike,
    required this.onSave,
    required this.scaffoldContext,
  });

  void _showSnackbar(String label) {
    ScaffoldMessenger.of(scaffoldContext)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$label is not implemented yet.'),
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          backgroundColor: Colors.black87,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          _AnimatedLikeButton(isLiked: post.isLiked, onTap: onLike),
          const SizedBox(width: 16),
          _IconTap(
            icon: Icons.chat_bubble_outline,
            size: 25,
            onTap: () => _showSnackbar('Comments'),
          ),
          const SizedBox(width: 16),
          _IconTap(
            icon: Icons.send_outlined,
            size: 24,
            onTap: () => _showSnackbar('Share'),
          ),
          const Spacer(),
          _AnimatedSaveButton(isSaved: post.isSaved, onTap: onSave),
        ],
      ),
    );
  }
}

// ─── Animated heart ───────────────────────────────────────────────────────────

class _AnimatedLikeButton extends StatefulWidget {
  final bool isLiked;
  final VoidCallback onTap;

  const _AnimatedLikeButton({required this.isLiked, required this.onTap});

  @override
  State<_AnimatedLikeButton> createState() => _AnimatedLikeButtonState();
}

class _AnimatedLikeButtonState extends State<_AnimatedLikeButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onTap() {
    _ctrl.forward(from: 0.0);
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap,
      child: ScaleTransition(
        scale: _scale,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 150),
          child: Icon(
            widget.isLiked ? Icons.favorite : Icons.favorite_border,
            key: ValueKey(widget.isLiked),
            color: widget.isLiked ? Colors.red : Colors.black,
            size: 26,
          ),
        ),
      ),
    );
  }
}

// ─── Animated bookmark ────────────────────────────────────────────────────────

class _AnimatedSaveButton extends StatefulWidget {
  final bool isSaved;
  final VoidCallback onTap;

  const _AnimatedSaveButton({required this.isSaved, required this.onTap});

  @override
  State<_AnimatedSaveButton> createState() => _AnimatedSaveButtonState();
}

class _AnimatedSaveButtonState extends State<_AnimatedSaveButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _ctrl.forward(from: 0.0);
        widget.onTap();
      },
      child: ScaleTransition(
        scale: _scale,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 150),
          child: Icon(
            widget.isSaved ? Icons.bookmark : Icons.bookmark_border,
            key: ValueKey(widget.isSaved),
            color: Colors.black,
            size: 26,
          ),
        ),
      ),
    );
  }
}

// ─── Plain icon tap ───────────────────────────────────────────────────────────

class _IconTap extends StatelessWidget {
  final IconData icon;
  final double size;
  final VoidCallback onTap;

  const _IconTap({required this.icon, required this.size, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, color: Colors.black, size: size),
    );
  }
}
