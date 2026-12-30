import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/saved_estates.dart';
import '../repositories/saved_estates.dart';

@lazySingleton
class GetSavesEstatesUseCase implements UseCase<SavedEstatesModel, NoParams> {
  final SavedEstatesRepo savedEstatesRepo;

  GetSavesEstatesUseCase({required this.savedEstatesRepo});

  @override
  DataResponse<SavedEstatesModel> call(NoParams params) {
    return savedEstatesRepo.getSavesEstates();
  }
}

class NoParams with Params {}
