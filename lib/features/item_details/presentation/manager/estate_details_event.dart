part of 'estate_details_bloc.dart';

abstract class EstateDetailsEvent {}

class FetchEstateDetailsEvent extends EstateDetailsEvent{
  final EstateDetailsParams params;
  FetchEstateDetailsEvent({required this.params});
}