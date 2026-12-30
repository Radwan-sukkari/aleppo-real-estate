import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';
import 'package:real_estate_v2/features/home_page/presentation/widgets/cards/home_card/price_real_estate_home_card.dart';
import 'package:real_estate_v2/features/home_page/presentation/widgets/cards/home_card/saved_sign_home_card.dart';
import 'package:real_estate_v2/features/home_page/presentation/widgets/cards/home_card/type_real_estate_home_card.dart';

import '../../../../../item_details/presentation/pages/estate_details_screen.dart';
import '../../../../../saved/presentation/widgets/add_delete_from_save_home_card.dart';
import 'code_real_estate_home-card.dart';
import 'image_real_estate_home-card.dart';
import 'location_real_estate_home_card.dart';
import 'main_container_home_card.dart';
import 'name_real_estate_home_card.dart';

class HomeCard extends StatefulWidget {
  final item;
  final bool isSaved;
  final int id;
  final String? type;
  final String slug;
  final String? name;
  final int? price;
  final String? city;
  final String? neighborhood;
  final String? url;
  final String ?code;

  const HomeCard(
      {super.key,
      required this.item,
      required this.isSaved,
      required this.id,
      required this.type,
        required this.slug,
      required this.name,
      required this.price,
      required this.city,
      required this.neighborhood,
      required this.url,
      required this.code});

  @override
  State<HomeCard> createState() => _HomeCardState();
}

class _HomeCardState extends State<HomeCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        context.push(context, EstateDetailsScreen(slug: widget.slug,));
      },
      child: MainContainerHomeCard(
        content: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ImageRealEstateHomeCard(
                  url: widget.url,
                ),
                SavedSignHomeCard(
                  content: AddDeleteFromSaveHomeCard(
                    isSaved: widget.isSaved,
                    id: widget.id, isGo: false,
                  ),
                )
              ],
            ),
            Padding(
              padding: REdgeInsets.all(10),
              child: SizedBox(
                height: 0.17202.sh,//155
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TypeRealEstateHomeCard(
                        type: widget.type,
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      NameRealEstateHomeCard(
                        name: widget.name,
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                       CodeRealEstateHomeCard(code: widget.code,),
                      SizedBox(
                        height: 4.h,
                      ),
                      PriceRealEstateHomeCard(
                        price: widget.price,
                      ),
                      SizedBox(height: 6.h),
                      LocationRealEstateHomeCard(
                        city: widget.city,
                        neighborhood: widget.neighborhood,
                      ),
                    ],
                  )
                      .animate()
                      .fade(duration: 1300.milliseconds)
                      .slideY(begin: 1, end: 0),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
