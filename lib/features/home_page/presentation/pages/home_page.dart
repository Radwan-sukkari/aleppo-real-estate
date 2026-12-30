import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import '../../../../bloc/app_state_bloc.dart';
import '../../../../bloc/bloc_state_data_builder.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../core/di/injection.dart';
import '../../../../generated/assets.dart';
import '../../data/models/home_page_model.dart';
import '../home_section.dart';
import '../manager/home_page_bloc/home_bloc.dart';
import '../widgets/container_search.dart';
import '../widgets/home_categor_title_list.dart';
import '../widgets/home_page_app_bar.dart';
import '../widgets/home_page_grid_view.dart';
import '../widgets/shimmer/home_page_shimmer.dart';

class HomePage extends StatefulWidget {
  static String name = "home_page";
  static String path = "/home_page";

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<HomeBloc>()
        ..add(HomePageEvent())
        ..add(GetContactsEvent()),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return RefreshIndicator(
              backgroundColor: context.colorScheme.primary.withValues(alpha: 0.75),
              color: context.colorScheme.onPrimary,
              onRefresh: () async {
                BlocProvider.of<HomeBloc>(context).add(HomePageEvent());
              },
              child: SingleChildScrollView(
                child: SafeArea(
                  child: Padding(
                      padding: REdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const HomePageAppBar(),
                        Padding(
                          padding: REdgeInsets.only(right: 0.0097.sw).w, //40
                          child: AppText.bodyMedium(" سهولة الوصول وسرعة الاختيار", color: context.colorScheme.onPrimaryContainer)
                              .animate()
                              .slideY(begin: -1, end: 0)
                              .fade(duration: 4000.milliseconds)
                              .move(delay: 700.ms, duration: 1500.ms),
                        ),
                        SizedBox(
                          height: 0.013086.sh, //12
                        ),
                        const ContainerSearch(),
                        SizedBox(
                          height: 0.02399.sh, //22
                        ),
                        BlocSelector<HomeBloc, HomeState, BlocStateData<HomePageModel>>(
                          selector: (state) => state.homePageState,
                          builder: (context, state) {
                            return BlocStateDataBuilder(
                                data: state,
                                onLoading: const HomePageShimmer(),
                                onFailed: SizedBox(
                                  height: 0.58.sh,
                                  child: Center(
                                    child: SvgPicture.asset(
                                      Assets.imagesCheckInternet,
                                      height: 0.30.sh,
                                    ),
                                  ),
                                ),
                                onSuccess: (state) {
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      AppText.titleLarge(
                                        " تصفح حسب العقار الذي تحتاجه :",
                                        color: context.colorScheme.surface,
                                      ).animate().fade(duration: 700.milliseconds).slideY(begin: 1, end: 0),
                                      SizedBox(
                                        height: 0.02399.sh, //22
                                      ),
                                      HomePageGridView(
                                        categories: state!.categories,
                                      ),
                                      SizedBox(height: 0.0109.sh), //10
                                      ListView.builder(
                                          itemCount: HomeSection.values.length,
                                          physics: const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemBuilder: (context, index) {
                                            final section = HomeSection.values[index];
                                            return Padding(
                                              padding: REdgeInsets.only(bottom: 0.01744.sh), //16
                                              child: HomeCategoryTitleList(
                                                section: section,
                                                categories: switch (section) {
                                                  HomeSection.newest => state.recentlyAdded,
                                                  HomeSection.investment => state.investmentsEstates,
                                                  HomeSection.urgent => state.urgentEstates,
                                                },
                                              ),
                                            );
                                          })
                                    ],
                                  );
                                });
                          },
                        ),
                      ])),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
