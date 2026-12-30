import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/util/widgets/app_text.dart';
import '../widgets/help_docs_widget.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.onPrimaryColor,
        body: Stack(
          children: [
            const HelpDocsWidget(),
            Container(
              height: .17.sh,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                ),
                color: context.primaryColor,
              ),
              padding: EdgeInsetsDirectional.only(bottom: 30.h,),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppText.headlineLarge(
                    'المساعدة',
                    color: context.onPrimaryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
