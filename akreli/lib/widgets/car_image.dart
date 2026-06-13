import 'dart:io';

import 'package:flutter/material.dart';

import 'icon_placeholder.dart';

class CarImage extends StatelessWidget {
  const CarImage({
    super.key,
    required this.imageUrl,
    this.placeholderLabel,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.iconSize = 64,
  });

  final String imageUrl;
  final String? placeholderLabel;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double iconSize;

  static const defaultAsset = 'assets/images/toyota_corolla_cross.jpg';

  @override
  Widget build(BuildContext context) {
    final label = placeholderLabel ?? 'Photo voiture';

    if (_shouldShowPlaceholder()) {
      return IconPlaceholder(
        icon: Icons.directions_car_outlined,
        label: label,
        width: width,
        height: height,
        iconSize: iconSize,
        compact: height != null && height! < 100,
      );
    }

    Widget image;
    if (imageUrl.startsWith('assets/')) {
      image = Image.asset(
        imageUrl,
        fit: fit,
        errorBuilder: (_, __, ___) => IconPlaceholder(
          icon: Icons.directions_car_outlined,
          label: label,
          iconSize: iconSize,
          compact: height != null && height! < 100,
        ),
      );
    } else if (imageUrl.startsWith('http://') ||
        imageUrl.startsWith('https://')) {
      image = Image.network(
        imageUrl,
        fit: fit,
        errorBuilder: (_, __, ___) => IconPlaceholder(
          icon: Icons.directions_car_outlined,
          label: label,
          iconSize: iconSize,
          compact: height != null && height! < 100,
        ),
      );
    } else {
      image = Image.file(
        File(imageUrl),
        fit: fit,
        errorBuilder: (_, __, ___) => IconPlaceholder(
          icon: Icons.directions_car_outlined,
          label: label,
          iconSize: iconSize,
          compact: height != null && height! < 100,
        ),
      );
    }

    if (width != null || height != null) {
      return SizedBox(
        width: width,
        height: height,
        child: image,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.hasBoundedWidth && constraints.hasBoundedHeight) {
          return SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: image,
          );
        }
        return image;
      },
    );
  }

  bool _shouldShowPlaceholder() {
    if (imageUrl.isEmpty) return true;
    if (imageUrl.startsWith('assets/') ||
        imageUrl.startsWith('http://') ||
        imageUrl.startsWith('https://')) {
      return false;
    }
    return !File(imageUrl).existsSync();
  }
}
