import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../common/util/widgets/app_text.dart';
import '../../../search/presentation/pages/search_page.dart';

class ContainerSearch extends StatelessWidget {
  const ContainerSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(context,const SearchPage(isFromFilter: false,));
      },
      child: Container(
        height: 0.0490.sh,//45
        width: 0.904.sw,//377
        decoration: BoxDecoration(
          border: Border.all(width: 1.2.w, color: context.colorScheme.onSurface),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Padding(
          padding:  REdgeInsets.only(right: 14).w,
          child: Row(
          //  mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                PhosphorIcons.magnifyingGlass(),
                color: context.colorScheme.onPrimaryContainer,
              ),
               SizedBox(
                width: 10.w,
              ),
              AppText.bodyMedium(
                "ابحث عم منطقة العقار المناسبة لك",
                  color: context.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,

              ),


            ],
          ),
        ),
      ),
    );
  }
}
