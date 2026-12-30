// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../common/util/helpers/dio_helper.dart' as _i604;
import '../../common/util/helpers/logger_interceptor.dart' as _i14;
import '../../features/auth/data/data_sources/auth_remote_data_source.dart'
    as _i25;
import '../../features/auth/data/repositories/auth_repository_implements.dart'
    as _i165;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/login_register_use_case.dart'
    as _i454;
import '../../features/auth/presentation/manager/auth_bloc.dart' as _i594;
import '../../features/filter/data/data_sources/filter_remote_data_source.dart'
    as _i93;
import '../../features/filter/data/repositories/filter_repo_impl.dart' as _i235;
import '../../features/filter/domain/repositories/filter_repo.dart' as _i959;
import '../../features/filter/domain/use_cases/get_attributes_use_case.dart'
    as _i278;
import '../../features/filter/presentation/manager/filter_bloc.dart' as _i657;
import '../../features/home_page/data/data_sources/home_page_data_source.dart'
    as _i39;
import '../../features/home_page/data/repositories/home_page_repo_implements.dart'
    as _i919;
import '../../features/home_page/domain/repositories/home_page_repo.dart'
    as _i160;
import '../../features/home_page/domain/use_cases/get_contact_info_use_case.dart'
    as _i911;
import '../../features/home_page/domain/use_cases/home_page_use_case.dart'
    as _i860;
import '../../features/home_page/domain/use_cases/see_more_use_case.dart'
    as _i184;
import '../../features/home_page/presentation/manager/home_page_bloc/home_bloc.dart'
    as _i308;
import '../../features/item_details/data/data_sources/estate_details_remote_data_source.dart'
    as _i1071;
import '../../features/item_details/data/repositories/estate_details_repo_impl.dart'
    as _i233;
import '../../features/item_details/domain/repositories/estate_details_repo.dart'
    as _i634;
import '../../features/item_details/domain/use_cases/get_estate_details_use_case.dart'
    as _i840;
import '../../features/item_details/presentation/manager/estate_details_bloc.dart'
    as _i569;
import '../../features/saved/data/data_sources/saved_estates_data_source.dart'
    as _i346;
import '../../features/saved/data/repositories/saved_estates_repo_imp.dart'
    as _i253;
import '../../features/saved/domain/repositories/saved_estates.dart' as _i450;
import '../../features/saved/domain/use_cases/add_estate_to_saves_use_case.dart'
    as _i286;
import '../../features/saved/domain/use_cases/delete_saved_estate_use_case.dart'
    as _i376;
import '../../features/saved/domain/use_cases/get_saved_estates_use_case.dart'
    as _i306;
import '../../features/saved/presentation/manager/saved_estates_bloc.dart'
    as _i693;
import '../../features/search/data/data_sources/search_data_source.dart'
    as _i915;
import '../../features/search/data/repositories/search_repo_imp.dart' as _i504;
import '../../features/search/domain/repositories/search_repo.dart' as _i230;
import '../../features/search/domain/use_cases/search_use_case.dart' as _i601;
import '../../features/search/presentation/manager/search_bloc/search_bloc.dart'
    as _i984;
