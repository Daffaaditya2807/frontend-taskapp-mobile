import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/login_response_entity.dart';
import 'auth_providers.dart';

class LoginState {
  const LoginState({this.isLoading = false, this.data, this.errorMessage});

  final bool isLoading;
  final LoginResponseEntity? data;
  final String? errorMessage;

  LoginState copyWith({
    bool? isLoading,
    LoginResponseEntity? data,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

final loginControllerProvider = NotifierProvider<LoginController, LoginState>(
  LoginController.new,
);

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() {
    return const LoginState();
  }

  Future<bool> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final useCase = ref.read(loginUseCaseProvider);

      final result = await useCase(email: email, password: password);

      state = state.copyWith(isLoading: false, data: result);

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );

      return false;
    }
  }
}
