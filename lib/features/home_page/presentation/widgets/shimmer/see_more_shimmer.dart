import 'package:flutter/material.dart';
import 'package:real_estate_v2/features/home_page/presentation/widgets/shimmer/widget/home_page_shimmer_card.dart';
import 'package:shimmer/shimmer.dart';


class SeeMoreShimmer extends StatelessWidget {
  const SeeMoreShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Align(
              alignment: Alignment.topRight,
              child: Container(width: 120, height:23,decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white
              ),),
            ),
          ), GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.56,
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              return const HomePageShimmerCard();
            },
          ),
        ],
      ),
    );
  }
}
