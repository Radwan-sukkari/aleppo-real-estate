import 'package:injectable/injectable.dart';


import '../../../../common/const/typedef.dart';
import '../../data/models/get_contact_info.dart';
import '../repositories/home_page_repo.dart';

@lazySingleton
class GetContactInfoUseCase implements UseCase<GetContactInfo, NoParams>{
  final HomePageRepo homePageRepo;
  GetContactInfoUseCase({required this.homePageRepo});

  @override
  DataResponse<GetContactInfo> call(NoParams params) {
    return homePageRepo.getContactInfo();
  }

}