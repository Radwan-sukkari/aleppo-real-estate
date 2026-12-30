import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../common/const/app_consts.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../../common/widgets/app_dialoge.dart';
import '../../../saved/presentation/pages/saved_page.dart';
import 'icons/saved_icon.dart';

class HomePageAppBar extends StatelessWidget {
  const HomePageAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          "assets/images/status_bar.png",
          height: 0.04034.sh, //37
          width: 0.3689.sw, //152
        ),
        const Spacer(),
        GestureDetector(
          onTap: () async {
            final token = SharedPreferencesHelper.getData<String>(key: AppKeys.token);
            print(token);
            token != null
                ? context.push(context, SavedPage())
                : showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return const AppDialog();
                    },
                  );
          },
          child: Container(
            height: 0.06215.sh, //57
            width: 0.1383.sw, //57
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(35),
              border: Border.all(width: 0.4.w, color: context.colorScheme.primary),
            ),
            child: const Center(
              child: SavedIcon(
                size: 30,
                isSaved: true,
              ),
            ),
          ),
        ),
      ],
    )
        .animate()
        .slideY(begin: -1, end: 0)
        .fade(duration: 4000.milliseconds) // uses `Animate.defaultDuration`
        .move(delay: 700.ms, duration: 1500.ms);
  }
}
