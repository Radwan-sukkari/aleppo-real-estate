import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/util/widgets/app_image.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../data/models/estate_details_model.dart';

class AtributsGrid extends StatelessWidget {
  const AtributsGrid({super.key, required this.estateDetailsModel, required this.isAttributes});

  final EstateDetailsModel estateDetailsModel;

  final bool isAttributes;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: isAttributes ? 29.h * (estateDetailsModel.data!.attributes!.length / 3 + 1) : 70.h * (estateDetailsModel.data!.filters!.length / 3 + 1),
      child: GridView.builder(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 7.h, childAspectRatio: isAttributes ? 4.5 : 1.5),
        itemCount: isAttributes ? estateDetailsModel.data!.attributes!.length : estateDetailsModel.data!.filters!.length,
        itemBuilder: (context, index) => isAttributes ? Row(
          children: [
            CircleAvatar(
              radius: 25.r,
              backgroundColor: const Color(0xffD1E7DD),
              child: estateDetailsModel.data!.attributes![index].image == null
                  ? const SizedBox.shrink()
                  : AppImage.network(
                      estateDetailsModel.data!.attributes![index].image!.url!,
                    ),
            ),
            AppText.labelMedium(
                '${estateDetailsModel.data!.attributes![index].name!} - ${estateDetailsModel.data!.attributes![index].value!}',
            ),
          ],
        ) : Column(
          children: [
            CircleAvatar(
              radius: 25.r,
              backgroundColor: const Color(0xffD1E7DD),
              child: estateDetailsModel.data!.filters![index].image == null
                  ? const SizedBox.shrink()
                  : AppImage.network(
                estateDetailsModel.data!.filters![index].image!.isEmpty ? '' : estateDetailsModel.data!.filters![index].image![0],
              ),
            ),
            AppText.labelMedium(
              estateDetailsModel.data!.filters![index].name ?? '',
            ),
          ],
        ),
      ),
    );
  }
}
