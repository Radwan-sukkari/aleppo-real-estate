import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class SavedSearchShimmer extends StatelessWidget {
  const SavedSearchShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        enabled: true,
        child:ListView.builder(itemCount: 8,
            itemBuilder: (context,builder){
          return         Padding(
            padding: const EdgeInsets.only(bottom: 8,right: 0),
            child: Container(
              width: 343.w,
              height: 120.h,
              decoration: BoxDecoration(
                border: Border.all(width: 2, color: Colors.white),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 120,
                    height: 120.w,
                    decoration:const  BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(12),
                            bottomRight: Radius.circular(12)),
                        color: Colors.white),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom:2 ),
                              child: Container(
                                width: 120,
                                height: 14,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white),
                              ),
                            ),
                            const SizedBox(
                              width: 35,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 7),
                              child: Container(
                                width: 25,
                                height: 25,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 7),
                          child: Container(
                            width: 90,
                            height: 14,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white),
                          ),
                        ), Padding(
                          padding: const EdgeInsets.only(bottom: 7),
                          child: Container(
                            width: 140,
                            height: 14,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white),
                          ),
                        ), Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: Container(
                            width: 120,
                            height: 14,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );

        }
        )
    );
  }
}
