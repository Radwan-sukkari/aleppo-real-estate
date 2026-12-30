import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class PhotoSavedCard extends StatelessWidget {
  final String? image;

  const PhotoSavedCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomRight: const Radius.circular(10).r,
        topRight: const Radius.circular(10).r,
      ),
      child: CachedNetworkImage(
        imageUrl: image ?? "",
        width: 0.3069.sw,
        //128
        height: 0.1452.sh,
        //127
        fit: BoxFit.cover,
        placeholder: (context, url) => Center(
            child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: 130.w,
            height: 130.h,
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
      ),
    );
  }
}
