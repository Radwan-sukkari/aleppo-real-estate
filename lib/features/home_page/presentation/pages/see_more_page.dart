import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../core/di/injection.dart';
import '../../data/models/see_more_model.dart';
import '../manager/home_page_bloc/home_bloc.dart';
import '../widgets/cards/home_card/home_card.dart';
import '../widgets/home_page_app_bar.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../widgets/shimmer/see_more_shimmer.dart';

class SeeMorePage extends StatefulWidget {
  final String category;
  final String title;

  static String name = "see_more_page";
  static String path = "see_more_page";

  const SeeMorePage({super.key, required this.category, required this.title});

  @override
  _SeeMorePageState createState() => _SeeMorePageState();
}

class _SeeMorePageState extends State<SeeMorePage> {
  static const _pageSize = 8;
  late final HomeBloc _homeBloc;
  final PagingController<int, Estate> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _homeBloc = getIt<HomeBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _loadMoreData(pageKey);
    });
  }

  Future<void> _loadMoreData(int pageKey) async {
    _homeBloc.add(SeeMoreEvent(
        category: widget.category, page: pageKey, perPage: _pageSize));
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _homeBloc,
      child: BlocListener<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state.seeMoreState.isSuccess) {
            final newItems = state.seeMoreState.data?.estates ?? [];
            final isLastPage = newItems.length < _pageSize;
            if (isLastPage) {
              _pagingController.appendLastPage(newItems);
            } else {
              final nextPageKey = _pagingController.nextPageKey ?? 1;
              _pagingController.appendPage(newItems, nextPageKey + 1);
            }
          } else if (state.seeMoreState.isFailed) {
            _pagingController.error =
                state.seeMoreState.isInit ?? 'Error loading data';
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: HomePageAppBar(),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: REdgeInsets.only(right: 40).w,
                  child: Text(
                    " سهولة الوصول وسرعة الاختيار",
                    style: context.textTheme.bodyMedium!.copyWith(
                        color: context.colorScheme.onPrimaryContainer),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: AppText.titleLarge(
                  " ${widget.title}",
                    color: context.colorScheme.surface

                ),
              ),
              SizedBox(height: 5.h),
              Expanded(
                child: PagedGridView<int, Estate>(
                  pagingController: _pagingController,
                  padding: const EdgeInsets.all(12),
                  gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.0,
                    crossAxisSpacing: 12.0,
                    childAspectRatio: 0.59.h,
                  ),
                  builderDelegate: PagedChildBuilderDelegate<Estate>(
                    itemBuilder: (context, item, index) => HomeCard(
                      item: item,
                      isSaved: item.isSaved,
                      slug: item.slug,
                      id: item.id,
                      type: item.type,
                      name: item.name,
                      price: item.price,
                      city: item.city,
                      neighborhood: item.neighborhood,
                      url: item.primaryImage!.url,
                      code: item.code,
                    ),
                    newPageErrorIndicatorBuilder: (_) => const SizedBox(),
                    firstPageProgressIndicatorBuilder: (_) => SizedBox(
                      height: 1300.h,
                      child: const Align(
                          alignment: Alignment.topRight,
                          child: SeeMoreShimmer()),
                    ),
                    newPageProgressIndicatorBuilder: (_) => const Align(
                        alignment: Alignment.topRight,
                        child: Center(child: CircularProgressIndicator())),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
