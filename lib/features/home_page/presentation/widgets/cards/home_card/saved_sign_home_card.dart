import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SavedSignHomeCard extends StatelessWidget {
  final Widget content;
  const SavedSignHomeCard({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return   Positioned(
        top: 10.h, // Adjust as needed
        left: 10.w,
        child: Container(
        height: 30.h,
        width: 30.w,
        decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40).r,
    color: Colors.white,
    ),
    child:content));
  }
}
