import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../common/const/app_consts.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../../common/util/widgets/app_button.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../home_page/presentation/pages/home_page.dart';

class HelpDocsWidget extends StatelessWidget {
  const HelpDocsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
      child: ListView(
        children: [
          SizedBox(
            height: .15.sh,
          ),
          AppText.headlineSmall(
            'مرحبًا بك في تطبيق عقارات حلب!',
            fontWeight: FontWeight.bold,
            color: const Color(0xff4B4B4B),
          ),
          10.verticalSpace,
          AppText.titleMedium(
            'تعليمات بسيطة:',
            color: const Color(0xff898890),
          ),
          20.verticalSpace,
          AppText.titleSmall(
            color: const Color(0xff4B4B4B),
            fontWeight: FontWeight.bold,
            '''
      1. البحث عن عقار مناسب:
      
      استعرض العقارات المتاحة حسب الفئة، مثل شقق، فلل، أراضي، وأكثر.
      استخدم شريط البحث للعثور بسرعة على العقار المطلوب.
      
      2. اختر بين الإيجار والبيع:
      
      ابدأ بتحديد ما إذا كنت تبحث عن عقارات للإيجار أو للبيع عبر النافذة التي ستظهر لك في البداية.
      
      3. تصفية الخيارات حسب الحاجة:
      
      استفد من خيارات الفلترة لتحديد الفئة، المنطقة، أو السعر المناسبين لك.
      احفظ عقاراتك المفضلة:
      
      قم بحفظ العقارات التي تهمك في قسم المحفوظات للرجوع إليها بسهولة لاحقًا.
      
      4. الوصول إلى التفاصيل بسهولة:
      
      انقر على أي عقار لعرض جميع التفاصيل والصور المرتبطة به.
            ''',
          ),
          AppButton.animated(
            buttonType: ButtonContentType.text,
            title: 'ابدأ الآن',
            filledColor: context.primaryColor,
            outlineColor: Colors.transparent,
            radius: 8.r,
            textStyle: context.textTheme.titleLarge!.copyWith(color: context.onPrimaryColor),
            onTap: (){
              SharedPreferencesHelper.saveData(key: AppKeys.passOpening, value: true);
              context.push(context, const HomePage());
            },
          ),
          20.verticalSpace,
        ],
      ),
    );
  }
}
