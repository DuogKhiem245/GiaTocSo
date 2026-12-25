import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';

/// Đường kẻ có chữ ở giữa và hai nút Google, Apple.
class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Container(height: 1, color: context.colorScheme.outline),
    );
    return Column(
      spacing: AppSpacing.lg,
      children: [
        Row(
          spacing: AppSpacing.md,
          children: [
            line,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall,
              ),
            ),
            line,
          ],
        ),
        Row(
          spacing: AppSpacing.md,
          children: [
            Expanded(
              child: _SocialButton(
                label: 'Google',
                logo: Image.asset(AppAssets.google, width: 16, height: 16),
              ),
            ),
            Expanded(
              child: _SocialButton(
                label: 'Apple',
                logo: Image.asset(
                  AppAssets.apple,
                  width: 16,
                  height: 16,
                  color: context.colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.label, required this.logo});

  final String label;
  final Widget logo;

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: () => showComingSoon(context),
    child: Container(
      height: 48,
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: context.colorScheme.outline),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.sm,
        children: [
          logo,
          Flexible(child: Text(label, style: context.textTheme.labelMedium)),
        ],
      ),
    ),
  );
}
