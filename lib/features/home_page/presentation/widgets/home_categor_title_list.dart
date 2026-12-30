import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/util/widgets/app_text.dart';
import '../../data/models/home_page_model.dart';
import '../pages/see_more_page.dart';
import 'cards/home_card/home_card.dart';

class HomeCategoryTitleList extends StatefulWidget {
  final List<RecentlyAdded> categories;
  final String title;

  const HomeCategoryTitleList({super.key, required this.categories, required this.title});

  @override
  State<HomeCategoryTitleList> createState() => _HomeCategoryTitleListState();
}

class _HomeCategoryTitleListState extends State<HomeCategoryTitleList> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            widget.categories.isNotEmpty
                ? AppText.titleLarge(widget.title, color: context.colorScheme.surface).animate().fade(duration: 800.milliseconds).slideY(begin: 1, end: 0)
                : const SizedBox(
                    height: 0,
                  ),
            const Spacer(),
            widget.categories.isNotEmpty
                ? InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => SeeMorePage(
                            category: widget.title == "المضافة حديثا"
                                ? "newest"
                                : widget.title == " للاستثمار"
                                    ? "urgent"
                                    : "investment",
                            title: widget.title == "المضافة حديثا"
                                ? "المضافة حديثا"
                                : widget.title == " للاستثمار"
                                    ? "للاستثمار"
                                    : "للبيع العاجل",
                          ),
                        ),
                      );
                    },
                    child: AppText.bodyLarge(
                      " رؤية المزيد",
                      color: context.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ).animate().fade(duration: 1000.milliseconds).slideY(begin: 1, end: 0),
                  )
                : const SizedBox(
                    height: 0,
                  ),
          ],
        ),
        widget.categories.isNotEmpty
            ? SizedBox(
                height: 0.02181.sh, //20
              )
            : const SizedBox(
                height: 0,
              ),
        widget.categories.isNotEmpty
            ? SizedBox(
                height: 0.360.sh, //330
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: widget.categories.length,
                    itemBuilder: (context, index) {
                      final realEstate = widget.categories[index];
                      return Padding(
                        padding: REdgeInsets.only(left: 10).w,
                        child: HomeCard(
                          item: widget.categories[index],
                          isSaved: realEstate.isSaved,
                          id: realEstate.id,
                          slug: realEstate.slug,
                          type: realEstate.type,
                          name: realEstate.name,
                          price: realEstate.price,
                          city: realEstate.city,
                          neighborhood: realEstate.neighborhood,
                          url: realEstate.primaryImage?.url,
                          code: realEstate.code,
                        ),
                      );
                    }).animate().fade(duration: 1000.milliseconds).slideX(begin: 1, end: 0),
              )
            : const SizedBox()
      ],
    );
  }
}
