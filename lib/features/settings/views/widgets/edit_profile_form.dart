import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

import '../../models/profile.dart';
import '../../viewmodels/profile_view_model.dart';

/// Sửa họ tên và số điện thoại, nằm trong bảng trượt.
class EditProfileForm extends ConsumerStatefulWidget {
  const EditProfileForm({super.key, required this.profile});

  final Profile profile;

  @override
  ConsumerState<EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends ConsumerState<EditProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.name);
  late final _phone = TextEditingController(text: widget.profile.phone);

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(profileViewModelProvider.notifier)
        .update(name: _name.text, phone: _phone.text);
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
            label: l10n.fullName,
            placeholder: l10n.fullNameHint,
            controller: _name,
            textCapitalization: TextCapitalization.words,
            validator: (value) => Validators.required(l10n, value),
          ),
          AppTextField(
            label: l10n.phoneNumber,
            controller: _phone,
            keyboardType: TextInputType.phone,
          ),
          AppButton(label: l10n.saveProfile, onPressed: _save),
        ],
      ),
    );
  }
}
