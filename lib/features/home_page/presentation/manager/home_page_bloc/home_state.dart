part of 'home_bloc.dart';

class HomeState {
  final BlocStateData<HomePageModel> homePageState;
  final BlocStateData<SeeMoreModel> seeMoreState;

  final String? errorMessage;
  final BlocState? getContacts;
  final GetContactInfo? getContactsModel;

  HomeState({
    this.homePageState = const BlocStateData.init(),
    this.seeMoreState = const BlocStateData.init(),
    this.getContacts = BlocState.init,
    this.getContactsModel,
    this.errorMessage,
  });

  copWith({
    BlocStateData<HomePageModel>? homePageState,
    BlocStateData<SeeMoreModel>? seeMoreState,
    BlocState? getContacts,
    GetContactInfo? getContactsModel,
    String? errorMessage,
  }) =>
      HomeState(
        homePageState: homePageState ?? this.homePageState,
        seeMoreState: seeMoreState ?? this.seeMoreState,
        getContacts: getContacts ?? this.getContacts,
        errorMessage: errorMessage ?? this.errorMessage,
        getContactsModel: getContactsModel ?? this.getContactsModel,
      );
}
