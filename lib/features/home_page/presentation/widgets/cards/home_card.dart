import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../icons/saved_icon.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
      },
      child: Container(
        width: 184.w,
        height: 305.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15).r,
            border:
            Border.all(width: 1.4.w, color: context.colorScheme.onSurface)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stack to layer the favorite icon over the image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                      topRight: const Radius.circular(10).r,
                      topLeft: const Radius.circular(10))
                      .r,
                  child: Image.asset(
                    "assets/images/1.png",
                    width: double.infinity,
                    height: 140.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 10.h, // Adjust as needed
                  left: 10.w,
                  child:
               Container(
                 height: 30.h,
                 width: 30.w,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(40).r,
                   color: Colors.white,
                 ),
                 child: const SavedIcon(size: 17, isSaved: true,),
               ),
                ),
              ],
            ),
            Padding(
              padding: REdgeInsets.all(10),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      width: 46.w,
                      height: 19.h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15).r,
                          color: context.colorScheme.secondary),
                      child: Center(
                          child: Text(
                            "للبيع",
                            style: context.textTheme.labelMedium!
                                .copyWith(color: context.colorScheme.primary),
                          )),
                    ),
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "فيلا فاخرة",
                        style: context.textTheme.bodyLarge!
                            .copyWith(color: Colors.black),
                      )),
                  SizedBox(
                    height: 4.h,
                  ),
                  Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "رقم العقار : 213453",
                        style: context.textTheme.bodyLarge!
                            .copyWith(color: const Color(0xff7C8091)),
                      )),
                  SizedBox(
                    height: 4.h,
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      "50000000 ليرة سورية",
                      style: context.textTheme.bodyMedium!
                          .copyWith(color: context.colorScheme.primary),
                    ),
                  ),

                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        "assets/images/loaction.svg",
                        height: 14.h,
                        width: 14.w,
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      Text(
                        " hamra الشام ",
                        style: context.textTheme.bodyMedium!
                            .copyWith(color: const Color(0xff7C8091)),
                      ),
                    ],
                  )
                ],
              ) .animate()
                  .fade(duration: 2700.milliseconds)
                  .slideY(begin: 1, end: 0),
            )
          ],
        ),
      ),
    );
  }
}
