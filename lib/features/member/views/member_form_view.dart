// Screen 15 – Thêm thành viên. Mở kèm [member] là Screen 16 – Chỉnh sửa.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/core/utils/form_utils.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/features/settings/viewmodels/profile_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_picker_field.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

import '../models/member.dart';
import '../viewmodels/members_view_model.dart';
import 'widgets/birth_date_field.dart';
import 'widgets/delete_member_card.dart';
import 'widgets/member_labels.dart';
import 'widgets/member_lineage_card.dart';
import 'widgets/member_photo_card.dart';

class MemberFormView extends ConsumerStatefulWidget {
  const MemberFormView({super.key, this.member});

  /// Thành viên cần sửa, null là thêm mới.
  final Member? member;

  @override
  ConsumerState<MemberFormView> createState() => _MemberFormViewState();
}

class _MemberFormViewState extends ConsumerState<MemberFormView> {
  final _formKey = GlobalKey<FormState>();
  late final _member = widget.member;
  late final _name = TextEditingController(text: _member?.name);
  late final _nickname = TextEditingController(text: _member?.nickname);
  late final _birth = TextEditingController(
    text: _member?.birthDate?.dmy ?? _member?.birthYear?.toString(),
  );
  late final _deathYear = TextEditingController(
    text: _member?.deathYear?.toString(),
  );
  late final _homePlace = TextEditingController(text: _member?.homePlace);
  late final _residence = TextEditingController(text: _member?.residence);
  late final _occupation = TextEditingController(text: _member?.occupation);
  late final _bio = TextEditingController(text: _member?.bio);

  late Gender _gender = _member?.gender ?? Gender.male;
  bool _lunarBirth = false;
  late bool _birthYearOnly =
      _member?.birthDate == null && _member?.birthYear != null;
  late bool _deceased = _member?.deceased ?? false;
  late MemberVisibility _visibility =
      _member?.visibility ?? MemberVisibility.wholeClan;
  late MemberLineage _lineage = _initialLineage();

  /// Thêm mới thì gợi ý là con của người đang dùng app.
  MemberLineage _initialLineage() {
    if (_member != null) {
      return (
        fatherId: _member.fatherId,
        motherId: _member.motherId,
        spouseId: _member.spouseId,
        branch: _member.branch,
        generation: _member.generation,
      );
    }
    final me = ref.read(currentMemberProvider);
    final isFather = me?.gender != Gender.female;
    return (
      fatherId: isFather ? me?.id : me?.spouseId,
      motherId: isFather ? me?.spouseId : me?.id,
      spouseId: null,
      branch: me?.branch ?? 1,
      generation: me == null ? 1 : me.generation + 1,
    );
  }

