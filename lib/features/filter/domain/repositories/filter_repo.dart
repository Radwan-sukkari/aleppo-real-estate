

import '../../../../common/const/typedef.dart';
import '../../data/models/attributes_model.dart';

abstract class FilterRepo{
  DataResponse<AttributesModel> getAttributes();
}