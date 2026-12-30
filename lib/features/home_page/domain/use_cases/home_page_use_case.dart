import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/home_page_model.dart';
import '../repositories/home_page_repo.dart';
@lazySingleton
class HomePageUseCase implements UseCase<HomePageModel,NoParams>{
  final HomePageRepo homePageRepo;

  HomePageUseCase({required this.homePageRepo});
  @override
  DataResponse<HomePageModel> call(params) {
 return homePageRepo.homePage();
  }
}
