import 'package:injectable/injectable.dart';

import '../../../../common/util/helpers/api_handler.dart';
import '../../../../common/util/helpers/dio_helper.dart';
import '../models/attributes_model.dart';

@lazySingleton
class FilterRemoteDataSource with HandlingApiManager{
  
  final DioNetwork dioNetwork;
  FilterRemoteDataSource({required this.dioNetwork});
  
  Future<AttributesModel> getAttributes() {
    return wrapHandlingApi(tryCall: () => dioNetwork.getData(endPoint: '/api/attributes'), jsonConvert: attributesModelFromJson);
  }
  
}