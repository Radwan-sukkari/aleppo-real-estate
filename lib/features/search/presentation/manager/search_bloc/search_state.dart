part of 'search_bloc.dart';

 class SearchState {
  final BlocStateData<SearchModel> searchState;

  SearchState(
      {
       this.searchState = const BlocStateData.init(),
      });

  copWith({
   BlocStateData<SearchModel>? searchState,


  }) =>
      SearchState(searchState: searchState ?? this.searchState);
 }

