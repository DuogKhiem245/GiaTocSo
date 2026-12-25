import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Ô đồng ý điều khoản, đặt trong Form và bắt buộc phải chọn.
class TermsCheckbox extends StatefulWidget {
  const TermsCheckbox({super.key});

  @override
  State<TermsCheckbox> createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
  late final _openDocument = TapGestureRecognizer()
    ..onTap = () => showComingSoon(context);

  @override
  void dispose() {
    _openDocument.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final style = context.textTheme.bodySmall!;
    final link = style.copyWith(color: colors.primary);
    return FormField<bool>(
      initialValue: false,
      validator: (agreed) => agreed! ? null : l10n.errorTerms,
      builder: (field) {
        final agreed = field.value!;
        void toggle() {
          field.didChange(!agreed);
          if (field.hasError) field.validate();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.xs,
          children: [
            Semantics(
              checked: agreed,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: toggle,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.sm,
                    children: [
                      Icon(
                        agreed
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        size: 20,
                        color: field.hasError ? colors.error : colors.primary,
                      ),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            style: style,
                            children: [
                              TextSpan(text: l10n.agreePrefix),
                              TextSpan(
                                text: l10n.termsOfUse,
                                style: link,
                                recognizer: _openDocument,
                              ),
                              TextSpan(text: l10n.agreeAnd),
                              TextSpan(
                                text: l10n.privacyPolicy,
                                style: link,
                                recognizer: _openDocument,
                              ),
                              TextSpan(text: l10n.agreeSuffix),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (field.hasError)
              Text(
                field.errorText!,
                style: style.copyWith(color: colors.error),
              ),
          ],
        );
      },
    );
  }
}
