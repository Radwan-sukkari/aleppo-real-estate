

import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/successed_model.dart';
import '../repositories/saved_estates.dart';

@lazySingleton
class DeleteSavedEstateUseCase implements UseCase<SuccessModel,DeleteSavedEstateParams>{
  final SavedEstatesRepo savedEstatesRepo;

  DeleteSavedEstateUseCase({required this.savedEstatesRepo});
  @override
  DataResponse<SuccessModel> call(DeleteSavedEstateParams params) {
  return savedEstatesRepo.deleteSavedEstate(params);
  }

}
class DeleteSavedEstateParams with Params {
  final int estateId;

  DeleteSavedEstateParams({required this.estateId});

  @override
  BodyMap getBody() => {
    "estateId":estateId,
  };
}