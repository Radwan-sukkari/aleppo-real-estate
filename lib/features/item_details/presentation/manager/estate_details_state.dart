part of 'estate_details_bloc.dart';

class EstateDetailsState {
  String? errorMessage;
  BlocStatus? estateDetailsStatus;
  EstateDetailsModel? estateDetailsModel;

  EstateDetailsState({
    this.estateDetailsModel,
    this.errorMessage,
    this.estateDetailsStatus = BlocStatus.init,
  });

  EstateDetailsState copyWith({
    String? errorMessage,
    BlocStatus? estateDetailsStatus,
    EstateDetailsModel? estateDetailsModel,
}) => EstateDetailsState(
    errorMessage: errorMessage ?? this.errorMessage,
    estateDetailsModel: estateDetailsModel ?? this.estateDetailsModel,
    estateDetailsStatus: estateDetailsStatus ?? this.estateDetailsStatus,
  );

}
