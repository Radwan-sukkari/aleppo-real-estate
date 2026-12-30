import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../../bloc/app_state_bloc.dart';
import '../../../../../common/const/app_consts.dart';
import '../../../../../common/const/typedef.dart';
import '../../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../data/models/get_contact_info.dart';
import '../../../data/models/home_page_model.dart';
import '../../../data/models/see_more_model.dart';
import '../../../domain/use_cases/get_contact_info_use_case.dart';
import '../../../domain/use_cases/home_page_use_case.dart';
import '../../../domain/use_cases/see_more_use_case.dart';

part 'home_event.dart';

part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomePageUseCase homePageUseCase;
  final SeeMoreUseCase seeMoreUseCase;
  final GetContactInfoUseCase getContactInfoUseCase;

  HomeBloc(this.homePageUseCase, this.seeMoreUseCase, this.getContactInfoUseCase) : super(HomeState()) {
    on<HomePageEvent>(homePageEvent);
    on<SeeMoreEvent>(seeMoreEvent);
    on<GetContactsEvent>(_getContacts);
  }

  Future<void> homePageEvent(HomePageEvent event, Emitter<HomeState> emit) async {
    emit(state.copWith(homePageState: const BlocStateData.loading()));
    final homePageState = await homePageUseCase(NoParams());
    homePageState.fold((l) => emit(state.copWith(homePageState: const BlocStateData.failed())), (r) {
      emit(state.copWith(homePageState: BlocStateData.success(r)));
    });
  }

  Future<void> _getContacts(GetContactsEvent event, Emitter<HomeState> emit) async {
    emit(state.copWith(getContacts: BlocState.loading));
    final response = await getContactInfoUseCase(NoParams());
    response.fold((l) => emit(state.copWith(getContacts: BlocState.failed, errorMessage: l.message)), (r) {
      SharedPreferencesHelper.saveData(key: AppKeys.contacts, value: getContactInfoToJson(r));
      emit(state.copWith(getContactsModel: r, getContacts: BlocState.success));
    });
  }

  Future<void> seeMoreEvent(SeeMoreEvent event, Emitter<HomeState> emit) async {
    emit(state.copWith(seeMoreState: const BlocStateData.loading()));
    SeeMoreParams seeMoreParams = SeeMoreParams(category: event.category, page: event.page, perPage: event.perPage);
    final homePageState = await seeMoreUseCase(seeMoreParams);
    homePageState.fold((l) => emit(state.copWith(seeMoreState: const BlocStateData.failed())), (r) {
      emit(state.copWith(seeMoreState: BlocStateData.success(r)));
    });
  }
}
