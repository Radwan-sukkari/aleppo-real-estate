import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../bloc/app_state_bloc.dart';
import '../../../data/models/search_model.dart';
import '../../../domain/use_cases/search_use_case.dart';

part 'search_event.dart';

part 'search_state.dart';

@injectable
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchUseCase searchUseCase;

  SearchBloc(this.searchUseCase) : super(SearchState()) {
    on<EstatesSearchEvent>(estatesSearch);
  }

  Future<void> estatesSearch(EstatesSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copWith(searchState: const BlocStateData.loading()));
    SearchParams searchParams = SearchParams(
      area: event.area,
      page: event.page,
      perPage: event.perPage,
      attributesIds: event.attributesIds,
      attributesValues: event.attributesValues,
      estateType: event.estateType,
    );
    final homePageState = await searchUseCase(searchParams);
    homePageState.fold((l) => emit(state.copWith(searchState: const BlocStateData.failed())), (r) {
      emit(state.copWith(searchState: BlocStateData.success(r)));
    });
  }
}
