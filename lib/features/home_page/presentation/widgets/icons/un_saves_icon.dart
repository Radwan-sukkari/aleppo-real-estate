import 'package:flutter/material.dart';
import 'package:real_estate_v2/common/const/app_icons.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

class UnSavedIcon extends StatelessWidget {
  final double size;
  const UnSavedIcon({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Icon(
      AppIcons.bookmark,
      color: context.colorScheme.primary,
      size: size,
    );
  }
}
