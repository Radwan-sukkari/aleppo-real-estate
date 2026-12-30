import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../../../common/util/helpers/error_handeler.dart';
import '../../domain/repositories/filter_repo.dart';
import '../data_sources/filter_remote_data_source.dart';
import '../models/attributes_model.dart';

@LazySingleton(as: FilterRepo)
class FilterRepoImpl with HandlingException implements FilterRepo{

  final FilterRemoteDataSource filterRemoteDataSource;
  FilterRepoImpl({required this.filterRemoteDataSource});

  @override
  DataResponse<AttributesModel> getAttributes() {
    return wrapHandlingException(tryCall: () => filterRemoteDataSource.getAttributes());
  }
}