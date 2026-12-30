import 'package:injectable/injectable.dart';

import '../../../../common/util/helpers/api_handler.dart';
import '../../../../common/util/helpers/dio_helper.dart';
import '../../domain/use_cases/get_estate_details_use_case.dart';
import '../models/estate_details_model.dart';

@lazySingleton
class EstateDetailsRemoteDataSource with HandlingApiManager{
  final DioNetwork dioNetwork;
  
  EstateDetailsRemoteDataSource({required this.dioNetwork});
  
  Future<EstateDetailsModel> getEstateDetails(EstateDetailsParams param){
    return wrapHandlingApi(tryCall: () => dioNetwork.getData(endPoint: '/api/estates/${param.slug}'), jsonConvert: estateDetailsModelFromJson);
  }
  
}