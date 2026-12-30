import 'package:flutter/material.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../../../common/util/widgets/app_text.dart';

class PriceRealEstateHomeCard extends StatelessWidget {
  final int? price;
  const PriceRealEstateHomeCard({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return                   Align(
      alignment: Alignment.topRight,
      child: AppText.bodyMedium(
        "${price ?? "__"}  ليرة سورية",
          color: context.colorScheme.primary,
        fontWeight: FontWeight.w500,

      ),
    );

  }
}
