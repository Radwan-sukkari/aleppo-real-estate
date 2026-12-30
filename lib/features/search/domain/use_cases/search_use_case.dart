import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/search_model.dart';
import '../repositories/search_repo.dart';

@lazySingleton
class SearchUseCase implements UseCase<SearchModel, SearchParams> {
  final SearchRepo searchRepo;

  SearchUseCase({required this.searchRepo});

  @override
  DataResponse<SearchModel> call(params) {
    return searchRepo.search(params);
  }
}

class SearchParams with Params {
  final String area;
  final int page;
  final int perPage;
  final String? estateType;
  final List<String>? attributesValues;
  final List<String>? attributesIds;

  SearchParams({
    required this.area,
    required this.page,
    required this.perPage,
    this.attributesIds,
    this.attributesValues,
    this.estateType,
  });

  @override
  BodyMap getBody() => {
        "neighborhood": area,
        "perPage": perPage,
        "page": page,
        "type": estateType,
        "attributesValues": attributesValues,
        "attributesIds": attributesIds,
      };
}
