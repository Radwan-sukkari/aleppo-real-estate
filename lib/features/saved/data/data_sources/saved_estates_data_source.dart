import 'package:injectable/injectable.dart';

import '../../../../common/util/helpers/api_handler.dart';
import '../../../../common/util/helpers/dio_helper.dart';
import '../../domain/use_cases/add_estate_to_saves_use_case.dart';
import '../../domain/use_cases/delete_saved_estate_use_case.dart';
import '../models/saved_estates.dart';
import '../models/successed_model.dart';

@lazySingleton
class SavedEstatesDataSource with HandlingApiManager {
  final DioNetwork dioNetwork;

  SavedEstatesDataSource({required this.dioNetwork});

  Future<SavedEstatesModel> getSavedEstates() {
    return wrapHandlingApi(
        tryCall: () => dioNetwork.getData(
              endPoint: '/api/users/saved-estates',
            ),
        jsonConvert: editProfileModelFromJson);
  }

  Future<SuccessModel> deleteSavedEstate(DeleteSavedEstateParams params) {
    return wrapHandlingApi(
        tryCall: () => dioNetwork.deleteData(
              endPoint: '/api/users/saved-estates/${params.estateId}', data: {},
            ),
        jsonConvert: successModelFromJson);
  }

  Future<SuccessModel> addEstateToSaved(AddEstateToSavedParams params) {
    return wrapHandlingApi(
        tryCall: () =>
            dioNetwork.postData(endPoint: '/api/users/saved-estates', data: {
              "estateId": params.estateId,
            }),
        jsonConvert: successModelFromJson);
  }
}
