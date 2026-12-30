import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePageShimmerCard extends StatelessWidget {
  const HomePageShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return           Container(
      height: 300,
      width: 190,
      decoration: BoxDecoration(
          border: Border.all(width: 1.5, color: Colors.white),
          borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            width: 190,
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10),
                  topLeft: Radius.circular(10),
                ),
                color: Colors.white),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10, bottom: 12),
            child: Container(
              width: 46,
              height: 19,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10, bottom: 12),
            child: Container(
              width: 100,
              height: 19,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10, bottom: 12),
            child: Container(
              width: 140,
              height: 19,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10, bottom: 12),
            child: Container(
              width: 100,
              height: 19,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white),
            ),
          )
        ],
      ),
    );

  }
}