import 'injection.dart' as _i464;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final injectableModule = _$InjectableModule();
  gh.singleton<_i604.DioNetwork>(() => injectableModule.dio);
  gh.lazySingleton<_i14.LoggerInterceptor>(() => _i14.LoggerInterceptor());
  gh.lazySingleton<_i25.AuthRemoteDataSource>(
      () => _i25.AuthRemoteDataSource(dioNetwork: gh<_i604.DioNetwork>()));
  gh.lazySingleton<_i93.FilterRemoteDataSource>(
      () => _i93.FilterRemoteDataSource(dioNetwork: gh<_i604.DioNetwork>()));
  gh.lazySingleton<_i39.HomePageDataSource>(
      () => _i39.HomePageDataSource(dioNetwork: gh<_i604.DioNetwork>()));
  gh.lazySingleton<_i1071.EstateDetailsRemoteDataSource>(() =>
      _i1071.EstateDetailsRemoteDataSource(dioNetwork: gh<_i604.DioNetwork>()));
  gh.lazySingleton<_i346.SavedEstatesDataSource>(
      () => _i346.SavedEstatesDataSource(dioNetwork: gh<_i604.DioNetwork>()));
  gh.lazySingleton<_i915.SearchDataSource>(
      () => _i915.SearchDataSource(dioNetwork: gh<_i604.DioNetwork>()));
  gh.lazySingleton<_i634.EstateDetailsRepo>(() => _i233.EstateDetailsRepoImpl(
      estateDetailsRemoteDataSource:
          gh<_i1071.EstateDetailsRemoteDataSource>()));
  gh.lazySingleton<_i840.GetEstateDetailsUseCase>(() =>
      _i840.GetEstateDetailsUseCase(
          estateDetailsRepo: gh<_i634.EstateDetailsRepo>()));
  gh.lazySingleton<_i230.SearchRepo>(() =>
      _i504.SearchRepoImp(searchDataSource: gh<_i915.SearchDataSource>()));
  gh.lazySingleton<_i787.AuthRepository>(() => _i165.AuthRepositoryImplements(
      authRemoteDataSource: gh<_i25.AuthRemoteDataSource>()));
  gh.lazySingleton<_i959.FilterRepo>(() => _i235.FilterRepoImpl(
      filterRemoteDataSource: gh<_i93.FilterRemoteDataSource>()));
  gh.lazySingleton<_i601.SearchUseCase>(
      () => _i601.SearchUseCase(searchRepo: gh<_i230.SearchRepo>()));
  gh.factory<_i569.EstateDetailsBloc>(
      () => _i569.EstateDetailsBloc(gh<_i840.GetEstateDetailsUseCase>()));
  gh.lazySingleton<_i450.SavedEstatesRepo>(() => _i253.SavedEstatesRepoImp(
      savedEstatesDataSource: gh<_i346.SavedEstatesDataSource>()));
  gh.lazySingleton<_i286.AddEstateToSavedUseCase>(() =>
      _i286.AddEstateToSavedUseCase(
          savedEstatesRepo: gh<_i450.SavedEstatesRepo>()));
  gh.lazySingleton<_i376.DeleteSavedEstateUseCase>(() =>
      _i376.DeleteSavedEstateUseCase(
          savedEstatesRepo: gh<_i450.SavedEstatesRepo>()));
  gh.lazySingleton<_i306.GetSavesEstatesUseCase>(() =>
      _i306.GetSavesEstatesUseCase(
          savedEstatesRepo: gh<_i450.SavedEstatesRepo>()));
  gh.lazySingleton<_i160.HomePageRepo>(() => _i919.HomePageRepoImplements(
      homePageDataSource: gh<_i39.HomePageDataSource>()));
  gh.lazySingleton<_i454.LoginRegisterUseCase>(() =>
      _i454.LoginRegisterUseCase(authRepository: gh<_i787.AuthRepository>()));
  gh.factory<_i693.SavedEstatesBloc>(() => _i693.SavedEstatesBloc(
        gh<_i306.GetSavesEstatesUseCase>(),
        gh<_i376.DeleteSavedEstateUseCase>(),
        gh<_i286.AddEstateToSavedUseCase>(),
      ));
  gh.lazySingleton<_i278.GetAttributesUseCase>(
      () => _i278.GetAttributesUseCase(filterRepo: gh<_i959.FilterRepo>()));
  gh.lazySingleton<_i911.GetContactInfoUseCase>(() =>
      _i911.GetContactInfoUseCase(homePageRepo: gh<_i160.HomePageRepo>()));
  gh.lazySingleton<_i860.HomePageUseCase>(
      () => _i860.HomePageUseCase(homePageRepo: gh<_i160.HomePageRepo>()));
  gh.lazySingleton<_i184.SeeMoreUseCase>(
      () => _i184.SeeMoreUseCase(homePageRepo: gh<_i160.HomePageRepo>()));
  gh.factory<_i984.SearchBloc>(
      () => _i984.SearchBloc(gh<_i601.SearchUseCase>()));
  gh.factory<_i657.FilterBloc>(
      () => _i657.FilterBloc(gh<_i278.GetAttributesUseCase>()));
  gh.factory<_i594.AuthBloc>(
      () => _i594.AuthBloc(gh<_i454.LoginRegisterUseCase>()));
  gh.factory<_i308.HomeBloc>(() => _i308.HomeBloc(
        gh<_i860.HomePageUseCase>(),
        gh<_i184.SeeMoreUseCase>(),
        gh<_i911.GetContactInfoUseCase>(),
      ));
  return getIt;
}

class _$InjectableModule extends _i464.InjectableModule {}
