import 'package:flutter/material.dart';

import '../../../../common/util/widgets/app_text.dart';

class EstateNumberSavedCard extends StatelessWidget {
  final String? estateNumber;
  const EstateNumberSavedCard({super.key, required this.estateNumber});

  @override
  Widget build(BuildContext context) {
    return           Align(
        alignment: Alignment.topRight,
        child: AppText.bodySmall(
          "رقم العقار : ${estateNumber ?? "__"}",
            color: const Color(0xff7C8091),
          fontWeight: FontWeight.w600,


        ));

  }
}
