import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Global reusable shimmer loading widgets
/// Use [ShimmerLoading] as a base wrapper for any shimmer content.
/// Use [ShimmerLocationTile] for the locations list placeholder.
/// Use [ShimmerListView] for a full list of shimmer placeholders.

// ── Base Shimmer Wrapper ──
class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: child,
    );
  }
}

// ── Location Tile Shimmer Placeholder ──
class ShimmerLocationTile extends StatelessWidget {
  const ShimmerLocationTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + switch row
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _shimmerBox(width: 160, height: 18),
                      const SizedBox(height: 6),
                      _shimmerBox(width: 90, height: 12),
                    ],
                  ),
                ),
                _shimmerBox(width: 44, height: 24, radius: 12),
              ],
            ),
            const SizedBox(height: 14),
            // Address row
            Row(
              children: [
                _shimmerBox(width: 16, height: 16, radius: 4),
                const SizedBox(width: 8),
                Expanded(child: _shimmerBox(height: 13)),
              ],
            ),
            const SizedBox(height: 14),
            // Price + bookings row
            Row(
              children: [
                _shimmerBox(width: 16, height: 16, radius: 4),
                const SizedBox(width: 6),
                _shimmerBox(width: 50, height: 13),
                const SizedBox(width: 20),
                _shimmerBox(width: 16, height: 16, radius: 4),
                const SizedBox(width: 6),
                _shimmerBox(width: 80, height: 13),
              ],
            ),
            const SizedBox(height: 16),
            // Status + button row
            Row(
              children: [
                _shimmerBox(width: 60, height: 28, radius: 20),
                const Spacer(),
                _shimmerBox(width: 90, height: 32, radius: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _shimmerBox({
    double? width,
    double height = 14,
    double radius = 8,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

// ── Full Shimmer List ──
class ShimmerListView extends StatelessWidget {
  const ShimmerListView({super.key, this.itemCount = 5});
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: itemCount,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => const ShimmerLocationTile(),
    );
  }
}
