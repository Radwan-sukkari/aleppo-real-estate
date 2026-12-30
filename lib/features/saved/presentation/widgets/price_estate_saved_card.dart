import 'package:flutter/material.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/util/widgets/app_text.dart';

class PriceEstateSavedCard extends StatelessWidget {
  final int ?price;
  const PriceEstateSavedCard({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return           Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        AppText.bodyMedium(
          "${price ?? "__"}",
        color: context.colorScheme.primary,
          fontWeight: FontWeight.bold,

        ),
        AppText.bodyMedium(
          " ليرة سورية ",
        color: context.colorScheme.primary,
          fontWeight: FontWeight.bold,

        ),
      ],
    );

  }
}
