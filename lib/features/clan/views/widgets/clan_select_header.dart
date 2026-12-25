import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/auth/repositories/auth_repository.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';

/// Lời chào và ảnh đại diện người dùng.
class ClanSelectHeader extends ConsumerWidget {
  const ClanSelectHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Row(
    spacing: AppSpacing.md,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.xs,
          children: [
            Text(
              context.l10n.greeting(ref.read(authRepositoryProvider).userName),
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              context.l10n.yourClans,
              style: context.textTheme.headlineLarge,
            ),
          ],
        ),
      ),
      const AvatarWidget(
        asset: AppAssets.avatar,
        size: 48,
        borderRadius: AppRadius.fullAll,
      ),
    ],
  );
}
