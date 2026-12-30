part of 'search_bloc.dart';

 class SearchEvent {}
class EstatesSearchEvent extends SearchEvent{
  final String area;
  final int page;
  final int perPage;

  final String? estateType;
  final List<String>? attributesValues;
  final List<String>? attributesIds;

  EstatesSearchEvent({required this.area,required this.page,required this.perPage, this.estateType, this.attributesValues, this.attributesIds});
}

