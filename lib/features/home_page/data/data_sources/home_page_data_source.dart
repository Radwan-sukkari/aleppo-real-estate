import 'package:injectable/injectable.dart';

import '../../../../common/util/helpers/api_handler.dart';
import '../../../../common/util/helpers/dio_helper.dart';
import '../../domain/use_cases/see_more_use_case.dart';
import '../models/get_contact_info.dart';
import '../models/home_page_model.dart';
import '../models/see_more_model.dart';

@lazySingleton
class HomePageDataSource with HandlingApiManager {
  final DioNetwork dioNetwork;

  HomePageDataSource({required this.dioNetwork});

  Future<HomePageModel> homePage() {
    return wrapHandlingApi(
        tryCall: () => dioNetwork.getData(endPoint: '/api/estates/home'),
        jsonConvert: homePageModelFromJson,
    );
  }

  Future<GetContactInfo> getContactInfo() {
    return wrapHandlingApi(
        tryCall: () => dioNetwork.getData(endPoint: '/api/contacts'),
        jsonConvert: getContactInfoFromJson,
    );
  }

  Future<SeeMoreModel> seeMore(SeeMoreParams seeMoreParams) {
    return wrapHandlingApi(
        tryCall: () =>
            dioNetwork.getData(endPoint: '/api/estates/search', params: {
              if (seeMoreParams.category == "newest")
                "order": seeMoreParams.category
              else
                "is": seeMoreParams.category,

              "page": seeMoreParams.page,
              "perPage": seeMoreParams.perPage
            }),
        jsonConvert: seeMoreModelFromJson);
  }
}
