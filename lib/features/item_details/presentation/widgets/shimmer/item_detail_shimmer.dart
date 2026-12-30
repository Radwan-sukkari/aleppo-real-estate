import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ItemDetailShimmer extends StatelessWidget {
  const ItemDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 0.4154.sh,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 0.23021.sw,
                          height: 0.039.sh,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 0.0130.sh,
                        ),
                        Container(
                          width: 0.35011.sw,
                          height: 0.02071.sh,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 0.0130.sh,
                        ),
                        Row(
                          children: [
                            Container(
                              width: 0.43884.sw,
                              height: 0.026.sh,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            const Spacer(),
                            Container(
                              width: 0.2685.sw,
                              height: 0.018.sh,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 0.0130.sh,
                        ),
                        Container(
                          width: 152.w,
                          height: 22.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 0.0190.sh,
                        ),
                        Row(
                          children: [
                            Container(
                              width: 32.w,
                              height: 32.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            Container(
                              width: 50.w,
                              height: 18.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 40.w,
                            ),
                            ////////////
                            Container(
                              width: 32.w,
                              height: 32.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            Container(
                              width: 50.w,
                              height: 18.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 40.w,
                            ),
                            ////////////
                            Container(
                              width: 32.w,
                              height: 32.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            Container(
                              width: 50.w,
                              height: 18.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            ////////////
                          ],
                        ),
                        SizedBox(
                          height: 0.0190.sh,
                        ),
                        Container(
                          width: 120.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 0.0190.sh,
                        ),
                        Container(
                          width: 358.w,
                          height: 38.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 0.0190.sh,
                        ),
                        Container(
                          width: 120.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 0.0190.sh,
                        ),
                        Row(
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 44.w,
                                  height: 44.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(25),
                                      color: Colors.white),
                                ),
                                SizedBox(
                                  height: 3.h,
                                ),
                                Container(
                                  width: 52.w,
                                  height: 12.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.white),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: 28.w,
                            ),
                            Column(
                              children: [
                                Container(
                                  width: 44.w,
                                  height: 44.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(25),
                                      color: Colors.white),
                                ),
                                SizedBox(
                                  height: 3.h,
                                ),
                                Container(
                                  width: 52.w,
                                  height: 12.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.white),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: 28.w,
                            ),
                            Column(
                              children: [
                                Container(
                                  width: 44.w,
                                  height: 44.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(25),
                                      color: Colors.white),
                                ),
                                SizedBox(
                                  height: 3.h,
                                ),
                                Container(
                                  width: 52.w,
                                  height: 12.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.white),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: 28.w,
                            ),
                            Column(
                              children: [
                                Container(
                                  width: 44.w,
                                  height: 44.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(25),
                                      color: Colors.white),
                                ),
                                SizedBox(
                                  height: 3.h,
                                ),
                                Container(
                                  width: 52.w,
                                  height: 12.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.white),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 0.0190.sh,
                        ),
                        Row(
                          children: [
                            Container(
                              width: 0.20.sw,
                              height: 0.026.sh,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                            const Spacer(),
                            Container(
                              width: 0.2685.sw,
                              height: 0.018.sh,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16,),
                        Row(
                          children: [
                            Container(
                              height: 112.w,
                              width: 112.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
            color: Colors.white
                              ),
                            ),
                            SizedBox(width: 10.w,),

                            Container(
                              height: 112.w,
                              width: 112.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.white
                              ),
                            ),
                            SizedBox(width: 10.w,),
                            Container(
                              height: 112.w,
                              width: 112.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.white
                              ),
                            ),
                            SizedBox(width: 10.w,),

                          ],
                        ),
                        const SizedBox(height: 16,),
                        Row(
                          children: [
                            Container(
                              height: 112.w,
                              width: 112.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.white
                              ),
                            ),
                            SizedBox(width: 10.w,),

                            Container(
                              height: 112.w,
                              width: 112.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.white
                              ),
                            ),
                            SizedBox(width: 10.w,),
                            Container(
                              height: 112.w,
                              width: 112.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.white
                              ),
                            ),
                            SizedBox(width: 10.w,),

                          ],
                        ),
                        const SizedBox(height: 16,),



                      ],
                    ),
                  ),
                )
              ],
            ),
          )),
    );
  }
}
