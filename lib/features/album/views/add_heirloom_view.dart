// Screen 23 – Thêm kỷ vật.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/form_utils.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/settings/viewmodels/profile_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_picker_field.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/heirloom.dart';
import '../viewmodels/albums_view_model.dart';
import 'widgets/heirloom_labels.dart';
import 'widgets/heirloom_upload_card.dart';

/// Ai xem được kỷ vật.
enum _Visibility { wholeClan, branch, tagged }

class AddHeirloomView extends ConsumerStatefulWidget {
  const AddHeirloomView({super.key, this.albumId});

  /// Album chọn sẵn.
  final String? albumId;

  @override
  ConsumerState<AddHeirloomView> createState() => _AddHeirloomViewState();
}

class _AddHeirloomViewState extends ConsumerState<AddHeirloomView> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _tags = TextEditingController();

  HeirloomType _type = HeirloomType.photo;
  DateTime _date = DateTime.now();
  _Visibility _visibility = _Visibility.wholeClan;
  late String _albumId =
      widget.albumId ?? ref.read(albumsViewModelProvider).albums.first.id;

  @override
  void dispose() {
    for (final controller in [_title, _description, _tags]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pickMonth() async {
    final picked = await showDateSheet(
      context,
      title: context.l10n.dateOrPeriod,
      initial: _date,
      mode: CupertinoDatePickerMode.monthYear,
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    if (!validateForm(_formKey)) return;
    ref
        .read(albumsViewModelProvider.notifier)
        .addHeirloom(
          Heirloom(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            albumId: _albumId,
            type: _type,
            title: _title.text.trim(),
            description: _description.text.trim(),
            image: AppAssets.banhTet, // TODO: ảnh người dùng chọn
            author: ref.read(profileViewModelProvider).name,
            date: _date,
          ),
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final albums = ref.watch(albumsViewModelProvider).albums;
    final (:clans, :activeId) = ref.watch(clansViewModelProvider);
    final members =
        clans.where((clan) => clan.id == activeId).firstOrNull?.memberCount ??
        1;
    return AppPage(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            AppBackHeader(title: l10n.addHeirloom),
            Text(l10n.heirloomType, style: text.labelLarge),
            AppChoices(
              values: HeirloomType.values,
              labelOf: (type) => type.label(l10n),
              iconOf: (type) => type.icon,
              selected: _type,
              layout: ChoiceLayout.equal,
              onSelected: (type) => setState(() => _type = type),
            ),
            const HeirloomUploadCard(),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.lg,
                children: [
                  AppTextField(
                    label: l10n.heirloomTitle,
                    placeholder: l10n.heirloomTitleHint,
                    controller: _title,
                    textCapitalization: TextCapitalization.sentences,
                    validator: (value) => Validators.required(l10n, value),
                  ),
                  AppTextField(
                    label: l10n.heirloomStory,
                    placeholder: l10n.heirloomStoryHint,
                    controller: _description,
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: 3,
                  ),
                  AppPickerField(
                    label: l10n.dateOrPeriod,
                    value: l10n.monthYearShort(_date.month, '${_date.year}'),
                    icon: Icons.calendar_today_outlined,
                    onPressed: _pickMonth,
                  ),
                  AppSelectField(
                    label: l10n.chooseAlbum,
                    value: _albumId,
                    options: [for (final album in albums) album.id],
                    labelOf: (id) =>
                        albums.firstWhere((album) => album.id == id).name,
                    onChanged: (id) => setState(() => _albumId = id),
                  ),
                  AppTextField(
                    label: l10n.tagMembers,
                    placeholder: l10n.tagMembersHint,
                    controller: _tags,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                  ),
                  AppSelectField(
                    label: l10n.visibility,
                    value: _visibility,
                    options: _Visibility.values,
                    labelOf: (value) => switch (value) {
                      _Visibility.wholeClan => l10n.audienceClan(members),
                      _Visibility.branch => l10n.audienceBranch,
                      _Visibility.tagged => l10n.visibilityTagged,
                    },
                    onChanged: (value) => setState(() => _visibility = value),
                  ),
                ],
              ),
            ),
            AppButton(label: l10n.saveHeirloom, onPressed: _save),
            AppGap.vSm,
          ],
        ),
      ),
    );
  }
}
