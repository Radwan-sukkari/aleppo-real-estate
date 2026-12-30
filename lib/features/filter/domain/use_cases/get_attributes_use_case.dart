import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/attributes_model.dart';
import '../repositories/filter_repo.dart';


@lazySingleton
class GetAttributesUseCase implements UseCase<AttributesModel, NoParams>{

  final FilterRepo filterRepo;
  GetAttributesUseCase({required this.filterRepo});

  @override
  DataResponse<AttributesModel> call(NoParams params) {
    return filterRepo.getAttributes();
  }
}