import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../../common/util/widgets/app_button.dart';
import '../../../../../common/util/widgets/app_text.dart';
import '../../../../filter/presentation/pages/filter_screen.dart';

class FilterCard extends StatelessWidget {
  final String? image;
  final String? title;

  const FilterCard({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
            context: context,
            builder: (context) => Dialog(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: Colors.white,
                    ),
                    width: 330.w,
                    height: 192.h,
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w, vertical: 30.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText.titleMedium(
                          'ما نوع العقار الذي تبحث عنه؟',
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        AppText.bodyMedium(
                          'استكشف العقارات المعروضة للبيع للحصول على فرص التملك أو استعرض العقارات المتاحة للإيجار',
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppButton.animated(
                              buttonType: ButtonContentType.text,
                              onTap: () {
                                context.pop();
                                context.push(context, const FilterScreen(estateType: 'rent',));
                              },
                              filledColor: const Color(0xffD6D8DB),
                              title: 'آجار',
                              outlineColor: Colors.transparent,
                              textStyle: context.textTheme.labelLarge!.copyWith(color: Colors.black),
                              radius: 8.r,
                              height: 40.h,
                              width: 140.w,
                            ),
                            AppButton.animated(
                              buttonType: ButtonContentType.text,
                              onTap: () {
                                context.pop();
                                context.push(context, const FilterScreen(estateType: 'sell',));
                              },
                              filledColor: context.primaryColor,
                              title: 'بيع',
                              textStyle: context.textTheme.labelLarge!.copyWith(color: Colors.white),
                              radius: 8.r,
                              height: 40.h,
                              width: 140.w,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ));
      },
      child: Container(
        width: 0.2815.sw, //116
        height: 0.1264.sh, //116
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Stack(
          children: [
            image == null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Image.asset(
                      "assets/images/office.png",
                      fit: BoxFit.cover,
                      width: 0.2815.sw, //116
                      height: 0.1264.sh, //116
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: CachedNetworkImage(
                      imageUrl: image!,
                      fit: BoxFit.cover,
                      width: 0.2815.sw,
                      //116
                      height: 0.1264.sh,
                      //116
                      placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                      // Optional: placeholder while loading
                      errorWidget: (context, url, error) => const Icon(Icons.error), // Optional: widget for errors
                    ),
                  ),

            Container(
              width: 0.2815.sw, //116
              height: 0.1264.sh, //116
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x2629ABE2),
                    Color(0xBF165E7C),
                  ],
                ),
              ),
            ),

          // Third child: Centered text
          Center(
            child: AppText.titleMedium(
              title ?? "___",
              color: Colors.white,
              textAlign: TextAlign.center,
            )
                .animate()
                .fade(duration: 2000.milliseconds)
                .slideY(begin: 1, end: 0) // uses `Animate.defaultDuration`
                .move(delay: 700.ms, duration: 1500.ms),
          ),
        ],
      ),
    ),
    );
  }
}
