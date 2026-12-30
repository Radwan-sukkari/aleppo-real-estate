import 'package:flutter/material.dart';
import 'package:real_estate_v2/common/const/app_icons.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

class SavedIcon extends StatelessWidget {
  final double size;
  final bool isSaved;
  const SavedIcon({super.key, required this.size, required this.isSaved});

  @override
  Widget build(BuildContext context) {
    return   Icon(
      isSaved ? AppIcons.bookmarkFill : AppIcons.bookmarkBold,
      color: context.colorScheme.primary,
      size: size,
    );
  }
}
