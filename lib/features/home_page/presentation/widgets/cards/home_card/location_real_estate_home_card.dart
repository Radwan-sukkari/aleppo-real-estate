import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../common/util/widgets/app_text.dart';

class LocationRealEstateHomeCard extends StatelessWidget {
  final String? city;
  final String? neighborhood;

  const LocationRealEstateHomeCard(
      {super.key, required this.city, required this.neighborhood});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SvgPicture.asset(
          "assets/images/loaction.svg",
          height: 0.015.sh, //14
          width: 0.033.sw, //14
        ),
        SizedBox(
          width: 5.w,
        ),
        AppText.bodyMedium(
          "${city ?? "__"} ${city != null ? "/" : ""} ${neighborhood ?? "__"}",
          color: const Color(0xff7C8091),
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}
