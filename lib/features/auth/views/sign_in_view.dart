// Screen 05 – Đăng nhập.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/form_utils.dart';
import 'package:gia_toc_so/features/clan/views/clan_select_view.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';

import '../viewmodels/auth_view_model.dart';
import 'forgot_password_view.dart';
import 'sign_up_view.dart';
import 'widgets/auth_switch_row.dart';
import 'widgets/sign_in_form.dart';
import 'widgets/sign_in_header.dart';
import 'widgets/social_buttons.dart';

class SignInView extends ConsumerStatefulWidget {
  const SignInView({super.key});

  @override
  ConsumerState<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends ConsumerState<SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!validateForm(_formKey)) return;
    await ref
        .read(authViewModelProvider.notifier)
        .signIn(email: _email.text, password: _password.text);
    if (mounted) context.pushAndClear(const ClanSelectView());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      child: Column(
        children: [
          AppGap.v2xl,
          const SignInHeader(),
          AppGap.vXl,
          const Spacer(),
          SignInForm(
            formKey: _formKey,
            email: _email,
            password: _password,
            loading: ref.watch(authViewModelProvider),
            onForgotPassword: () => context.push(const ForgotPasswordView()),
            onSubmit: _submit,
          ),
          AppGap.v2xl,
          SocialButtons(label: l10n.orSignInWith),
          AppGap.v3xl,
          const Spacer(),
          AuthSwitchRow(
            question: l10n.noAccount,
            action: l10n.signUp,
            onPressed: () => context.push(const SignUpView()),
          ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
