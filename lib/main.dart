import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'common/l10n/l10n.dart';
import 'common/util/style/color_scheme.dart';
import 'core/di/injection.dart';
import 'features/auth/presentation/manager/auth_bloc.dart';
import 'features/auth/presentation/pages/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureInjection();
  runApp(const RealEstate());
}

class RealEstate extends StatelessWidget {
  const RealEstate({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 917),
      minTextAdapt: true,
      splitScreenMode: true,
      child: BlocProvider<AuthBloc>(
        create: (context) => getIt<AuthBloc>(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale("ar"),
          localizationsDelegates: AppLocalizations.localizationDelegates,
          theme: ThemeData(
            colorScheme: ThemesColorScheme.lightColorScheme,
          ),
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
