part of 'saved_estates_bloc.dart';

 class SavedEstatesState {
   final BlocStateData<SavedEstatesModel> getSavedEstatesState;
   final BlocStateData<SuccessModel>deleteSavesEstatesState;
   final BlocStateData<SuccessModel>addEstateToSavesState;


   SavedEstatesState({
     this.getSavedEstatesState = const BlocStateData.init(),
     this.deleteSavesEstatesState=const BlocStateData.init(),
     this.addEstateToSavesState=const BlocStateData.init(),
   });

   copWith({
     BlocStateData<SavedEstatesModel>? getSavedEstatesState,
     BlocStateData<SuccessModel>? deleteSavesEstatesState,
BlocStateData<SuccessModel>?addEstateToSavesState,
   }) =>
       SavedEstatesState(
           getSavedEstatesState: getSavedEstatesState ?? this.getSavedEstatesState,
         deleteSavesEstatesState: deleteSavesEstatesState??this.deleteSavesEstatesState,
         addEstateToSavesState: addEstateToSavesState??this.addEstateToSavesState
       );
 }

