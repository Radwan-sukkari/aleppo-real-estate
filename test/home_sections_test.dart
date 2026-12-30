import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_v2/common/const/failure.dart';
import 'package:real_estate_v2/common/const/typedef.dart';
import 'package:real_estate_v2/core/di/injection.dart';
import 'package:real_estate_v2/features/home_page/data/models/home_page_model.dart';
import 'package:real_estate_v2/features/home_page/data/models/see_more_model.dart' show SeeMoreModel;
import 'package:real_estate_v2/features/home_page/domain/repositories/home_page_repo.dart';
import 'package:real_estate_v2/features/home_page/domain/use_cases/get_contact_info_use_case.dart';
import 'package:real_estate_v2/features/home_page/domain/use_cases/home_page_use_case.dart';
import 'package:real_estate_v2/features/home_page/domain/use_cases/see_more_use_case.dart';
import 'package:real_estate_v2/features/home_page/presentation/home_section.dart';
import 'package:real_estate_v2/features/home_page/presentation/manager/home_page_bloc/home_bloc.dart';
import 'package:real_estate_v2/features/home_page/presentation/pages/see_more_page.dart';
import 'package:real_estate_v2/features/home_page/presentation/widgets/home_categor_title_list.dart';
import 'package:real_estate_v2/features/saved/domain/repositories/saved_estates.dart';
import 'package:real_estate_v2/features/saved/domain/use_cases/add_estate_to_saves_use_case.dart';
import 'package:real_estate_v2/features/saved/domain/use_cases/delete_saved_estate_use_case.dart';
import 'package:real_estate_v2/features/saved/domain/use_cases/get_saved_estates_use_case.dart';
import 'package:real_estate_v2/features/saved/presentation/manager/saved_estates_bloc.dart';

import 'support/test_app.dart';

/// Remembers which list was asked for.
class _FakeHomeRepo extends Fake implements HomePageRepo {
  final categories = <String>[];

  @override
  DataResponse<SeeMoreModel> seeMore(SeeMoreParams params) async {
    categories.add(params.category);
    return const Left(ServerFailure(message: 'offline'));
  }
}

class _FakeSavedRepo extends Fake implements SavedEstatesRepo {}

void main() {
  late _FakeHomeRepo server;

  setUp(() {
    server = _FakeHomeRepo();
    final saved = _FakeSavedRepo();
    getIt.registerFactory(() => HomeBloc(
          HomePageUseCase(homePageRepo: server),
          SeeMoreUseCase(homePageRepo: server),
          GetContactInfoUseCase(homePageRepo: server),
        ));
    getIt.registerFactory(() => SavedEstatesBloc(
          GetSavesEstatesUseCase(savedEstatesRepo: saved),
          DeleteSavedEstateUseCase(savedEstatesRepo: saved),
          AddEstateToSavedUseCase(savedEstatesRepo: saved),
        ));
  });
  tearDown(getIt.reset);

  const lists = {
    HomeSection.newest: ('المضافة حديثا', 'newest'),
    HomeSection.investment: ('للاستثمار', 'investment'),
    HomeSection.urgent: ('للبيع العاجل', 'urgent'),
  };

  for (final MapEntry(key: section, value: (title, category)) in lists.entries) {
    testWidgets('"see more" under $title opens the $category list', (tester) async {
      await pumpPage(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: HomeCategoryTitleList(
              section: section,
              categories: [
                RecentlyAdded(
                  id: 1,
                  name: 'Flat',
                  price: 1000,
                  type: 'Flat',
                  city: 'Aleppo',
                  neighborhood: 'العزيزية',
                  isSaved: false,
                  slug: 'flat-1',
                  primaryImage: null,
                  code: '1',
                ),
              ],
            ),
          ),
        ),
      );
      await letItPlay(tester);
      expect(find.text(title), findsOneWidget);

      await tester.tap(find.text(' رؤية المزيد'));
      await letItPlay(tester, seconds: 6);

      expect(find.descendant(of: find.byType(SeeMorePage), matching: find.text(' $title')), findsOneWidget);
      expect(server.categories, [category]);
    });
  }
}
