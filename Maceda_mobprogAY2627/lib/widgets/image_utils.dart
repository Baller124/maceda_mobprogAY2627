import 'package:flutter/material.dart';

import '../constants.dart';

ImageProvider<Object> imageProviderFor(
  String? source, {
  String fallbackAsset = PROFILE_FALLBACK_IMAGE,
}) {
  final path = source?.trim() ?? '';
  if (path.isEmpty) {
    return AssetImage(fallbackAsset);
  }

  if (path.startsWith('http://') || path.startsWith('https://')) {
    return NetworkImage(path);
  }

  return AssetImage(path);
}
