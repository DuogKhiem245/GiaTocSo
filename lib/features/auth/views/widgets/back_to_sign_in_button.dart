import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

class BackToSignInButton extends StatelessWidget {
  const BackToSignInButton({super.key});

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
    onPressed: () => Navigator.of(context).pop(),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs,
      children: [
        Icon(Icons.arrow_back, size: 18, color: context.colorScheme.primary),
        Flexible(
          child: Text(
            context.l10n.backToSignIn,
            style: context.textTheme.labelLarge!.copyWith(
              color: context.colorScheme.primary,
            ),
          ),
        ),
      ],
    ),
  );
}
