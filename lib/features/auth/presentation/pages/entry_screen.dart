import 'package:flutter/material.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/util/widgets/app_image.dart';
import '../../../../generated/assets.dart';
import '../widgets/entry_form.dart';

class EntryScreen extends StatelessWidget {
  const EntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AppImage.asset(
            Assets.imagesBackgroundEntryImage,
            fit: BoxFit.cover,
          ),
          Container(
            color: context.shadow.withValues(alpha: .6),
            width: double.infinity,
          ),
          const EntryForm(),
        ],
      ),
    );
  }
}
