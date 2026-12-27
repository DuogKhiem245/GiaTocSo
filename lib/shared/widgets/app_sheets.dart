// Bảng trượt từ dưới lên dùng chung: chọn trong danh sách, chọn ngày, nhập chữ.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/validators.dart';

import 'app_button.dart';
import 'app_text_field.dart';

/// Mở bảng trượt có tiêu đề, tự nâng lên khi hiện bàn phím.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required String title,
  required Widget child,
}) => showCupertinoModalPopup<T>(
  context: context,
  builder: (context) => _Sheet(title: title, child: child),
);

/// Chọn một giá trị trong danh sách, trả về null nếu huỷ.
Future<T?> showOptions<T>(
  BuildContext context, {
  required String title,
  required List<T> options,
  required String Function(T value) labelOf,
}) => showCupertinoModalPopup<T>(
  context: context,
  builder: (context) {
    final style = context.textTheme.bodyLarge;
    return CupertinoActionSheet(
      title: Text(title),
      actions: [
        for (final option in options)
          CupertinoActionSheetAction(
            onPressed: () => Navigator.of(context).pop(option),
            child: Text(labelOf(option), style: style),
          ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.cancel, style: style),
      ),
    );
  },
);

/// Chọn ngày, giờ hoặc tháng, trả về null nếu huỷ.
Future<DateTime?> showDateSheet(
  BuildContext context, {
  required String title,
  required DateTime initial,
  CupertinoDatePickerMode mode = CupertinoDatePickerMode.date,
}) {
  var picked = initial;
  return showAppSheet<DateTime>(
    context,
    title: title,
    child: Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 200,
            child: CupertinoDatePicker(
              mode: mode,
              use24hFormat: true,
              initialDateTime: initial,
              onDateTimeChanged: (date) => picked = date,
            ),
          ),
          AppButton(
            label: context.l10n.choose,
            onPressed: () => Navigator.of(context).pop(picked),
          ),
        ],
      ),
    ),
  );
}

class _Sheet extends StatelessWidget {
  const _Sheet({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => DefaultTextStyle(
    style: context.textTheme.bodyMedium!,
    child: Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 560),
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageX,
              AppSpacing.xl,
              AppSpacing.pageX,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.lg,
              children: [
                Text(title, style: context.textTheme.titleLarge),
                child,
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// Nhập một đoạn chữ, trả về null nếu huỷ.
Future<String?> showTextSheet(
  BuildContext context, {
  required String title,
  required String label,
  required String hint,
  required String buttonLabel,
  int maxLines = 1,
}) => showAppSheet<String>(
  context,
  title: title,
  child: _TextSheet(
    label: label,
    hint: hint,
    buttonLabel: buttonLabel,
    maxLines: maxLines,
  ),
);

class _TextSheet extends StatefulWidget {
  const _TextSheet({
    required this.label,
    required this.hint,
    required this.buttonLabel,
    required this.maxLines,
  });

  final String label;
  final String hint;
  final String buttonLabel;
  final int maxLines;

  @override
  State<_TextSheet> createState() => _TextSheetState();
}

class _TextSheetState extends State<_TextSheet> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop(_controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        AppTextField(
          label: widget.label,
          placeholder: widget.hint,
          controller: _controller,
          maxLines: widget.maxLines,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          onSubmitted: _submit,
          validator: (value) => Validators.required(context.l10n, value),
        ),
        AppButton(label: widget.buttonLabel, onPressed: _submit),
      ],
    ),
  );
}
