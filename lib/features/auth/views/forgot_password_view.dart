// Screen 07 – Quên mật khẩu.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/form_utils.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

import '../viewmodels/auth_view_model.dart';
import 'widgets/back_to_sign_in_button.dart';
import 'widgets/forgot_password_header.dart';
import 'widgets/reset_sent_card.dart';

class ForgotPasswordView extends ConsumerStatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  ConsumerState<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends ConsumerState<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  /// Email vừa được gửi liên kết, null khi chưa gửi.
  String? _sentTo;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!validateForm(_formKey)) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final email = _email.text.trim();
    await ref.read(authViewModelProvider.notifier).sendResetLink(email);
    if (mounted) setState(() => _sentTo = email);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppBackHeader(),
          const Spacer(),
          const ForgotPasswordHeader(),
          AppGap.vXl,
          AppCard(
            padding: AppSpacing.xl,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.lg,
                children: [
                  AppTextField(
                    label: l10n.accountEmail,
                    placeholder: l10n.emailHint,
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.email],
                    validator: (value) => Validators.email(l10n, value),
                    onSubmitted: _submit,
                  ),
                  AppButton(
                    label: l10n.sendResetLink,
                    loading: ref.watch(authViewModelProvider),
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
          if (_sentTo != null) ...[AppGap.vXl, ResetSentCard(email: _sentTo!)],
          AppGap.v3xl,
          const Spacer(),
          const Center(child: BackToSignInButton()),
          AppGap.vSm,
        ],
      ),
    );
  }
}
