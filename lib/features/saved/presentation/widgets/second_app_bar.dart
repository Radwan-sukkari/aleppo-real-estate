import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../common/util/widgets/app_text.dart';
import '../../../home_page/presentation/pages/home_page.dart';

class SecondAppBar extends StatelessWidget {
  const SecondAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: REdgeInsets.only(right: 0.369.sw),
          child: AppText.headlineLarge(
            "المحفوظات",
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () async {
            context.pushAndReplace(context, const HomePage());
          },
          child: Container(
            height: 40.h,
            width: 40.w,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(25).r, color: Colors.white),
            child: Icon(
              Icons.arrow_forward,
              color: context.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
