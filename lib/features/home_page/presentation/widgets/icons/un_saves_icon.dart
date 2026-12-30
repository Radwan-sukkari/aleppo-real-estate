import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

class UnSavedIcon extends StatelessWidget {
  final double size;
  const UnSavedIcon({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return    PhosphorIcon(
      PhosphorIcons.bookmarkSimple(),
      color: context.colorScheme.primary,
      size: size,
    );
  }
}
