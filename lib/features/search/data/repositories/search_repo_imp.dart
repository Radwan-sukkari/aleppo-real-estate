import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../../../common/util/helpers/error_handeler.dart';
import '../../domain/repositories/search_repo.dart';
import '../../domain/use_cases/search_use_case.dart';
import '../data_sources/search_data_source.dart';
import '../models/search_model.dart';
@LazySingleton(as: SearchRepo)
class SearchRepoImp with HandlingException implements SearchRepo{
  final SearchDataSource searchDataSource;

  SearchRepoImp({required this.searchDataSource});
  @override
  DataResponse<SearchModel> search(SearchParams searchParams) {
    return wrapHandlingException(tryCall: () => searchDataSource.search(searchParams));

  }

}