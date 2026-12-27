// Ô tìm kiếm dùng chung.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.placeholder,
    required this.onChanged,
    this.autofocus = false,
  });

  final String placeholder;
  final ValueChanged<String> onChanged;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final text = context.textTheme;
    return CupertinoTextField(
      onChanged: onChanged,
      autofocus: autofocus,
      autocorrect: false,
      textInputAction: TextInputAction.search,
      clearButtonMode: OverlayVisibilityMode.editing,
      style: text.bodyMedium,
      placeholder: placeholder,
      placeholderStyle: text.bodyMedium!.copyWith(
        color: colors.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      cursorColor: colors.primary,
      padding: const EdgeInsets.all(AppSpacing.md),
      prefix: Padding(
        padding: const EdgeInsets.only(left: AppSpacing.md),
        child: Icon(Icons.search, size: 20, color: colors.onSurfaceVariant),
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: colors.outline),
      ),
    );
  }
}
