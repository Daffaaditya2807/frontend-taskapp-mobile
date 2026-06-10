import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_names.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../providers/login_controller_provider.dart';
import '../providers/login_form_provider.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    final isSuccess = await ref
        .read(loginControllerProvider.notifier)
        .login(email: email, password: password);

    if (!mounted) return;

    if (isSuccess) {
      context.goNamed(RouteNames.task);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPasswordHidden = ref.watch(passwordVisibilityProvider);
    final loginState = ref.watch(loginControllerProvider);

    ref.listen(loginControllerProvider, (previous, next) {
      final errorMessage = next.errorMessage;

      if (errorMessage != null && errorMessage.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });

    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            label: 'Email',
            hintText: 'Masukkan email',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.email_outlined,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Email wajib diisi';
              }

              if (!value.contains('@')) {
                return 'Format email tidak valid';
              }

              return null;
            },
          ),
          const SizedBox(height: 18),
          AppTextField(
            label: 'Password',
            hintText: 'Masukkan password',
            controller: _passwordController,
            obscureText: isPasswordHidden,
            prefixIcon: Icons.lock_outline_rounded,
            suffixIcon: IconButton(
              onPressed: loginState.isLoading
                  ? null
                  : () {
                      ref.read(passwordVisibilityProvider.notifier).state =
                          !isPasswordHidden;
                    },
              icon: Icon(
                isPasswordHidden
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Password wajib diisi';
              }

              if (value.length < 6) {
                return 'Password minimal 6 karakter';
              }

              return null;
            },
          ),

          const SizedBox(height: 25),
          PrimaryButton(
            label: 'Masuk',
            isLoading: loginState.isLoading,
            onPressed: _onLogin,
          ),
        ],
      ),
    );
  }
}
