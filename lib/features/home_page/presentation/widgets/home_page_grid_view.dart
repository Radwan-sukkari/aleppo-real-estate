import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/home_page_model.dart';
import 'cards/filter_card.dart';

class HomePageGridView extends StatelessWidget {
  final List<Category> categories;

  const HomePageGridView({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 0.4252.sh, //390
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 1,
            crossAxisCount: 3,
            mainAxisSpacing: 12.w,
            crossAxisSpacing: 12.h,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return FilterCard(
              image: categories[index].primaryImage?.url,
              title: categories[index].name,
            );
          },
        ).animate().fade(duration: 800.milliseconds).slideX(begin: -1, end: 0) // uses `Animate.defaultDuration`// uses `Animate.defaultDuration`
        );
  }
}
