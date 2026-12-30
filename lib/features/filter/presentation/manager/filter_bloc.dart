import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../common/const/enums.dart';
import '../../../../common/const/typedef.dart';
import '../../data/models/attributes_model.dart';
import '../../domain/use_cases/get_attributes_use_case.dart';

part 'filter_event.dart';

part 'filter_state.dart';

@injectable
class FilterBloc extends Bloc<FilterEvent, FilterState> {
  final GetAttributesUseCase _getAttributesUseCase;

  FilterBloc(this._getAttributesUseCase) : super(FilterState()) {
    on<FetchAttributesEvent>(_fetchAttributes);
  }

  FutureOr<void> _fetchAttributes(FetchAttributesEvent event, Emitter emit) async {
    emit(state.copyWith(
      attributes: BlocStatus.loading,
    ));
    final response = await _getAttributesUseCase(NoParams());
    response.fold((l) {
      emit(state.copyWith(errorMessage: l.message, attributes: BlocStatus.failed));
    }, (r) {
      emit(state.copyWith(attributes: BlocStatus.success, attributesModel: r));
    });
  }
}
