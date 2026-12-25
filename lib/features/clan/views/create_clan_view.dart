// Screen 08 – Tạo gia tộc.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/form_utils.dart';
import 'package:gia_toc_so/features/main_navigation/views/main_tabs_view.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';

import '../viewmodels/clans_view_model.dart';
import 'widgets/admin_hint.dart';
import 'widgets/clan_info_form.dart';
import 'widgets/clan_privacy_section.dart';
import 'widgets/crest_upload_card.dart';

class CreateClanView extends ConsumerStatefulWidget {
  const CreateClanView({super.key});

  @override
  ConsumerState<CreateClanView> createState() => _CreateClanViewState();
}

class _CreateClanViewState extends ConsumerState<CreateClanView> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _surname = TextEditingController();
  final _year = TextEditingController();
  final _hometown = TextEditingController();
  final _rootPerson = TextEditingController();
  final _about = TextEditingController();
  bool _allowRequests = true;

  @override
  void dispose() {
    _name.dispose();
    _surname.dispose();
    _year.dispose();
    _hometown.dispose();
    _rootPerson.dispose();
    _about.dispose();
    super.dispose();
  }

  // TODO: lưu cả họ, năm, người gốc, giới thiệu, quyền riêng tư khi có API.
  void _submit() {
    if (!validateForm(_formKey)) return;
    ref
        .read(clansViewModelProvider.notifier)
        .create(name: _name.text, hometown: _hometown.text);
    context.pushAndClear(const MainTabsView());
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: context.l10n.createClanTitle),
          const CrestUploadCard(),
          ClanInfoForm(
            formKey: _formKey,
            name: _name,
            surname: _surname,
            year: _year,
            hometown: _hometown,
            rootPerson: _rootPerson,
            about: _about,
          ),
          ClanPrivacySection(
            allowRequests: _allowRequests,
            onChanged: (value) => setState(() => _allowRequests = value),
          ),
          const AdminHint(),
          AppButton(label: context.l10n.createClan, onPressed: _submit),
          AppGap.vSm,
        ],
      ),
    );
  }
}
