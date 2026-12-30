import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import '../../../../common/const/app_consts.dart';
import '../../../../common/const/enums.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../../common/util/widgets/app_image.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../core/di/injection.dart';
import '../../../home_page/data/models/get_contact_info.dart';
import '../../domain/use_cases/get_estate_details_use_case.dart';
import '../manager/estate_details_bloc.dart';
import '../widgets/atributs_grid.dart';
import '../widgets/connection_details.dart';
import '../widgets/images_grid.dart';
import '../widgets/shimmer/item_detail_shimmer.dart';

class EstateDetailsScreen extends StatefulWidget {
  const EstateDetailsScreen({super.key, required this.slug});

  final String slug;

  @override
  State<EstateDetailsScreen> createState() => _EstateDetailsScreenState();
}

class _EstateDetailsScreenState extends State<EstateDetailsScreen> {
  bool isPressed = false;

  GetContactInfo? contactInfo;

  @override
  void initState() {
    contactInfo = getContactInfoFromJson(json.decode(SharedPreferencesHelper.getData<String>(key: AppKeys.contacts)!));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<EstateDetailsBloc>(
      create: (context) => getIt<EstateDetailsBloc>()..add(FetchEstateDetailsEvent(params: EstateDetailsParams(slug: widget.slug))),
      child: Scaffold(
        backgroundColor: context.onPrimaryColor,
        body: BlocBuilder<EstateDetailsBloc, EstateDetailsState>(
          builder: (context, state) {
            switch (state.estateDetailsStatus) {
              case null:
                return Center(
                  child: AppText.headlineMedium('حدث خطا ما الرجاء المحاولة لاحقا'),
                );
              case BlocStatus.loading:
                return const ItemDetailShimmer();
              case BlocStatus.success:
                var data = state.estateDetailsModel!.data!;
                return Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(color: context.onPrimaryColor, boxShadow: const [
                              BoxShadow(
                                blurRadius: 5,
                                color: Colors.grey,
                                offset: Offset(0, 2),
                              ),
                            ]),
                            child: AppImage.network(
                              data.primaryImage?.url ?? '',
                              height: .4.sh,
                              fit: BoxFit.fill,
                            ),
                          ),
                          32.verticalSpace,
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: Container(
                              width: 96.w,
                              height: 36.h,
                              padding: const EdgeInsetsDirectional.symmetric(horizontal: 5, vertical: 3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(19.r),
                                color: const Color(0xffD1E7DD),
                              ),
                              child: Center(
                                child: AppText.labelMedium(
                                  data.type!,
                                  color: context.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          12.verticalSpace,
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: Row(
                              children: [
                                AppText.titleLarge(
                                  'رقم العقار:',
                                  color: context.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                AppText.titleLarge(
                                  state.estateDetailsModel!.data!.code!,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ],
                            ),
                          ),
                          8.verticalSpace,
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: Row(
                              children: [
                                Expanded(
                                  child: AppText.labelLarge(
                                    data.name!,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                10.horizontalSpace,
                                AppText.bodyMedium(
                                  '${data.price} ',
                                  color: context.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                AppText.bodyMedium(
                                  'ليرة سورية',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ],
                            ),
                          ),
                          10.verticalSpace,
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.my_location,
                                  color: const Color(0xff010B38).withValues(alpha: .6),
                                ),
                                10.horizontalSpace,
                                AppText.titleSmall(
                                  '${state.estateDetailsModel!.data!.city ?? ''} - ${state.estateDetailsModel!.data!.neighborhood ?? ''}',
                                  color: const Color(0xff010B38).withValues(alpha: .6),
                                ),
                              ],
                            ),
                          ),
                          28.verticalSpace,
                          state.estateDetailsModel!.data!.attributes == null || state.estateDetailsModel!.data!.attributes!.isEmpty
                              ? const SizedBox.shrink()
                              : AtributsGrid(
                                  estateDetailsModel: state.estateDetailsModel!,
                                  isAttributes: true,
                                ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: AppText.titleLarge(
                              'نبذة عن العقار',
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          8.verticalSpace,
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: AppText.bodyLarge(
                              data.description!,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          28.verticalSpace,
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: AppText.labelLarge(
                              'مواصفات العقار',
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          8.verticalSpace,
                          state.estateDetailsModel!.data!.filters == null || state.estateDetailsModel!.data!.filters!.isEmpty
                              ? const SizedBox.shrink()
                              : AtributsGrid(
                                  estateDetailsModel: state.estateDetailsModel!,
                                  isAttributes: false,
                                ),
                          data.images!.isEmpty ? const SizedBox.shrink() : 28.verticalSpace,
                          data.images!.isEmpty
                              ? const SizedBox.shrink()
                              : Padding(
                                  padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                                  child: AppText.labelLarge(
                                    'الصور',
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                          data.images!.isEmpty
                              ? const SizedBox.shrink()
                              : ImagesGrid(
                                  estateDetailsModel: state.estateDetailsModel!,
                                ),
                          30.verticalSpace,
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isPressed = !isPressed;
                          });
                        },
                        child: AnimatedContainer(
                          duration: 400.milliseconds,
                          height: isPressed ? 150.h : 53.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xff29ABE2),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8.r),
                              topRight: Radius.circular(8.r),
                            ),
                          ),
                          child: isPressed
                              ? ConnectionDetails(data: contactInfo!,)
                              : Center(
                                  child: AppText.titleLarge(
                                    'تواصل معنا',
                                    color: context.onPrimaryColor,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                );
              case BlocStatus.failed:
                return Center(
                  child: AppText.headlineMedium('حدث خطا ما الرجاء المحاولة لاحقا'),
                );
              case BlocStatus.init:
                return Center(
                  child: CircularProgressIndicator(
                    color: context.primaryColor,
                  ),
                );
            }
          },
        ),
      ),
    );
  }
}
