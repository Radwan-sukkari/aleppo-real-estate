import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/see_more_model.dart';
import '../repositories/home_page_repo.dart';
@lazySingleton
class SeeMoreUseCase extends UseCase<SeeMoreModel, SeeMoreParams> {
  final HomePageRepo homePageRepo;

  SeeMoreUseCase({required this.homePageRepo});

  @override
  DataResponse<SeeMoreModel> call(params) {
    return homePageRepo.seeMore(params);
  }
}

class SeeMoreParams with Params {
  final String category;
  final int page;
  final int perPage;

  SeeMoreParams({required this.category,required this.perPage,required this.page});

  @override
  BodyMap getBody() => {
        "is": category,
    "perPage":perPage,
    "page":page,
      };
}
