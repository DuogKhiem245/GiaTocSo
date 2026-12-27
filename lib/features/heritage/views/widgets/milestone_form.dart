import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

import '../../models/clan_history.dart';
import '../../viewmodels/heritage_view_model.dart';

/// Thêm một cột mốc lịch sử, nằm trong bảng trượt.
class MilestoneForm extends ConsumerStatefulWidget {
  const MilestoneForm({super.key});

  @override
  ConsumerState<MilestoneForm> createState() => _MilestoneFormState();
}

class _MilestoneFormState extends ConsumerState<MilestoneForm> {
  final _formKey = GlobalKey<FormState>();
  final _year = TextEditingController();
  final _title = TextEditingController();
  final _body = TextEditingController();

  @override
  void dispose() {
    _year.dispose();
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(milestonesViewModelProvider.notifier)
        .add(
          Milestone(
            year: int.parse(_year.text.trim()),
            title: _title.text.trim(),
            body: _body.text.trim(),
          ),
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppTextField(
            label: l10n.milestoneYear,
            placeholder: l10n.milestoneYearHint,
            controller: _year,
            keyboardType: TextInputType.number,
            validator: (value) =>
                Validators.required(l10n, value) ??
                Validators.optionalYear(l10n, value),
          ),
          AppTextField(
            label: l10n.milestoneTitle,
            placeholder: l10n.milestoneTitleHint,
            controller: _title,
            textCapitalization: TextCapitalization.sentences,
            validator: (value) => Validators.required(l10n, value),
          ),
          AppTextField(
            label: l10n.milestoneBody,
            placeholder: l10n.optional,
            controller: _body,
            textCapitalization: TextCapitalization.sentences,
            maxLines: 3,
          ),
          AppButton(label: l10n.saveMilestone, onPressed: _save),
        ],
      ),
    );
  }
}
