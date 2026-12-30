
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';
import 'package:real_estate_v2/features/saved/presentation/widgets/photo_saved_card.dart';

import '../../../item_details/presentation/pages/estate_details_screen.dart';
import '../../../search/data/models/search_model.dart';
import '../../data/models/saved_estates.dart';
import 'colum_savd_card.dart';

class SavedSearchCard extends StatelessWidget {
  final String? image;
  final String? name;
  final String? estateNumber;
  final int? price;
  final int id;
  final String slug;
  final bool isGo;
  final bool isSaved;
  final Estate? searchModel;
  final SavedEstatesModel? savedEstatesModel;

  final bool fromSave;
  final int index;

  const SavedSearchCard({
    super.key,
    required this.image,
    required this.name,
    required this.estateNumber,
    required this.price,
    required this.id,
    required this.slug,
    required this.isGo,
    required this.isSaved,
    this.searchModel,
    this.savedEstatesModel,
    required this.fromSave,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(
            context,
            EstateDetailsScreen(
              slug: slug,
            ));
      },
      child: Container(
          width: 0.86.sw, //355
          height: 0.1444.sh, //132
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), border: Border.all(width: 1.5, color: context.colorScheme.onSurface)),
          child: Row(
            children: [
              PhotoSavedCard(
                image: image,
              ),
              SizedBox(
                width: 15.w,
              ),
              ColumSavedCard(
                name: name,
                price: price,
                estateNumber: estateNumber,
                id: id,
                fromSave: fromSave,
                savedEstatesModel: savedEstatesModel,
                searchModel: searchModel,
                index: index,
                isGo: isGo, isSaved: isSaved,
              ),
              SizedBox(
                width: 15.w,
              ),
            ],
          )),
    );
  }
}
