import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/member.dart';

/// Ảnh tròn của thành viên, chưa có ảnh thì hiện chữ cái đầu của tên.
/// Người đã khuất có thêm bông hoa ở góc.
class MemberAvatar extends StatelessWidget {
  const MemberAvatar({
    super.key,
    required this.member,
    this.size = 48,
    this.showDeceased = true,
  });

  final Member member;
  final double size;

  /// Hiện bông hoa nếu đã khuất.
  final bool showDeceased;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final badge = size * 0.42;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (member.photo != null)
            AvatarWidget(
              asset: member.photo!,
              size: size,
              borderRadius: AppRadius.fullAll,
            )
          else
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                shape: BoxShape.circle,
                border: Border.all(color: colors.outline),
              ),
              child: Text(
                member.name.split(' ').last.characters.first.toUpperCase(),
                textScaler: TextScaler.noScaling,
                style: context.textTheme.titleMedium!.copyWith(
                  color: context.highlightColor,
                  fontSize: size * 0.4,
                  height: 1,
                ),
              ),
            ),
          if (showDeceased && member.deceased)
            Positioned(
              right: -badge / 6,
              bottom: -badge / 6,
              child: Container(
                width: badge,
                height: badge,
                decoration: BoxDecoration(
                  color: colors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.outline),
                ),
                child: Icon(
                  Icons.local_florist,
                  size: badge * 0.6,
                  color: AppColors.accent,
                  semanticLabel: context.l10n.deceased,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
