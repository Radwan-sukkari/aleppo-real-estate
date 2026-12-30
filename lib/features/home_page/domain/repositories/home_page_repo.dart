

import '../../../../common/const/typedef.dart';
import '../../data/models/get_contact_info.dart';
import '../../data/models/home_page_model.dart';
import '../../data/models/see_more_model.dart';
import '../use_cases/see_more_use_case.dart';

abstract class HomePageRepo{
  DataResponse<HomePageModel>homePage();
  DataResponse<SeeMoreModel>seeMore(SeeMoreParams params);
  DataResponse<GetContactInfo>getContactInfo();

}