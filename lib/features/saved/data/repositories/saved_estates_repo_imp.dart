

import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../../../common/util/helpers/error_handeler.dart';
import '../../domain/repositories/saved_estates.dart';
import '../../domain/use_cases/add_estate_to_saves_use_case.dart';
import '../../domain/use_cases/delete_saved_estate_use_case.dart';
import '../data_sources/saved_estates_data_source.dart';
import '../models/saved_estates.dart';
import '../models/successed_model.dart';

@LazySingleton(as: SavedEstatesRepo)
class SavedEstatesRepoImp with HandlingException implements SavedEstatesRepo {
  final SavedEstatesDataSource savedEstatesDataSource;

  SavedEstatesRepoImp({required this.savedEstatesDataSource});

  @override
  DataResponse<SavedEstatesModel> getSavesEstates() {
    return wrapHandlingException(
        tryCall: () => savedEstatesDataSource.getSavedEstates());
  }

  @override
  DataResponse<SuccessModel> deleteSavedEstate(DeleteSavedEstateParams params) {
    return wrapHandlingException(
        tryCall: () => savedEstatesDataSource.deleteSavedEstate(params));
  }

  @override
  DataResponse<SuccessModel> addEstateToSaved(AddEstateToSavedParams params) {
    return wrapHandlingException(
        tryCall: () => savedEstatesDataSource.addEstateToSaved(params));
  }
}
