import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/util/widgets/app_image.dart';
import '../../../../generated/assets.dart';
import '../widgets/auth_form.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.onPrimaryColor,
      body: Stack(
        children: [
          SizedBox(
            height: .45.sh,
            width: double.infinity,
            child: ClipRRect(borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16.r),
              bottomRight: Radius.circular(16.r),
            ), child: const AppImage.asset(Assets.imagesAuthImage, fit: BoxFit.cover,)),
          ),
          Container(
            height: .45.sh,
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.shadow.withValues(alpha: .6),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.r),
                bottomRight: Radius.circular(16.r),
              ),
            ),
          ),
          const AuthForm(),
        ],
      ),
    );
  }
}
