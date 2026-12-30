import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../common/util/widgets/app_button.dart';
import '../../../../common/util/widgets/app_image.dart';
import '../../../../common/util/widgets/app_pin_fields.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../generated/assets.dart';
import '../../../home_page/presentation/pages/home_page.dart';

class VerifyForm extends StatelessWidget {
  VerifyForm({super.key, required this.number});

  final String number;

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(
                height: .2.sh,
              ),
              CircleAvatar(
                radius: 100.r,
                backgroundColor: context.primaryColor,
                child: const AppImage.asset(Assets.imagesLetter),
              ),
              39.verticalSpace,
              AppText.headlineLarge(
                'التحقق من الرمز',
                color: context.primaryColor,
                fontWeight: FontWeight.bold,
              ),
              16.verticalSpace,
              AppText.titleLarge(
                'الرجاء إدخال رمز التحقق الذي تم إرساله إلى الرقم $number',
                color: const Color(0xff4B4B4B),
                textAlign: TextAlign.center,
              ),
              24.verticalSpace,
              AppPinFields(
                controller: controller,
              ),
              25.verticalSpace,
              AppButton.animated(
                buttonType: ButtonContentType.text,
                title: 'ابدأ الآن',
                width: double.infinity,
                filledColor: context.primaryColor,
                outlineColor: Colors.transparent,
                radius: 8.r,
                textStyle: context.textTheme.titleLarge!.copyWith(color: context.onPrimaryColor),
                onTap: () {
                  context.push(context, const HomePage());
                },
              ),
              10.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText.titleSmall(
                    'لم يتم تلقي الرمز؟ ',
                    color: const Color(0xff4B4B4B),
                  ),
                  InkWell(
                    onTap: () {},
                    child: AppText.titleSmall(
                      'إعادة الإرسال',
                      color: context.primaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
