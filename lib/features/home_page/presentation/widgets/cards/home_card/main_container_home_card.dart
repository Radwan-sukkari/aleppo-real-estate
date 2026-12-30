import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

class MainContainerHomeCard extends StatelessWidget {
  final Widget content;

  const MainContainerHomeCard({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 0.48.sw, //184
        height: 0.3333.sh, //305
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15).r,
            border:
                Border.all(width: 1.4.w, color: context.colorScheme.onSurface)),
        child: content);
  }
}
