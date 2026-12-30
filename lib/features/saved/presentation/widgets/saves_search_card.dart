import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../home_page/presentation/widgets/icons/saved_icon.dart';

class SavedSearchCard extends StatelessWidget {
  const SavedSearchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 355.w,
        height: 132.h,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), border: Border.all(width: 1.5, color: context.colorScheme.onSurface)),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                bottomRight: const Radius.circular(10).r,
                topRight: const Radius.circular(10).r,
                //  topLeft: Radius.circular(10),
                //  bottomLeft: Radius.circular(10)
              ),
              child: Image.asset(
                "assets/images/1.png",
                width: 130.w,
                height: 127.h,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(
              width: 15.w,
            ),
            Padding(
              padding: REdgeInsets.only(top: 10.h, bottom: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "فيلا فاخرة",
                        style: context.textTheme.bodyLarge!.copyWith(color: Colors.black),
                      ),
                      SizedBox(
                        width: 110.w,
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          height: 30.h,
                          width: 30.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(35).r,
                            border: Border.all(width: 0.4, color: context.colorScheme.primary),
                          ),
                          child: const Center(
                            child: SavedIcon(size: 20, isSaved: true,),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        " رقم العقار : 213453",
                        style: context.textTheme.bodySmall!.copyWith(color: const Color(0xff7C8091)),
                      )),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    "المساحة: 213453 كم م",
                    style: context.textTheme.bodyMedium!.copyWith(color: const Color(0xff7C8091)),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "234555i897",
                        style: context.textTheme.bodyMedium!.copyWith(color: context.colorScheme.primary),
                      ),
                      Text(
                        " ليرة سورية ",
                        style: context.textTheme.bodyMedium!.copyWith(color: context.colorScheme.primary),
                      ),
                    ],
                  )
                ],
              ).animate().fade(duration: 2400.milliseconds).slideY(begin: 1, end: 0),
            ),
            SizedBox(
              width: 15.w,
            ),
          ],
        ));
  }
}
