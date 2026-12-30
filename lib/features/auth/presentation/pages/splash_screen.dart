import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/const/app_consts.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../../generated/assets.dart';
import '../../../home_page/presentation/pages/home_page.dart';
import 'entry_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  Widget navigateTo() {
    if (SharedPreferencesHelper.getData<bool>(key: AppKeys.passOpening) == true) {
      return const HomePage();
    } else {
      return const EntryScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      duration: 2500,
      splash: Assets.imagesSplash,
      disableNavigation: false,
      splashTransition: SplashTransition.fadeTransition,
      backgroundColor: context.onPrimaryColor,
      nextScreen: navigateTo(),
    );
  }
}
