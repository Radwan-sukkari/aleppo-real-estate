import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/features/saved/presentation/widgets/price_estate_saved_card.dart';

import '../../../../common/util/widgets/app_text.dart';
import '../../../search/data/models/search_model.dart';
import '../../data/models/saved_estates.dart';
import 'add_delete_from_save_home_card.dart';
import 'estate_number_saved_card.dart';
import 'name_estate_saved_card.dart';

class ColumSavedCard extends StatelessWidget {
  final String? name;
  final String? estateNumber;
  final int? price;
  final int id;
  final bool isGo;
  final bool isSaved;
  final Estate? searchModel;
  final SavedEstatesModel? savedEstatesModel;

  final int index;

  final bool fromSave;

  const ColumSavedCard({
    super.key,
    required this.name,
    required this.estateNumber,
    required this.price,
    required this.id,
    required this.isGo,
    required this.isSaved,
    this.searchModel,
    this.savedEstatesModel,
    required this.fromSave,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.only(top: 10.h, bottom: 10.h),
      child: SingleChildScrollView(
        child: SizedBox(
          width: 0.5339.sw, //220
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 0.54611.sw, //225
                child: Row(
                  children: [
                    NameEstateSavedCard(
                      name: name,
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(border: Border.all(color: context.colorScheme.primary, width: 0.5), borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: AddDeleteFromSaveHomeCard(
                          isSaved: isSaved,
                          id: id,
                          isGo: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              EstateNumberSavedCard(
                estateNumber: estateNumber,
              ),
              const SizedBox(
                height: 4,
              ),
              if (!fromSave) ...{
                searchModel!.attributes == null || searchModel!.attributes!.isEmpty || searchModel!.attributes!.length < 4
                    ? const SizedBox.shrink()
                    : AppText.bodyMedium(
                        "${searchModel!.attributes![3].name!}: ${searchModel!.attributes![3].value ?? '--'}",
                        color: const Color(0xff7C8091),
                        fontWeight: FontWeight.w600,
                      )
              } else ...{
                savedEstatesModel!.data[index].attributes == null || savedEstatesModel!.data[index].attributes!.isEmpty || savedEstatesModel!.data[index].attributes!.length < 4
                    ? const SizedBox.shrink()
                    : AppText.bodyMedium(
                        "${savedEstatesModel!.data[index].attributes![3].name!}: ${savedEstatesModel!.data[index].attributes![3].value ?? '--'}",
                        color: const Color(0xff7C8091),
                        fontWeight: FontWeight.w600,
                      )
              },
              const SizedBox(height: 4),
              PriceEstateSavedCard(
                price: price,
              ),
            ],
          ).animate().fade(duration: 1000.milliseconds).slideY(begin: 1, end: 0),
        ),
      ),
    );
  }
}
