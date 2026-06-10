import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/auth_providers.dart';

enum SplashDestination { login, task }

class SplashState {
  const SplashState({
    this.isLoading = true,
    this.destination,
    this.errorMessage,
  });

  final bool isLoading;
  final SplashDestination? destination;
  final String? errorMessage;

  SplashState copyWith({
    bool? isLoading,
    SplashDestination? destination,
    String? errorMessage,
  }) {
    return SplashState(
      isLoading: isLoading ?? this.isLoading,
      destination: destination ?? this.destination,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

final splashControllerProvider =
    NotifierProvider<SplashController, SplashState>(SplashController.new);

class SplashController extends Notifier<SplashState> {
  @override
  SplashState build() {
    return const SplashState();
  }

  Future<SplashDestination> checkAuthStatus() async {
    state = const SplashState(isLoading: true);

    try {
      final checkAuthStatusUseCase = ref.read(checkAuthStatusUseCaseProvider);

      final isAuthenticated = await checkAuthStatusUseCase();

      final destination = isAuthenticated
          ? SplashDestination.task
          : SplashDestination.login;

      state = state.copyWith(isLoading: false, destination: destination);

      return destination;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        destination: SplashDestination.login,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );

      return SplashDestination.login;
    }
  }
}
