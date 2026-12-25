import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_text_button.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({
    super.key,
    required this.formKey,
    required this.email,
    required this.password,
    required this.loading,
    required this.onForgotPassword,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController email;
  final TextEditingController password;
  final bool loading;
  final VoidCallback onForgotPassword;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      padding: AppSpacing.xl,
      child: Form(
        key: formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              AppTextField(
                label: l10n.email,
                placeholder: l10n.emailHint,
                controller: email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                validator: (value) => Validators.email(l10n, value),
              ),
              AppTextField(
                label: l10n.password,
                placeholder: '••••••••',
                controller: password,
                password: true,
                labelTrailing: AppTextButton(
                  label: l10n.forgotPassword,
                  minHeight: 28,
                  onPressed: onForgotPassword,
                ),
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                validator: (value) => Validators.required(l10n, value),
                onSubmitted: onSubmit,
              ),
              AppButton(
                label: l10n.signIn,
                loading: loading,
                onPressed: onSubmit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
