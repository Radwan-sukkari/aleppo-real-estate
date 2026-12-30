import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_v2/common/const/typedef.dart';
import 'package:real_estate_v2/core/di/injection.dart';
import 'package:real_estate_v2/features/saved/domain/repositories/saved_estates.dart';
import 'package:real_estate_v2/features/saved/domain/use_cases/add_estate_to_saves_use_case.dart';
import 'package:real_estate_v2/features/saved/domain/use_cases/delete_saved_estate_use_case.dart';
import 'package:real_estate_v2/features/saved/domain/use_cases/get_saved_estates_use_case.dart';
import 'package:real_estate_v2/features/saved/presentation/manager/saved_estates_bloc.dart';
import 'package:real_estate_v2/features/search/data/models/search_model.dart';
import 'package:real_estate_v2/features/search/domain/repositories/search_repo.dart';
import 'package:real_estate_v2/features/search/domain/use_cases/search_use_case.dart';
import 'package:real_estate_v2/features/search/presentation/manager/search_bloc/search_bloc.dart';
import 'package:real_estate_v2/features/search/presentation/pages/search_page.dart';

import 'support/test_app.dart';

/// Answers like a server that holds [total] listings.
class _FakeSearchRepo implements SearchRepo {
  _FakeSearchRepo(this.total);

  final int total;
  final requests = <SearchParams>[];

  @override
  DataResponse<SearchModel> search(SearchParams params) async {
    requests.add(params);
    final first = (params.page - 1) * params.perPage + 1;
    return Right(SearchModel(estates: [
      for (var id = first; id < first + params.perPage && id <= total; id++)
        Estate(id: id, name: 'Flat $id', code: '$id', slug: 'flat-$id', price: 900, isSaved: false),
    ]));
  }
}

class _FakeSavedRepo extends Fake implements SavedEstatesRepo {}

void main() {
  late _FakeSearchRepo server;

  setUp(() {
    server = _FakeSearchRepo(12);
    final saved = _FakeSavedRepo();
    getIt.registerFactory(() => SearchBloc(SearchUseCase(searchRepo: server)));
    getIt.registerFactory(() => SavedEstatesBloc(
          GetSavesEstatesUseCase(savedEstatesRepo: saved),
          DeleteSavedEstateUseCase(savedEstatesRepo: saved),
          AddEstateToSavedUseCase(savedEstatesRepo: saved),
        ));
  });
  tearDown(getIt.reset);

  testWidgets('filter results go on after the first page', (tester) async {
    await pumpPage(
      tester,
      const SearchPage(
        isFromFilter: true,
        neighborhood: 'العزيزية',
        estateType: 'sale',
        attributesIds: ['4'],
        attributesValues: ['3'],
      ),
    );
    await letItPlay(tester);

    await tester.scrollUntilVisible(
      find.text('Flat 12'),
      300,
      scrollable: find.byType(Scrollable).at(1),
    );
    await letItPlay(tester);

    expect(server.requests.map((request) => request.page), [1, 2]);
    for (final request in server.requests) {
      expect(request.area, 'العزيزية');
      expect(request.estateType, 'sale');
      expect(request.attributesIds, ['4']);
      expect(request.attributesValues, ['3']);
    }
  });

  testWidgets('a plain search waits for the first word', (tester) async {
    await pumpPage(tester, const SearchPage(isFromFilter: false));
    await letItPlay(tester);
    expect(server.requests, isEmpty);

    await tester.enterText(find.byType(TextFormField), 'الفرقان');
    await letItPlay(tester);
    expect(server.requests.first.area, 'الفرقان');
  });
}