  @override
  void dispose() {
    for (final controller in [
      _name,
      _nickname,
      _birth,
      _deathYear,
      _homePlace,
      _residence,
      _occupation,
      _bio,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  BirthInput? _readBirth() =>
      parseBirth(_birth.text, lunar: _lunarBirth, yearOnly: _birthYearOnly);

  String? _validateDeathYear(String value) {
    final l10n = context.l10n;
    final error = Validators.optionalYear(l10n, value);
    if (error != null) return error;
    final birth = _readBirth();
    final birthYear = birth?.date?.year ?? birth?.year;
    final deathYear = int.tryParse(value.trim());
    return birthYear != null && deathYear != null && deathYear < birthYear
        ? l10n.errorDeathYear
        : null;
  }

  void _save() {
    if (!validateForm(_formKey)) return;
    final birth = _readBirth()!;
    ref
        .read(membersViewModelProvider.notifier)
        .save(
          Member(
            id: _member?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
            name: _name.text.trim(),
            nickname: _nickname.text.trim(),
            gender: _gender,
            generation: _lineage.generation,
            branch: _lineage.branch,
            birthDate: birth.date,
            birthYearOnly: birth.year,
            deceased: _deceased,
            deathYear: _deceased ? int.tryParse(_deathYear.text.trim()) : null,
            homePlace: _homePlace.text.trim(),
            residence: _residence.text.trim(),
            occupation: _occupation.text.trim(),
            bio: _bio.text.trim(),
            photo: _member?.photo,
            fatherId: _lineage.fatherId,
            motherId: _lineage.motherId,
            spouseId: _lineage.spouseId,
            visibility: _visibility,
            updatedAt: DateTime.now(),
            updatedBy: ref.read(profileViewModelProvider).name,
          ),
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final updatedAt = _member?.updatedAt;
    return AppPage(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            AppBackHeader(
              title: _member == null ? l10n.addMember : l10n.editMember,
              subtitle: updatedAt == null
                  ? null
                  : l10n.lastUpdated(_member!.updatedBy, updatedAt.dmy),
            ),
            MemberPhotoCard(member: _member),
            AppSectionCard(
              title: _member == null ? l10n.basicInfo : l10n.personalInfo,
              children: [
                AppTextField(
                  label: l10n.memberName,
                  placeholder: l10n.memberNameHint,
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) => Validators.required(l10n, value),
                ),
                _TwoFields(
                  AppTextField(
                    label: l10n.nickname,
                    placeholder: l10n.nicknameHint,
                    controller: _nickname,
                    textCapitalization: TextCapitalization.words,
                  ),
                  AppSelectField(
                    label: l10n.gender,
                    value: _gender,
                    options: Gender.values,
                    labelOf: (value) => value.label(l10n),
                    onChanged: (value) => setState(() => _gender = value),
                  ),
                ),
                BirthDateField(
                  controller: _birth,
                  lunar: _lunarBirth,
                  yearOnly: _birthYearOnly,
                  onLunar: (value) => setState(() => _lunarBirth = value),
                  onYearOnly: (value) => setState(() => _birthYearOnly = value),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.xs,
                  children: [
                    Text(
                      l10n.memberStatus,
                      style: context.textTheme.labelMedium,
                    ),
                    AppChoices(
                      values: const [false, true],
                      labelOf: (value) => value ? l10n.deceased : l10n.living,
                      selected: _deceased,
                      layout: ChoiceLayout.equal,
                      onSelected: (value) => setState(() => _deceased = value),
                    ),
                  ],
                ),
                if (_deceased)
                  AppTextField(
                    label: l10n.deathYear,
                    placeholder: l10n.optional,
                    controller: _deathYear,
                    keyboardType: TextInputType.number,
                    validator: _validateDeathYear,
                  ),
              ],
            ),
            MemberLineageCard(
              member: _member,
              lineage: _lineage,
              onChanged: (value) => setState(() => _lineage = value),
            ),
            AppSectionCard(
              title: l10n.moreInfoAndPrivacy,
              children: [
                _TwoFields(
                  AppTextField(
                    label: l10n.homePlace,
                    placeholder: l10n.optional,
                    controller: _homePlace,
                    textCapitalization: TextCapitalization.words,
                  ),
                  AppTextField(
                    label: l10n.occupation,
                    placeholder: l10n.optional,
                    controller: _occupation,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                ),
                AppTextField(
                  label: l10n.residence,
                  placeholder: l10n.optional,
                  controller: _residence,
                  textCapitalization: TextCapitalization.words,
                ),
                AppTextField(
                  label: l10n.biography,
                  placeholder: l10n.biographyHint,
                  controller: _bio,
                  textCapitalization: TextCapitalization.sentences,
                  maxLines: 3,
                ),
                AppSelectField(
                  label: l10n.infoVisibility,
                  value: _visibility,
                  options: MemberVisibility.values,
                  labelOf: (value) => value.label(l10n),
                  onChanged: (value) => setState(() => _visibility = value),
                ),
              ],
            ),
            AppButton(
              label: _member == null ? l10n.addMember : l10n.saveChanges,
              onPressed: _save,
            ),
            if (_member != null) DeleteMemberCard(member: _member),
            AppGap.vSm,
          ],
        ),
      ),
    );
  }
}

/// Hai ô nằm cạnh nhau.
class _TwoFields extends StatelessWidget {
  const _TwoFields(this.left, this.right);

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.md,
    children: [
      Expanded(child: left),
      Expanded(child: right),
    ],
  );
}
