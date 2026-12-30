import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/successed_model.dart';
import '../repositories/saved_estates.dart';

@lazySingleton
class AddEstateToSavedUseCase implements UseCase<SuccessModel,AddEstateToSavedParams>{
  final SavedEstatesRepo savedEstatesRepo;

  AddEstateToSavedUseCase({required this.savedEstatesRepo});
  @override
  DataResponse<SuccessModel> call(AddEstateToSavedParams params) {
return savedEstatesRepo.addEstateToSaved(params);
  }

}
class AddEstateToSavedParams with Params {
  final int estateId;

  AddEstateToSavedParams({required this.estateId});

  @override
  BodyMap getBody() => {
    "estateId":estateId
  };
}