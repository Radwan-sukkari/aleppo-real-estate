import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_v2/common/l10n/l10n.dart';
import 'package:real_estate_v2/common/util/style/color_scheme.dart';

/// Shows [page] the way the app does: Arabic, on the phone size it was designed for.
Future<void> pumpPage(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(412, 917);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(412, 917),
      minTextAdapt: true,
      child: MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationDelegates,
        theme: ThemeData(colorScheme: ThemesColorScheme.lightColorScheme),
        // The test font is much wider than the real one.
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(0.5)),
          child: child!,
        ),
        home: page,
      ),
    ),
  );
}

/// Lets entrance animations and answers from the fake server play out.
///
/// `pumpAndSettle` would wait forever for the loading placeholders.
Future<void> letItPlay(WidgetTester tester, {int seconds = 2}) async {
  for (var frame = 0; frame < seconds * 10; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
