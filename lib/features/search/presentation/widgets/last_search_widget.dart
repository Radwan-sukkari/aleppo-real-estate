import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

class LastSearchWidget extends StatelessWidget {
  const LastSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, builder) {
                return Padding(
                  padding: REdgeInsets.only(right: 5.w, bottom: 8.h),
                  child: Row(
                    children: [
                      Text(
                        "هلوووووو",
                        style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onPrimaryContainer),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {},
                        child: PhosphorIcon(
                          PhosphorIcons.x(),
                          color: context.colorScheme.onPrimaryContainer,
                          size: 20,
                        ),
                      )
                    ],
                  ),
                );
              })
          .animate()
          .fade(duration: 2000.milliseconds)
          .slideX(begin: -1, end: 0),
    );
  }
}
