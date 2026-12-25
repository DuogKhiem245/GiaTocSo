import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

/// Thông tin chính của gia tộc; ô có dấu * là bắt buộc.
class ClanInfoForm extends StatelessWidget {
  const ClanInfoForm({
    super.key,
    required this.formKey,
    required this.name,
    required this.surname,
    required this.year,
    required this.hometown,
    required this.rootPerson,
    required this.about,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController name;
  final TextEditingController surname;
  final TextEditingController year;
  final TextEditingController hometown;
  final TextEditingController rootPerson;
  final TextEditingController about;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String? required(String value) => Validators.required(l10n, value);
    return AppCard(
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            AppTextField(
              label: l10n.clanName,
              placeholder: l10n.clanNameHint,
              controller: name,
              textCapitalization: TextCapitalization.words,
              validator: required,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.md,
              children: [
                Expanded(
                  child: AppTextField(
                    label: l10n.clanSurname,
                    placeholder: l10n.clanSurnameHint,
                    controller: surname,
                    textCapitalization: TextCapitalization.words,
                    validator: required,
                  ),
                ),
                Expanded(
                  child: AppTextField(
                    label: l10n.clanYear,
                    placeholder: l10n.optional,
                    controller: year,
                    keyboardType: TextInputType.number,
                    validator: (value) => Validators.optionalYear(l10n, value),
                  ),
                ),
              ],
            ),
            AppTextField(
              label: l10n.hometown,
              placeholder: l10n.hometownHint,
              controller: hometown,
              textCapitalization: TextCapitalization.words,
              validator: required,
            ),
            AppTextField(
              label: l10n.rootPerson,
              placeholder: l10n.rootPersonHint,
              controller: rootPerson,
              textCapitalization: TextCapitalization.words,
            ),
            AppTextField(
              label: l10n.clanAbout,
              placeholder: l10n.clanAboutHint,
              controller: about,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }
}
