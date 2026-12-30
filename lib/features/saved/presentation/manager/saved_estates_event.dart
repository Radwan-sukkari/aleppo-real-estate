part of 'saved_estates_bloc.dart';

class SavedEstatesEvent {}
class GetSavedEstatesEvent extends SavedEstatesEvent{}
class DeleteSavesEstatesEvent extends SavedEstatesEvent{
  final int id;
  final Function() onSuccess;

  DeleteSavesEstatesEvent({required this.id, required this.onSuccess});
}
class AddEstateToSavedEvent extends SavedEstatesEvent{
  final int id;
  final Function() onSuccess;

  AddEstateToSavedEvent({required this.id, required this.onSuccess});
}
