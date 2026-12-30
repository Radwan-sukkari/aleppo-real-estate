import '../../../../common/const/typedef.dart';
import '../../data/models/estate_details_model.dart';
import '../use_cases/get_estate_details_use_case.dart';

abstract class EstateDetailsRepo{
  DataResponse<EstateDetailsModel> fetchEstateDetails(EstateDetailsParams params);
}