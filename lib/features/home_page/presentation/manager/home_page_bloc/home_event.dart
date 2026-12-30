part of 'home_bloc.dart';

class HomeEvent {}
class HomePageEvent extends HomeEvent{}
class SeeMoreEvent extends HomeEvent{
  final String category;
  final int page;
  final int perPage;


  SeeMoreEvent({required this.category,required this.page,required this.perPage});
}

class GetContactsEvent extends HomeEvent{}