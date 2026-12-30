import '../../../../common/const/typedef.dart';
import '../../data/models/search_model.dart';
import '../use_cases/search_use_case.dart';

abstract class SearchRepo{
  DataResponse<SearchModel>search(SearchParams searchParams);
}