import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class HomePageCardImage extends StatelessWidget {
  final List list;
  final String ?url;
  const HomePageCardImage({super.key, required this.list, required this.url});

  @override
  Widget build(BuildContext context) {
    return              ClipRRect(
      borderRadius: BorderRadius.only(
          topRight: const Radius.circular(10).r,
          topLeft: const Radius.circular(10))
          .r,
      child:list.isNotEmpty
          ? CachedNetworkImage(
        imageUrl: url!,
        width: double.infinity,
        height: 140.h,
        fit: BoxFit.cover,
        placeholder: (context, url) => Center(
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                width: double.infinity,
                height: 140.h,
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
