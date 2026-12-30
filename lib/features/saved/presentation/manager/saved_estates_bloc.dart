import 'dart:async';


import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../bloc/app_state_bloc.dart';
import '../../data/models/saved_estates.dart';
import '../../data/models/successed_model.dart';
import '../../domain/use_cases/add_estate_to_saves_use_case.dart';
import '../../domain/use_cases/delete_saved_estate_use_case.dart';
import '../../domain/use_cases/get_saved_estates_use_case.dart';

part 'saved_estates_event.dart';

part 'saved_estates_state.dart';

@injectable
class SavedEstatesBloc extends Bloc<SavedEstatesEvent, SavedEstatesState> {
  final GetSavesEstatesUseCase getSavesEstatesUseCase;
  final DeleteSavedEstateUseCase deleteSavedEstateUseCase;
  final AddEstateToSavedUseCase addEstateToSavedUseCase;

  SavedEstatesBloc(this.getSavesEstatesUseCase, this.deleteSavedEstateUseCase, this.addEstateToSavedUseCase) : super(SavedEstatesState()) {
    on<GetSavedEstatesEvent>(getSavedEstates);
    on<DeleteSavesEstatesEvent>(deleteSavedEstate);
    on<AddEstateToSavedEvent>(addEstateToSaved);
  }

  FutureOr<void> getSavedEstates(GetSavedEstatesEvent event, Emitter<SavedEstatesState> emit) async {
    emit(state.copWith(getSavedEstatesState: const BlocStateData.loading()));
    final getSavesEstates = await getSavesEstatesUseCase(NoParams());
    getSavesEstates.fold((l) => emit(state.copWith(getSavedEstatesState: const BlocStateData.failed())), (r) {
      emit(state.copWith(getSavedEstatesState: BlocStateData.success(r)));
    });
  }

  FutureOr<void> deleteSavedEstate(DeleteSavesEstatesEvent event, Emitter<SavedEstatesState> emit) async {
    emit(state.copWith(deleteSavesEstatesState: const BlocStateData.loading()));

    DeleteSavedEstateParams deleteSavedEstateParams = DeleteSavedEstateParams(estateId: event.id);

    final deleteSavedEstates = await deleteSavedEstateUseCase(deleteSavedEstateParams);

    deleteSavedEstates.fold(
      (l) {
        emit(state.copWith(deleteSavesEstatesState: const BlocStateData.failed()));
        print("iam on feild");
      },
      (r) {
        emit(state.copWith(deleteSavesEstatesState: BlocStateData.success(r)));
        print("i am on success");
        event.onSuccess();
      },
    );
  }

  FutureOr<void> addEstateToSaved(AddEstateToSavedEvent event, Emitter<SavedEstatesState> emit) async {
    emit(state.copWith(addEstateToSavesState: const BlocStateData.loading()));
    AddEstateToSavedParams addEstateToSavedParams = AddEstateToSavedParams(estateId: event.id);
    final addEstateToSaved = await addEstateToSavedUseCase(addEstateToSavedParams);
    addEstateToSaved.fold((l) {
      emit(state.copWith(addEstateToSavesState: const BlocStateData.failed()));
    }, (r) {
      emit(state.copWith(addEstateToSavesState: BlocStateData.success(r)));
    });
  }
}
