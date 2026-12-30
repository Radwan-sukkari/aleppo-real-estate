import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../common/const/app_consts.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../../common/util/widgets/app_button.dart';
import '../../../../common/util/widgets/app_image.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../generated/assets.dart';
import '../../../home_page/presentation/pages/home_page.dart';
import '../pages/help_screen.dart';

class EntryForm extends StatelessWidget {
  const EntryForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppText.displaySmall(
          'عقارات حلب',
          color: context.onPrimaryColor,
          fontWeight: FontWeight.bold,
        ),
        20.verticalSpace,
        CircleAvatar(
          radius: 50.r,
          backgroundColor: context.onSecondaryContainer,
          child: const AppImage.asset(
            Assets.imagesEntryIcon,
          ),
        ),
        40.verticalSpace,
        AppText.headlineSmall(
          'مرحباً! \n هنا تجد أفضل العقارات بسهولة',
          color: context.onPrimaryColor,
          textAlign: TextAlign.center,
        ),
        40.verticalSpace,
        AppButton.animated(
          buttonType: ButtonContentType.text,
          width: 292.w,
          height: 48.h,
          radius: 4.r,
          filledColor: context.primaryColor,
          title: 'إبدأ الآن',
          textStyle: context.textTheme.headlineSmall!.copyWith(color: context.onPrimaryColor),
          onTap: () {
            SharedPreferencesHelper.saveData(key: AppKeys.passOpening, value: true);
            context.push(context, const HomePage());
          },
          contentColor: context.onPrimaryColor,
        ),
        28.verticalSpace,
        AppButton.animated(
          buttonType: ButtonContentType.text,
          width: 292.w,
          height: 48.h,
          radius: 4.r,
          outlineColor: Colors.transparent,
          filledColor: context.onPrimaryColor,
          title: 'مساعدة',
          textStyle: context.textTheme.headlineSmall!.copyWith(color: context.primaryColor),
          onTap: () {
            context.push(context, const HelpScreen());
          },
          contentColor: context.onPrimaryColor,
        ),
        40.verticalSpace,
        AppText.headlineSmall(
          'نساعدك في العثور على العقار المناسب لك',
          color: context.onPrimaryColor,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
