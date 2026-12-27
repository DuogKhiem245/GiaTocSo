import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

/// Sửa tên và quê quán của gia tộc, nằm trong bảng trượt.
class EditClanForm extends ConsumerStatefulWidget {
  const EditClanForm({super.key, required this.clan});

  final Clan clan;

  @override
  ConsumerState<EditClanForm> createState() => _EditClanFormState();
}

class _EditClanFormState extends ConsumerState<EditClanForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.clan.name);
  late final _hometown = TextEditingController(text: widget.clan.hometown);

  @override
  void dispose() {
    _name.dispose();
    _hometown.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(clansViewModelProvider.notifier)
        .update(
          widget.clan.copyWith(
            name: _name.text.trim(),
            hometown: _hometown.text.trim(),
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
            label: l10n.clanName,
            placeholder: l10n.clanNameHint,
            controller: _name,
            textCapitalization: TextCapitalization.words,
            validator: (value) => Validators.required(l10n, value),
          ),
          AppTextField(
            label: l10n.hometown,
            placeholder: l10n.hometownHint,
            controller: _hometown,
            textCapitalization: TextCapitalization.words,
            validator: (value) => Validators.required(l10n, value),
          ),
          AppButton(label: l10n.saveChanges, onPressed: _save),
        ],
      ),
    );
  }
}
