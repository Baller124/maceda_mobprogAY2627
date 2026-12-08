import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/image_utils.dart';

void main() {
  test('empty image source uses the profile fallback asset', () {
    final image = imageProviderFor(' ');

    expect(image, isA<AssetImage>());
    expect((image as AssetImage).assetName, PROFILE_FALLBACK_IMAGE);
  });

  test('empty post image source uses its configured fallback', () {
    final image = imageProviderFor('', fallbackAsset: POST_FALLBACK_IMAGE);

    expect(image, isA<AssetImage>());
    expect((image as AssetImage).assetName, POST_FALLBACK_IMAGE);
  });

  test('network image source creates a NetworkImage', () {
    final image = imageProviderFor('https://example.com/avatar.png');

    expect(image, isA<NetworkImage>());
  });

  test('asset image source creates an AssetImage', () {
    final image = imageProviderFor('assets/assets/images/owl.jpg');

    expect(image, isA<AssetImage>());
  });
}
