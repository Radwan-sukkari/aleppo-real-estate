

import '../../../../common/const/typedef.dart';
import '../../data/models/saved_estates.dart';
import '../../data/models/successed_model.dart';
import '../use_cases/add_estate_to_saves_use_case.dart';
import '../use_cases/delete_saved_estate_use_case.dart';

abstract class SavedEstatesRepo{
  DataResponse<SavedEstatesModel>getSavesEstates();
  DataResponse<SuccessModel>deleteSavedEstate(DeleteSavedEstateParams params);
  DataResponse<SuccessModel>addEstateToSaved(AddEstateToSavedParams params);
}