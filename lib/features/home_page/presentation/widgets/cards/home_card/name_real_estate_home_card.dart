import 'package:flutter/material.dart';
import '../../../../../../common/util/widgets/app_text.dart';

class NameRealEstateHomeCard extends StatelessWidget {
  final String? name;

  const NameRealEstateHomeCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.topRight,
        child: AppText.bodyLarge(
          name ?? "__",
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ));
  }
}
