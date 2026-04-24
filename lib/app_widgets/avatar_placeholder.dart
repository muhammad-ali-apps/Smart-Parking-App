import 'package:flutter/material.dart';

import '../views/constants/app_icons.dart';

/// Reusable avatar placeholder widget
/// Shows the default profile placeholder icon inside a circle
/// Used when user has no profile image
class AvatarPlaceholder extends StatelessWidget {
  const AvatarPlaceholder({super.key, this.size = 49});

  /// Diameter of the avatar circle
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: EdgeInsets.all(size * 0.15),
        child: Image.asset(
          AppIcons.userProfilePlaceHolderIcon,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
