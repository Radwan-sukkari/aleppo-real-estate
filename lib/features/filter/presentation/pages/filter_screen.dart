import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../common/const/enums.dart';
import '../../../../common/util/widgets/app_button.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../common/util/widgets/app_text_field.dart';
import '../../../../core/di/injection.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../manager/filter_bloc.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key, required this.estateType});

  final String estateType;

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final List<String> title = [
    'المنطقة',
    'الطوابق',
  ];

  final List<String> places = [
    "الجميلية",
    "الموكامبو",
    "السريان",
    "الحمدانية",
    "حي الفرقان",
    "حي الشهباء",
    "حي الزهراء",
    "الأنصاري",
    "صلاح الدين",
    "حي السكري",
    "حي المشارقة",
    "حي بستان القصر",
    "حي الكلاسة",
    "حي باب النيرب",
    "حي الميدان",
    "حي الأشرفية",
    "حي الشيخ مقصود",
    "حي الصاخور",
    "حي طريق الباب",
    "حي هنانو",
    "حي مساكن هنانو",
    "حي سليمان الحلبي",
    "حي باب الفرج",
    "حي الجديدة",
    "حي قاضي عسكر",
    "حي الفردوس",
    "حي الشعار",
    "حي جب القبة",
    "حي الكرم",
    "حي العرقوب",
    "حي المحطة",
    "حي تل الزرازير",
    "حي الشيخ سعيد",
    "حي الحيدرية",
    "حي جسر الحج"
  ];

  int screenIndex = 0;
  int selectedIndex = -1;

  String selectedCity = '';

  List<String> tawabek = [];

  List<String> attributes = [];
  List<String> attributesId = [''];

  final TextEditingController searchController = TextEditingController();

  List<String> filteredPlaces = [];

  filterOnPlaces(String query) {
    if (query.isEmpty) {
      filteredPlaces = places;
      setState(() {});
    } else {
      filteredPlaces = places.where((place) => place.contains(query)).toList();
      setState(() {});
    }
  }

  @override
  void initState() {
    filteredPlaces = places;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FilterBloc>(
      create: (context) => getIt<FilterBloc>()..add(FetchAttributesEvent()),
      child: Scaffold(
        backgroundColor: context.onPrimaryColor,
        body: Column(
          children: [
            Container(
              height: .17.sh,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                ),
                color: context.primaryColor,
              ),
              padding: EdgeInsetsDirectional.only(bottom: 30.h, start: 20.w, end: 20.w),
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AppText.headlineLarge(
                        title[screenIndex],
                        color: context.onPrimaryColor,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CircleAvatar(
                        radius: 25.r,
                        backgroundColor: context.onPrimaryColor,
                        child: AppButton.icon(
                          onTap: () {
                            context.pop();
                          },
                          icon: Icons.arrow_forward,
                          contentColor: context.primaryColor,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            screenIndex == 0 ? 10.verticalSpace : const SizedBox.shrink(),
            screenIndex == 0
                ? Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    child: AppCustomTextField(
                      controller: searchController,
                      hint: 'ابحث عن المنطقة',
                      onChanged: (val) => filterOnPlaces(val),
                    ),
                  )
                : const SizedBox.shrink(),
            BlocBuilder<FilterBloc, FilterState>(
              builder: (context, state) {
                switch (state.attributes) {
                  case null:
                  case BlocStatus.loading:
                    return Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 20.w,
                          mainAxisSpacing: 20.h,
                        ),
                        padding: EdgeInsetsDirectional.all(20.w.h),
                        itemCount: 10,
                        itemBuilder: (context, index) => Shimmer.fromColors(
                          highlightColor: context.primaryColor.withValues(alpha: .5),
                          baseColor: Colors.grey.withValues(alpha: .2),
                          child: AppButton.withoutAnimation(
                            buttonType: ButtonContentType.text,
                            title: '',
                            filledColor: context.onPrimaryColor,
                            outlineColor: context.primaryColor,
                            radius: 8.r,
                            onTap: () {},
                            height: 118.h,
                            width: 118.w,
                            textStyle: context.textTheme.headlineSmall!.copyWith(
                              color: context.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  case BlocStatus.success:
                    return (state.attributesModel!.data![0].options == null || state.attributesModel!.data![0].options!.isEmpty) && screenIndex == 1
                        ? Center(
                            child: AppText.bodyLarge('لا يوجد بيانات'),
                          )
                        : Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  GridView.builder(
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 20.w,
                                      mainAxisSpacing: 20.h,
                                    ),
                                    padding: EdgeInsetsDirectional.all(20.w.h),
                                    itemCount: screenIndex == 0 ? filteredPlaces.length : state.attributesModel!.data![0].options!.length,
                                    itemBuilder: (context, index) => AppButton.withoutAnimation(
                                      buttonType: ButtonContentType.text,
                                      title: screenIndex == 0 ? filteredPlaces[index] : state.attributesModel!.data![0].options![index],
                                      filledColor: screenIndex == 1
                                          ? attributes.contains(state.attributesModel!.data![0].options![index])
                                              ? context.primaryColor
                                              : context.onPrimaryColor
                                          : context.onPrimaryColor,
                                      outlineColor: screenIndex == 1
                                          ? attributes.contains(state.attributesModel!.data![0].options![index])
                                              ? context.onPrimaryColor
                                              : context.primaryColor
                                          : context.primaryColor,
                                      radius: 8.r,
                                      onTap: screenIndex == 0
                                          ? () {
                                              if (state.attributesModel!.data![0].options == null || state.attributesModel!.data![0].options!.isEmpty) {
                                                context.push(
                                                    context,
                                                    SearchPage(
                                                      isFromFilter: true,
                                                      neighborhood: filteredPlaces[index],
                                                    ));
                                              } else {
                                                screenIndex = 1;
                                                selectedCity = filteredPlaces[index];
                                                setState(() {});
                                              }
                                            }
                                          : () {
                                              attributes.contains(state.attributesModel!.data![0].options![index].toString())
                                                  ? attributes.remove(state.attributesModel!.data![0].options![index].toString())
                                                  : attributes.add(state.attributesModel!.data![0].options![index].toString());
                                              attributesId[0] = state.attributesModel!.data![0].id.toString();
                                              setState(() {});
                                            },
                                      height: 118.h,
                                      width: 118.w,
                                      textStyle: context.textTheme.headlineSmall!.copyWith(
                                        color: screenIndex == 1
                                            ? !attributes.contains(state.attributesModel!.data![0].options![index])
                                                ? context.primaryColor
                                                : context.onPrimaryColor
                                            : context.primaryColor,
                                      ),
                                    ),
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                  ),
                                  screenIndex == 0
                                      ? (state.attributesModel!.data![0].options == null || state.attributesModel!.data![0].options!.isEmpty)
                                          ? AppButton.withoutAnimation(
                                              onTap: () {
                                                context.push(
                                                    context,
                                                    SearchPage(
                                                      isFromFilter: true,
                                                      neighborhood: selectedCity,
                                                    ));
                                              },
                                              buttonType: ButtonContentType.text,
                                              filledColor: context.primaryColor,
                                              radius: 16.r,
                                              title: 'بحث',
                                              textStyle: context.textTheme.titleMedium!.copyWith(color: context.onPrimaryColor),
                                            )
                                          : const SizedBox.shrink()
                                      : AppButton.withoutAnimation(
                                          onTap: () {
                                            context.push(
                                              context,
                                              SearchPage(
                                                isFromFilter: true,
                                                neighborhood: selectedCity,
                                                attributesIds: attributesId,
                                                attributesValues: attributes,
                                                estateType: widget.estateType,
                                              ),
                                            );
                                          },
                                          buttonType: ButtonContentType.text,
                                          filledColor: context.primaryColor,
                                          radius: 16.r,
                                          title: 'بحث',
                                          textStyle: context.textTheme.titleMedium!.copyWith(color: context.onPrimaryColor),
                                        ),
                                ],
                              ),
                            ),
                          );
                  case BlocStatus.failed:
                    return Center(
                      child: AppText.titleSmall('لا يوجد بيانات حالياً'),
                    );
                  case BlocStatus.init:
                    return const SizedBox();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
