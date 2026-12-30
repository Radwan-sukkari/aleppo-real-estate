import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/util/widgets/app_image.dart';
import '../../data/models/estate_details_model.dart';

class ImagesGrid extends StatefulWidget {
  const ImagesGrid({super.key, required this.estateDetailsModel});

  final EstateDetailsModel estateDetailsModel;

  @override
  State<ImagesGrid> createState() => _ImagesGridState();
}

class _ImagesGridState extends State<ImagesGrid> {

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h * (widget.estateDetailsModel.data!.images!.length / 3 + 1),
      child: GridView.builder(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
        itemCount: widget.estateDetailsModel.data!.images!.length,
        shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 11.w,
            mainAxisSpacing: 32.h
          ),
          itemBuilder: (context, index) => GestureDetector(
            onTap: (){
              selectedIndex = index;
              setState(() {});
              showDialog(context: context, builder: (context) => ImageDialog(selectedIndex: selectedIndex, estateDetailsModel: widget.estateDetailsModel,));
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: context.primaryColor),
              ),
              padding: EdgeInsetsDirectional.all(10.w.h),
              height: 115.h, width: 112.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AppImage.network(widget.estateDetailsModel.data!.images![index].url!, fit: BoxFit.fill,),
              ),
            ),
          ),
      ),
    );
  }
}
class ImageDialog extends StatefulWidget {
  const ImageDialog({super.key, required this.selectedIndex, required this.estateDetailsModel});

  final int selectedIndex;
  final EstateDetailsModel estateDetailsModel;

  @override
  State<ImageDialog> createState() => _ImageDialogState();
}

class _ImageDialogState extends State<ImageDialog> {

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 300.h,
            width: 300.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Center(
              child: AppImage.network(
                widget.estateDetailsModel.data!.images![selectedIndex].url!,
                height: 280,
                width: double.infinity,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              selectedIndex == 0 ? const SizedBox.shrink() : IconButton(onPressed: (){
                setState(() {
                  selectedIndex--;
                });
              }, icon: const Icon(Icons.arrow_back_ios, color: Colors.black,)),
              selectedIndex == widget.estateDetailsModel.data!.images!.length - 1 ? const SizedBox.shrink() : IconButton(onPressed: (){
                setState(() {
                  selectedIndex++;
                });
              }, icon: const Icon(Icons.arrow_forward_ios, color: Colors.black,)),

            ],
          ),
        ],
      );
  }
}
