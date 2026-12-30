import 'package:injectable/injectable.dart';

import '../../../../common/util/helpers/api_handler.dart';
import '../../../../common/util/helpers/dio_helper.dart';
import '../../domain/use_cases/search_use_case.dart';
import '../models/search_model.dart';

@lazySingleton
class SearchDataSource with HandlingApiManager {
  final DioNetwork dioNetwork;

  SearchDataSource({required this.dioNetwork});

  Future<SearchModel> search(SearchParams searchParams) {
    return wrapHandlingApi(tryCall: () => dioNetwork.getData(endPoint: '/api/estates/search', data: searchParams.getBody()), jsonConvert: searchModelFromJson);
  }
}
