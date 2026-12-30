import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

class SavedIcon extends StatelessWidget {
  final double size;
  final bool isSaved;
  const SavedIcon({super.key, required this.size, required this.isSaved});

  @override
  Widget build(BuildContext context) {
    return   Icon(
      PhosphorIcons.bookmarkSimple(isSaved==true?PhosphorIconsStyle.fill:PhosphorIconsStyle.bold),
      color: context.colorScheme.primary,
      size: size,
    );
  }
}
