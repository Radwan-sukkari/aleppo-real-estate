import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../../../common/util/widgets/app_text.dart';

class TypeRealEstateHomeCard extends StatelessWidget {
  final String? type;

  const TypeRealEstateHomeCard({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 5, vertical: 3),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(15).r, color: context.colorScheme.secondary),
        child: Center(
            child: AppText.labelMedium(
          type ?? "__",
                color: context.colorScheme.primary,
        )),
      ),
    );
  }
}
