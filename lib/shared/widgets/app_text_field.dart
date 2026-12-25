// Ô nhập dùng chung: nhãn, gợi ý, ẩn/hiện mật khẩu, báo lỗi.
// Đặt trong Form để kiểm tra bằng formKey.currentState!.validate().

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.placeholder,
    this.labelTrailing,
    this.validator,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onSubmitted,
    this.password = false,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final String? placeholder;

  /// Phần nằm bên phải nhãn, ví dụ "Quên mật khẩu?".
  final Widget? labelTrailing;
  final String? Function(String value)? validator;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final VoidCallback? onSubmitted;
  final bool password;
  final int maxLines;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure = widget.password;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final text = context.textTheme;
    final multiline = widget.maxLines > 1;
    return FormField<String>(
      validator: (_) => widget.validator?.call(widget.controller.text),
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xs,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(widget.label, style: text.labelMedium),
              if (widget.labelTrailing != null)
                _SkipOnNext(child: widget.labelTrailing!),
            ],
          ),
          CupertinoTextField(
            controller: widget.controller,
            // Đang báo lỗi thì kiểm tra lại ngay khi người dùng sửa.
            onChanged: (_) {
              if (field.hasError) field.validate();
            },
            onSubmitted: (_) => widget.onSubmitted?.call(),
            obscureText: _obscure,
            autocorrect: false,
            keyboardType: multiline
                ? TextInputType.multiline
                : widget.keyboardType,
            textInputAction: multiline
                ? TextInputAction.newline
                : widget.textInputAction,
            textCapitalization: widget.textCapitalization,
            autofillHints: widget.autofillHints,
            maxLines: widget.maxLines,
            minLines: widget.maxLines,
            style: text.bodyMedium,
            placeholder: widget.placeholder,
            placeholderStyle: text.bodyMedium!.copyWith(
              color: colors.onSurfaceVariant.withValues(alpha: 0.7),
            ),
            cursorColor: colors.primary,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.theme.scaffoldBackgroundColor,
              borderRadius: AppRadius.mdAll,
              border: Border.all(
                color: field.hasError ? colors.error : colors.outline,
              ),
            ),
            suffix: widget.password
                ? _SkipOnNext(
                    child: CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size.square(44),
                      onPressed: () => setState(() => _obscure = !_obscure),
                      child: Icon(
                        _obscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 20,
                        color: colors.onSurfaceVariant,
                        semanticLabel: _obscure
                            ? context.l10n.showPassword
                            : context.l10n.hidePassword,
                      ),
                    ),
                  )
                : null,
          ),
          if (field.hasError)
            Text(
              field.errorText!,
              style: text.bodySmall!.copyWith(color: colors.error),
            ),
        ],
      ),
    );
  }
}

/// Phím "Tiếp" trên bàn phím bỏ qua nút này, nhảy thẳng sang ô nhập kế.
class _SkipOnNext extends StatelessWidget {
  const _SkipOnNext({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    descendantsAreTraversable: false,
    child: child,
  );
}
