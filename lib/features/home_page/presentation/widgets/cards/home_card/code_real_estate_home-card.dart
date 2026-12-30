import 'package:flutter/material.dart';

import '../../../../../../common/util/widgets/app_text.dart';

class CodeRealEstateHomeCard extends StatelessWidget {
  final String? code;

  const CodeRealEstateHomeCard({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.topRight,
        child: AppText.bodyLarge(
          "رقم العقار : ${code ?? "____"}",
          color: const Color(0xff7C8091),
          fontWeight: FontWeight.w200,
        ));
  }
}
