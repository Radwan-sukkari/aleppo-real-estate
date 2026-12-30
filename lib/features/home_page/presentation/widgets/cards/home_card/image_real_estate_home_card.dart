import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ImageRealEstateHomeCard extends StatelessWidget {
  final String? url;

  const ImageRealEstateHomeCard({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(topRight: const Radius.circular(10).r, topLeft: const Radius.circular(10)).r,
      child: url != null
          ? CachedNetworkImage(
              imageUrl: url!,
              width: double.infinity,
              height: 0.16.sh,
              //140
              fit: BoxFit.cover,
              placeholder: (context, url) => Center(
                  child: Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  width: double.infinity,
                  height: 01526.sh, //140
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomRight: const Radius.circular(10).r,
                        topRight: const Radius.circular(10).r,
                      )),
                ),
              )),
              errorWidget: (context, url, error) => const Icon(
                Icons.error,
                color: Colors.red,
              ),
            )
          : Image.asset(
              "assets/images/1.png",
              width: double.infinity,
              height: 140.h,
              fit: BoxFit.cover,
            ),
    );
  }
}
