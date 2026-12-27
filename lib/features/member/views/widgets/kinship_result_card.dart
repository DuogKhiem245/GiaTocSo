import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';

import '../../models/kinship.dart';
import '../../models/member.dart';
import '../../viewmodels/members_view_model.dart';

/// A gọi B là gì, vì sao, và chiều ngược lại.
class KinshipResultCard extends ConsumerWidget {
  const KinshipResultCard({
    super.key,
    required this.a,
    required this.b,
    required this.kinship,
  });

  final Member a;
  final Member b;
  final Kinship kinship;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final isYou = ref.watch(currentMemberProvider)?.id == a.id;
    final aName = isYou ? l10n.youInSentence : a.name;
    final parent = kinship.parent;
    final explain = parent == null
        ? l10n.kinshipOwn(aName, b.name, kinship.term.toLowerCase())
        : (parent.gender == Gender.female
              ? l10n.kinshipViaMother
              : l10n.kinshipViaFather)(
            aName,
            b.name,
            kinship.parentTerm!.toLowerCase(),
            parent.name,
            b.generation,
            b.branch,
          );
    return AppCard(
      highlighted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            isYou ? l10n.youCall(b.name) : l10n.memberCalls(a.name, b.name),
            style: text.bodySmall,
          ),
          Text(
            kinship.term,
            style: text.displayLarge!.copyWith(color: context.highlightColor),
          ),
          AppGap.vSm,
          Text(explain, style: text.bodyMedium),
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            color: context.colorScheme.outline,
          ),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: AppSpacing.lg,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(l10n.reverseWay, style: text.bodySmall),
              Text(
                isYou
                    ? l10n.callsYou(kinship.reverse)
                    : l10n.callsOther(a.name, kinship.reverse),
                style: text.labelMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
