import 'package:flutter/material.dart';

const Color fbPrimary = Color(0xFF6C3CE1);
const Color fbSecondary = Color(0xFF4A1FB8);
const Color fbDarkPrimary = Color(0xFF1E0B4D);
const Color fbLightPrimary = Color(0xFFB9A3F5);
const Color fbTextColorWhite = Color(0xFFF3EEFF);

const String appName = 'Avinger';
const String profileName = 'Mowamad Yahya';
const String fallbackImage = 'assets/images/avatar.jpg';
const String postImagePlaceholder = 'assets/images/post_image.jpg';

/// Loads an asset image or a network image (starts with http).
/// Empty/null or a failed load shows the fallback image.
Widget loadImage(String? path, {BoxFit fit = BoxFit.cover}) {
  final value = (path == null || path.trim().isEmpty) ? fallbackImage : path;
  final fallback = Image.asset(fallbackImage, fit: fit);

  if (value.startsWith('http')) {
    return Image.network(
      value,
      fit: fit,
      errorBuilder: (context, error, stack) => fallback,
    );
  }
  return Image.asset(
    value,
    fit: fit,
    errorBuilder: (context, error, stack) => fallback,
  );
}

/// Round profile picture that works with asset, network or empty values.
Widget avatar(String? path, double radius) {
  return CircleAvatar(
    radius: radius,
    backgroundColor: fbLightPrimary,
    child: ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: loadImage(path),
      ),
    ),
  );
}
