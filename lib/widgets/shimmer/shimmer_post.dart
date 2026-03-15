import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerPost extends StatelessWidget {
  const ShimmerPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE0E0E0),
      highlightColor: const Color(0xFFF5F5F5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _bar(width: 110, height: 12),
                    const SizedBox(height: 5),
                    _bar(width: 80, height: 10),
                  ],
                ),
              ],
            ),
          ),

          // ── Image ─────────────────────────────────────────────────────
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.width,
            color: Colors.white,
          ),

          // ── Action row ────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                _bar(width: 28, height: 28, circle: true),
                const SizedBox(width: 16),
                _bar(width: 28, height: 28, circle: true),
                const SizedBox(width: 16),
                _bar(width: 28, height: 28, circle: true),
              ],
            ),
          ),

          // ── Likes ─────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: _bar(width: 100, height: 12),
          ),
          const SizedBox(height: 8),

          // ── Caption ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: _bar(width: double.infinity, height: 10),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: _bar(width: 200, height: 10),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _bar({required double width, required double height, bool circle = false}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: circle ? null : BorderRadius.circular(4),
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
      ),
    );
  }
}
