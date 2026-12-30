import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../common/const/app_consts.dart';
import '../../../../common/const/enums.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../../common/util/widgets/app_button.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../common/util/widgets/app_text_field.dart';
import '../../../../common/util/widgets/loading_dialog.dart';
import '../../../../common/util/widgets/toast_component.dart';
import '../../../home_page/presentation/pages/home_page.dart';
import '../../domain/usecases/login_register_use_case.dart';
import '../manager/auth_bloc.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController passController = TextEditingController();

  late bool isLogin = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      bloc: context.read<AuthBloc>(),
      listener: (context, state) {
        switch (state.loginRegister) {
          case null:
            break;
          case BlocStatus.init:
            break;
          case BlocStatus.loading:
            Loading.show(context);
            break;
          case BlocStatus.success:
            Loading.close();
            SharedPreferencesHelper.saveData(key: AppKeys.passLogin, value: true);
            context.pushAndRemove(context, const HomePage());
          case BlocStatus.failed:
            Loading.close();
            ToastComponent.showToast(context, msg: state.errorMessage ?? 'حدث خطا ما');
            break;
        }
      },
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: .33.sh,
                ),
                Card(
                  elevation: 2,
                  shape: const CircleBorder(),
                  child: CircleAvatar(
                    backgroundColor: context.onSecondaryContainer,
                    radius: 100.r,
                    child: Icon(
                      Icons.phone,
                      color: context.primaryColor,
                      size: 120.sp,
                    ),
                  ),
                ),
                48.verticalSpace,
                AppText.headlineLarge(
                  'أهلاً بك في عقاري',
                  color: context.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
                30.verticalSpace,
                AppText.titleLarge(
                  isLogin ? 'تسجيل الدخول' : 'انشئ حسابك',
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff4B4B4B),
                ),
                30.verticalSpace,
                AppCustomTextField(
                  controller: nameController,
                  keyboardType: TextInputType.name,
                  hint: 'الاسم',
                  textAlign: TextAlign.end,
                  mainColor: const Color(0xffCED4DA),
                  radios: 1.r,
                ),
                10.verticalSpace,
                AppCustomTextField(
                  controller: passController,
                  keyboardType: TextInputType.visiblePassword,
                  hint: 'كلمة السر',
                  textAlign: TextAlign.end,
                  mainColor: const Color(0xffCED4DA),
                  radios: 1.r,
                ),
                16.verticalSpace,
                AppButton.animated(
                  onTap: () {
                    if (nameController.text.isEmpty || passController.text.isEmpty || passController.text.length < 6) {
                      ToastComponent.showToast(context, msg: 'ادخل بيانات صحيحة');
                      return;
                    }
                    context.read<AuthBloc>().add(
                          OnPressedContinueEvent(
                            authParams: AuthParams(
                              name: nameController.text,
                              password: passController.text,
                              isLogin: isLogin,
                            ),
                          ),
                        );
                  },
                  buttonType: ButtonContentType.text,
                  title: 'استمر',
                  textStyle: context.textTheme.titleLarge!.copyWith(color: context.onPrimaryColor),
                  filledColor: context.primaryColor,
                  width: double.infinity,
                ),
                10.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText.titleSmall('لديك حساب؟'),
                    5.horizontalSpace,
                    GestureDetector(
                      onTap: () {
                        isLogin = !isLogin;
                        setState(() {});
                      },
                      child: AppText.titleSmall(
                        isLogin ? 'انشئ حسابك' : 'تسجيل الدخول',
                        color: context.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
