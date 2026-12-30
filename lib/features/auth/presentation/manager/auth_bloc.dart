import 'dart:async';
import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../common/const/app_consts.dart';
import '../../../../common/const/enums.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../data/models/auth_model.dart';
import '../../domain/usecases/login_register_use_case.dart';


part 'auth_event.dart';

part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginRegisterUseCase loginRegisterUseCase;

  AuthBloc(
    this.loginRegisterUseCase,
  ) : super(AuthState()) {
    on<OnPressedContinueEvent>(onPressedContinue);
  }

  FutureOr<void> onPressedContinue(OnPressedContinueEvent event, Emitter emit) async {
    emit(state.copyWith(loginRegister: BlocStatus.loading));

    final response = await loginRegisterUseCase(event.authParams);

    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message, loginRegister: BlocStatus.failed));
      },
      (r) {
        SharedPreferencesHelper.saveData(key: AppKeys.token, value: r.authorisation!.token);
        emit(state.copyWith(loginRegister: BlocStatus.success, loginRegisterResponse: r));
      },
    );
  }
}
