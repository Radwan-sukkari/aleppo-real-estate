import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../common/const/enums.dart';
import '../../data/models/estate_details_model.dart';
import '../../domain/use_cases/get_estate_details_use_case.dart';

part 'estate_details_event.dart';

part 'estate_details_state.dart';

@injectable
class EstateDetailsBloc extends Bloc<EstateDetailsEvent, EstateDetailsState> {
  final GetEstateDetailsUseCase getEstateDetailsUseCase;

  EstateDetailsBloc(this.getEstateDetailsUseCase) : super(EstateDetailsState()) {
    on<FetchEstateDetailsEvent>(_fetchEstateDetails);
  }

  FutureOr<void> _fetchEstateDetails(FetchEstateDetailsEvent event, Emitter emit) async {
    emit(state.copyWith(estateDetailsStatus: BlocStatus.loading));
    final response = await getEstateDetailsUseCase(event.params);
    response.fold((l) {
      emit(state.copyWith(estateDetailsStatus: BlocStatus.failed, errorMessage: l.message));
    }, (r) {
      emit(state.copyWith(estateDetailsStatus: BlocStatus.success, estateDetailsModel: r));
    });
  }
}
