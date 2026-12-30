import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../../../common/util/helpers/error_handeler.dart';
import '../../domain/repositories/estate_details_repo.dart';
import '../../domain/use_cases/get_estate_details_use_case.dart';
import '../data_sources/estate_details_remote_data_source.dart';
import '../models/estate_details_model.dart';

@LazySingleton(as: EstateDetailsRepo)
class EstateDetailsRepoImpl with HandlingException implements EstateDetailsRepo{

  final EstateDetailsRemoteDataSource estateDetailsRemoteDataSource;
  EstateDetailsRepoImpl({required this.estateDetailsRemoteDataSource});

  @override
  DataResponse<EstateDetailsModel> fetchEstateDetails(EstateDetailsParams params) {
    return wrapHandlingException(tryCall: () => estateDetailsRemoteDataSource.getEstateDetails(params));
  }
}