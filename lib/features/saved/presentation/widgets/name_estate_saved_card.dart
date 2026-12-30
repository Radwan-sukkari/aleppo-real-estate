import 'package:flutter/material.dart';

import '../../../../common/util/widgets/app_text.dart';

class NameEstateSavedCard extends StatelessWidget {
  final String ?name;
  const NameEstateSavedCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return    AppText.bodyLarge(
      name ?? "__",
        color: Colors.black,
fontWeight: FontWeight.bold,
      overflow: TextOverflow
          .ellipsis, // Add ellipsis if the text is too long
    );
  }
}
