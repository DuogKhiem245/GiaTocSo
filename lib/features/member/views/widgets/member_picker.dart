import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_picker_field.dart';
import 'package:gia_toc_so/shared/widgets/app_search_field.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';

import '../../models/member.dart';
import 'member_avatar.dart';
import 'member_labels.dart';

/// Kết quả chọn: [member] là null khi người dùng bấm "Bỏ chọn".
typedef PickedMember = ({Member? member});

/// Tìm và chọn một thành viên, trả về null nếu huỷ.
Future<PickedMember?> showMemberPicker(
  BuildContext context, {
  required String title,
  required List<Member> members,
  bool canClear = false,
}) => showAppSheet<PickedMember>(
  context,
  title: title,
  child: _MemberPicker(members: members, canClear: canClear),
);

class _MemberPicker extends StatefulWidget {
  const _MemberPicker({required this.members, required this.canClear});

  final List<Member> members;
  final bool canClear;

  @override
  State<_MemberPicker> createState() => _MemberPickerState();
}

class _MemberPickerState extends State<_MemberPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final found = [
      for (final member in widget.members)
        if (member.name.toLowerCase().contains(_query)) member,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        AppSearchField(
          placeholder: l10n.memberSearchHint,
          onChanged: (value) =>
              setState(() => _query = value.trim().toLowerCase()),
        ),
        SizedBox(
          height: 280,
          child: found.isEmpty
              ? Center(child: Text(l10n.memberNotFound, style: text.bodySmall))
              : ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: found.length,
                  itemBuilder: (context, index) {
                    final member = found[index];
                    return CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                      onPressed: () =>
                          Navigator.of(context).pop((member: member)),
                      child: Row(
                        spacing: AppSpacing.md,
                        children: [
                          MemberAvatar(member: member, size: 44),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(member.name, style: text.labelLarge),
                                Text(member.place(l10n), style: text.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
        if (widget.canClear)
          AppSmallButton(
            label: l10n.clearChoice,
            onPressed: () => Navigator.of(context).pop((member: null)),
          ),
      ],
    );
  }
}

/// Ô chọn thành viên trong form.
class MemberPickerField extends StatelessWidget {
  const MemberPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.members,
    required this.onChanged,
  });

  final String label;
  final Member? value;
  final List<Member> members;
  final ValueChanged<Member?> onChanged;

  @override
  Widget build(BuildContext context) => AppPickerField(
    label: label,
    value: value?.nameWithGeneration(context.l10n) ?? context.l10n.chooseMember,
    onPressed: () async {
      final picked = await showMemberPicker(
        context,
        title: label,
        members: members,
        canClear: value != null,
      );
      if (picked != null) onChanged(picked.member);
    },
  );
}
