import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/estate_details_model.dart';
import '../repositories/estate_details_repo.dart';


@lazySingleton
class GetEstateDetailsUseCase implements UseCase<EstateDetailsModel, EstateDetailsParams> {
  final EstateDetailsRepo estateDetailsRepo;

  GetEstateDetailsUseCase({required this.estateDetailsRepo});

  @override
  DataResponse<EstateDetailsModel> call(EstateDetailsParams params) async {
    return await estateDetailsRepo.fetchEstateDetails(params);
  }
}

class EstateDetailsParams with Params {
  final String slug;

  EstateDetailsParams({required this.slug});
}
