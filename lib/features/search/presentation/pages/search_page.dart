import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';
import '../../../../core/di/injection.dart';
import '../../../../generated/assets.dart';
import '../../../home_page/presentation/pages/home_page.dart';
import '../../../saved/presentation/widgets/saved_search_card.dart';
import '../../../saved/presentation/widgets/shimmer/saved_search_shimmer.dart';
import '../../data/models/search_model.dart';
import '../manager/search_bloc/search_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchPage extends StatefulWidget {
  static String name = "search_page";
  static String path = "search_page";

  const SearchPage({
    super.key,
    this.attributesIds,
    this.attributesValues,
    this.IS,
    this.neighborhood,
    required this.isFromFilter,
  });

  final String? IS;
  final String? neighborhood;
  final List<String>? attributesValues;
  final List<String>? attributesIds;
  final bool isFromFilter;

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const _pageSize = 8;
  late final SearchBloc _searchBloc;
  final PagingController<int, Estate> _pagingController = PagingController(firstPageKey: 1);
  String _searchQuery = '';
  Timer? _debounce;
  bool _showInitialMessage = true; // For showing initial text

  @override
  void initState() {
    super.initState();
    _searchBloc = getIt<SearchBloc>();
    widget.isFromFilter ? _searchQuery = widget.neighborhood! : _searchQuery = '';
    if (widget.isFromFilter) {
      _searchBloc.add(
        EstatesSearchEvent(
          area: widget.isFromFilter ? widget.neighborhood! : _searchQuery,
          page: 1,
          perPage: _pageSize,
          IS: widget.IS,
          attributesValues: widget.attributesValues,
          attributesIds: widget.attributesIds,
        ),
      );
    }
    _pagingController.addPageRequestListener((pageKey) {
      if (!_showInitialMessage) {
        _loadMoreData(pageKey);
      }
    });
  }

  Future<void> _loadMoreData(int pageKey) async {
    _searchBloc.add(
      EstatesSearchEvent(
        area: widget.isFromFilter ? widget.neighborhood! : _searchQuery,
        page: pageKey,
        perPage: _pageSize,
        IS: widget.IS,
        attributesValues: widget.attributesValues,
        attributesIds: widget.attributesIds,
      ),
    );
  }

  void _onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (value.trim().isNotEmpty) {
        setState(() {
          _showInitialMessage = false;
          _searchQuery = value.trim();
        });
        _pagingController.refresh();
      }
    });
  }

  @override
  void dispose() {
    _pagingController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _searchBloc,
      child: BlocListener<SearchBloc, SearchState>(
        listener: (context, state) {
          if (state.searchState.isSuccess) {
            final newItems = state.searchState.data?.estates ?? [];
            final isLastPage = newItems.length < _pageSize;
            if (isLastPage) {
              _pagingController.appendLastPage(newItems);
            } else {
              final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
              _pagingController.appendPage(newItems, nextPageKey);
            }
          } else if (state.searchState.isFailed) {
            _pagingController.error = state.searchState.isFailed ?? 'Error loading data';
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: REdgeInsets.all(13.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          onChanged: _onSearchChanged,
                          decoration: InputDecoration(
                              contentPadding: REdgeInsets.symmetric(
                                vertical: 8.h,
                                horizontal: 12.w,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: context.colorScheme.onSurface,
                                  width: 1.2,
                                ),
                                borderRadius: BorderRadius.circular(8.0).r,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: context.colorScheme.onSurface,
                                  width: 1.2,
                                ),
                                borderRadius: BorderRadius.circular(8.0).r,
                              ),
                              hintText: 'ابحث عن منطقة العقار المناسبة لك',
                              hintStyle: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      GestureDetector(
                        onTap: () {
                          widget.isFromFilter ? context.pushAndRemove(context, HomePage()) : context.pop();
                        },
                        child: Container(
                          height: 40.h,
                          width: 40.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25).r,
                            border: Border.all(
                              width: 0.2,
                              color: context.colorScheme.primary,
                            ),
                            color: Colors.white,
                          ),
                          child: Icon(
                            Icons.arrow_forward,
                            color: context.colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: widget.isFromFilter == false
                        ? _showInitialMessage
                            ? Center(
                                child: SvgPicture.asset(
                                Assets.imagesStartSearch,
                                // Replace with your actual SVG asset path
                                height: 0.38.sh, // Adjust the size as needed
                              ))
                            : PagedListView<int, Estate>(
                                pagingController: _pagingController,
                                builderDelegate: PagedChildBuilderDelegate<Estate>(
                                  itemBuilder: (context, item, index) {
                                    return Padding(
                                      padding: REdgeInsets.only(bottom: 16.h),
                                      child: SavedSearchCard(
                                        image: item.primaryImage?.url,
                                        name: item.name,
                                        estateNumber: item.code,
                                        price: item.price,
                                        id: item.id!,
                                        fromSave: false,
                                        savedEstatesModel: null,
                                        searchModel: item,
                                        index: index,
                                        slug: item.slug!,
                                        isGo: false,
                                        isSaved: item.isSaved!,
                                      ),
                                    );
                                  },
                                  firstPageProgressIndicatorBuilder: (_) => SizedBox(
                                    height: 900.h,
                                    child: const SavedSearchShimmer(),
                                  ),
                                  newPageProgressIndicatorBuilder: (_) => const Center(child: CircularProgressIndicator()),
                                  noItemsFoundIndicatorBuilder: (_) => Center(
                                      child: SvgPicture.asset(
                                    Assets.imagesNoResult,
                                    // Replace with your actual SVG asset path
                                    height: 0.38.sh, // Adjust the size as needed
                                  )),
                                  noMoreItemsIndicatorBuilder: (_) => Center(
                                    child: Text(
                                      'لا توجد المزيد من النتائج',
                                      style: context.textTheme.bodyLarge?.copyWith(
                                        color: context.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                        : PagedListView<int, Estate>(
                            pagingController: _pagingController,
                            builderDelegate: PagedChildBuilderDelegate<Estate>(
                              itemBuilder: (context, item, index) {
                                return Padding(
                                  padding: REdgeInsets.only(bottom: 16.h),
                                  child: SavedSearchCard(
                                    image: item.primaryImage?.url,
                                    name: item.name,
                                    estateNumber: item.code,
                                    price: item.price,
                                    id: item.id!,
                                    fromSave: false,
                                    savedEstatesModel: null,
                                    searchModel: item,
                                    index: index,
                                    slug: item.slug!,
                                    isGo: false,
                                    isSaved: item.isSaved!,
                                  ),
                                );
                              },
                              firstPageProgressIndicatorBuilder: (_) => SizedBox(
                                height: 900.h,
                                child: const SavedSearchShimmer(),
                              ),
                              newPageProgressIndicatorBuilder: (_) => const Center(child: CircularProgressIndicator()),
                              noItemsFoundIndicatorBuilder: (_) => Center(
                                  child: SvgPicture.asset(
                                Assets.imagesNoResult,
                                // Replace with your actual SVG asset path
                                height: 0.38.sh, // Adjust the size as needed
                              )),
                              noMoreItemsIndicatorBuilder: (_) => Center(
                                child: Text(
                                  'لا توجد المزيد من النتائج',
                                  style: context.textTheme.bodyLarge?.copyWith(
                                    color: context.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

