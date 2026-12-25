// Screen 06 – Đăng ký.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/form_utils.dart';
import 'package:gia_toc_so/features/clan/views/clan_select_view.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';

import '../viewmodels/auth_view_model.dart';
import 'widgets/auth_switch_row.dart';
import 'widgets/sign_up_form.dart';
import 'widgets/social_buttons.dart';

class SignUpView extends ConsumerStatefulWidget {
  const SignUpView({super.key});

  @override
  ConsumerState<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends ConsumerState<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!validateForm(_formKey)) return;
    await ref
        .read(authViewModelProvider.notifier)
        .signUp(name: _name.text, email: _email.text, password: _password.text);
    if (mounted) context.pushAndClear(const ClanSelectView());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppBackHeader(),
          AppGap.vMd,
          Text(l10n.signUpTitle, style: context.textTheme.titleLarge),
          AppGap.vXs,
          Text(
            l10n.signUpSubtitle,
            style: context.textTheme.bodyMedium!.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          AppGap.vXl,
          SignUpForm(
            formKey: _formKey,
            name: _name,
            email: _email,
            password: _password,
            confirmPassword: _confirmPassword,
            loading: ref.watch(authViewModelProvider),
            onSubmit: _submit,
          ),
          AppGap.vLg,
          SocialButtons(label: l10n.orSignUpWith),
          AppGap.vLg,
          const Spacer(),
          AuthSwitchRow(
            question: l10n.haveAccount,
            action: l10n.signIn,
            onPressed: () => Navigator.of(context).pop(),
          ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
