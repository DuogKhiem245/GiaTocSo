import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

import 'terms_checkbox.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
    required this.formKey,
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.loading,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController name;
  final TextEditingController email;
  final TextEditingController password;
  final TextEditingController confirmPassword;
  final bool loading;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Form(
        key: formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              AppTextField(
                label: l10n.fullName,
                placeholder: l10n.fullNameHint,
                controller: name,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                validator: (value) => Validators.required(l10n, value),
              ),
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
                placeholder: l10n.passwordHint,
                controller: password,
                password: true,
                autofillHints: const [AutofillHints.newPassword],
                validator: (value) => Validators.newPassword(l10n, value),
              ),
              AppTextField(
                label: l10n.confirmPassword,
                placeholder: l10n.confirmPasswordHint,
                controller: confirmPassword,
                password: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                validator: (value) =>
                    value == password.text ? null : l10n.errorPasswordMismatch,
              ),
              const TermsCheckbox(),
              AppButton(
                label: l10n.createAccount,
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
