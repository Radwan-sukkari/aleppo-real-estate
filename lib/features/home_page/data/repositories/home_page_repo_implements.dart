import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../../../common/util/helpers/error_handeler.dart';
import '../../domain/repositories/home_page_repo.dart';
import '../../domain/use_cases/see_more_use_case.dart';
import '../data_sources/home_page_data_source.dart';
import '../models/get_contact_info.dart';
import '../models/home_page_model.dart';
import '../models/see_more_model.dart';

@LazySingleton(as: HomePageRepo)
class HomePageRepoImplements with HandlingException implements HomePageRepo {
  final HomePageDataSource homePageDataSource;

  HomePageRepoImplements({required this.homePageDataSource});

  @override
  DataResponse<HomePageModel> homePage() {
    return wrapHandlingException(tryCall: () => homePageDataSource.homePage());
  }

  @override
  DataResponse<SeeMoreModel> seeMore(SeeMoreParams params) {
    return wrapHandlingException(tryCall: () => homePageDataSource.seeMore(params));
  }

  @override
  DataResponse<GetContactInfo> getContactInfo() {
    return wrapHandlingException(tryCall: () => homePageDataSource.getContactInfo());
  }
}
