import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../bloc/app_state_bloc.dart';
import '../../../../bloc/bloc_state_data_builder.dart';
import '../../../../core/di/injection.dart';
import '../../../../generated/assets.dart';
import '../../data/models/saved_estates.dart';
import '../manager/saved_estates_bloc.dart';
import '../widgets/saved_search_card.dart';
import '../widgets/second_app_bar.dart';
import '../widgets/shimmer/saved_search_shimmer.dart';

class SavedPage extends StatelessWidget {
  static String name = "saved_page";
  static String path = "saved_page";

  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<SavedEstatesBloc>()..add(GetSavedEstatesEvent()),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Container(
              width: 419.w,
              height: 0.1384.sh,
              decoration: BoxDecoration(
                color: context.colorScheme.primary,
                borderRadius: BorderRadius.only(
                  bottomRight: const Radius.circular(20).r,
                  bottomLeft: const Radius.circular(20).r,
                ),
              ),
            ),
            Padding(
              padding: REdgeInsets.only(top: 60.h, left: 15.w),
              child: Column(
                children: [
                  const SecondAppBar(),
                  SizedBox(
                    height: 27.h,
                  ),
                  BlocSelector<SavedEstatesBloc, SavedEstatesState, BlocStateData<SavedEstatesModel>>(
                    selector: (state) => state.getSavedEstatesState,
                    builder: (context, state) {
                      return BlocStateDataBuilder(
                        onLoading: const Expanded(child: SavedSearchShimmer()),
                        data: state,
                        onSuccess: (data) {
                          final savedEstates = state.data!.data;
                          if (savedEstates.isEmpty) {
                            return Expanded(
                              child: Center(
                                child: SvgPicture.asset(
                                  Assets.imagesSaved,
                                  height: 0.43.sh,
                                ),
                              ),
                            );
                          }
                          return Expanded(
                            child: RefreshIndicator(
                              backgroundColor: context.colorScheme.primary.withValues(alpha: 0.6),
                              color: Colors.white,
                              onRefresh: () async {
                                context.read<SavedEstatesBloc>().add(GetSavedEstatesEvent());
                              },
                              child: Padding(
                                padding: REdgeInsets.only(right: 8.w),
                                child: ListView.builder(
                                  itemCount: savedEstates.length,
                                  itemBuilder: (context, index) {
                                    final saved = savedEstates[index];
                                    return Padding(
                                      padding: REdgeInsets.only(bottom: 8.h),
                                      child: SavedSearchCard(
                                        image: saved.primaryImage?.url,
                                        name: saved.name,
                                        estateNumber: saved.code,
                                        price: saved.price,
                                        savedEstatesModel: state.data,
                                        searchModel: null,
                                        index: index,
                                        fromSave: true,
                                        id: saved.id,
                                        isGo: true,
                                        isSaved: saved.isSaved,
                                        slug: state.data!.data[index].slug,
                                      ).animate().fade(duration: 900.milliseconds).slideX(begin: 1, end: 0),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
