import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/features/home_page/presentation/widgets/shimmer/widget/home_page_shimmer_card.dart';
import 'package:shimmer/shimmer.dart';

class HomePageShimmer extends StatelessWidget {
  const HomePageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 1,
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: 9,
            itemBuilder: (context, index) {
              return Container(
                width: 116,
                height: 116,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
              );
            },
          ),
        const   SizedBox(
            height: 16,
          ),
          Padding(
            padding: REdgeInsets.only(bottom: 12),
            child: Align(
              alignment: Alignment.topRight,
              child: Container(
                width: 110,
                height: 23,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white),
              ),
            ),
          ),
          SizedBox(
            height: 310,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, builder) {
                  return const Padding(
                    padding: EdgeInsets.only(left: 12),
                    child: HomePageShimmerCard(),
                  );
                }),
          ),
        const   SizedBox(
            height: 16,
          ),
          Padding(
            padding: REdgeInsets.only(bottom: 12),
            child: Align(
              alignment: Alignment.topRight,
              child: Container(
                width: 110,
                height: 23,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white),
              ),
            ),
          ),
          SizedBox(
            height: 310,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, builder) {
                  return const Padding(
                    padding: EdgeInsets.only(left: 12),
                    child: HomePageShimmerCard(),
                  );
                }),
          ),

        ],
      ),
    );
  }
}
