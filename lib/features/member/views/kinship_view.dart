// Screen 17 – Tra cứu vai vế.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/kinship.dart';
import '../models/member.dart';
import '../viewmodels/members_view_model.dart';
import 'widgets/kinship_path_card.dart';
import 'widgets/kinship_result_card.dart';
import 'widgets/kinship_member_card.dart';
import 'widgets/member_picker.dart';

class KinshipView extends ConsumerStatefulWidget {
  const KinshipView({super.key, this.memberB});

  /// Người cần tra chọn sẵn.
  final Member? memberB;

  @override
  ConsumerState<KinshipView> createState() => _KinshipViewState();
}

class _KinshipViewState extends ConsumerState<KinshipView> {
  Member? _a;
  Member? _b;

  /// Đã bấm tra cứu cho cặp đang chọn.
  bool _searched = false;

  @override
  void initState() {
    super.initState();
    final me = ref.read(currentMemberProvider);
    // Mở từ chính hồ sơ của mình thì để trống người thứ hai.
    if (widget.memberB?.id == me?.id) {
      _a = widget.memberB ?? me;
    } else {
      _a = me;
      _b = widget.memberB;
    }
    _searched = _a != null && _b != null;
  }

  Future<void> _pick({required bool first}) async {
    final other = first ? _b : _a;
    final picked = await showMemberPicker(
      context,
      title: first ? context.l10n.memberA : context.l10n.memberB,
      members: [
        for (final member in ref.read(membersViewModelProvider))
          if (member.id != other?.id) member,
      ],
    );
    if (picked == null) return;
    setState(() {
      if (first) {
        _a = picked.member;
      } else {
        _b = picked.member;
      }
      _searched = false;
    });
  }

  void _swap() => setState(() {
    final a = _a;
    _a = _b;
    _b = a;
  });

  void _search() {
    if (_a != null && _b != null) {
      setState(() => _searched = true);
      return;
    }
    showCupertinoDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        content: Text(context.l10n.chooseTwoMembers),
        actions: [
          CupertinoDialogAction(
            textStyle: TextStyle(color: context.highlightColor),
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l10n.ok),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final members = ref.watch(membersViewModelProvider);
    final me = ref.watch(currentMemberProvider);
    final (a, b) = (_a, _b);
    final showResult = _searched && a != null && b != null;
    final kinship = showResult ? findKinship(members, a, b) : null;
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: l10n.shortcutKinship),
          Column(
            spacing: AppSpacing.sm,
            children: [
              KinshipMemberCard(
                label: a != null && a.id == me?.id
                    ? l10n.memberAYou
                    : l10n.memberA,
                member: a,
                onPressed: () => _pick(first: true),
              ),
              AppIconButton(
                icon: Icons.swap_vert,
                label: l10n.swapMembers,
                onPressed: _swap,
              ),
              KinshipMemberCard(
                label: l10n.memberB,
                member: b,
                onPressed: () => _pick(first: false),
              ),
            ],
          ),
          AppButton(
            label: l10n.findKinship,
            icon: Icons.search,
            onPressed: _search,
          ),
          if (kinship != null) ...[
            KinshipResultCard(a: a!, b: b!, kinship: kinship),
            KinshipPathCard(a: a, b: b, kinship: kinship),
          ] else if (showResult)
            AppSectionCard(
              title: l10n.kinshipUnknown,
              spacing: AppSpacing.sm,
              children: [
                Text(
                  l10n.kinshipUnknownBody,
                  style: context.textTheme.bodyMedium,
                ),
              ],
            ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
