import 'package:flutter/services.dart';
import 'package:gia_toc_so/core/theme/app_border.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class ThemePreviewPage extends StatefulWidget {
  const ThemePreviewPage({super.key});

  @override
  State<ThemePreviewPage> createState() => _ThemePreviewPageState();
}

class _ThemePreviewPageState extends State<ThemePreviewPage> {
  bool? _dark;

  @override
  Widget build(BuildContext context) {
    final dark = _dark ?? Theme.of(context).brightness == Brightness.dark;
    final theme = dark ? AppTheme.dark : AppTheme.light;
    final colors = theme.colorScheme;
    return Theme(
      data: theme,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 16, 14),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Gia Tộc Số',
                              style: theme.textTheme.titleLarge!.copyWith(
                                color: colors.primary,
                              ),
                            ),
                          ),
                          Tooltip(
                            message: dark
                                ? 'Chuyển sang sáng'
                                : 'Chuyển sang tối',
                            child: FilledButton.icon(
                              icon: Icon(
                                dark
                                    ? Icons.light_mode_outlined
                                    : Icons.dark_mode_outlined,
                                size: 18,
                              ),
                              label: Text(dark ? 'Bật sáng' : 'Bật tối'),
                              onPressed: () => setState(() => _dark = !dark),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: colors.outline),
                      ),
                      child: TabBar(
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicator: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        dividerHeight: 0,
                        labelColor: colors.onSurface,
                        unselectedLabelColor: colors.onSurfaceVariant,
                        labelPadding: EdgeInsets.zero,
                        tabs: const [
                          Tab(text: 'Bảng màu'),
                          Tab(text: 'Cỡ chữ'),
                        ],
                      ),
                    ),
                    const Expanded(
                      child: TabBarView(children: [_Colors(), _Typography()]),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Colors extends StatelessWidget {
  const _Colors();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final groups = {
      'Màu chủ đạo': {
        'primary': colors.primary,
        'primaryContainer': colors.primaryContainer,
      },
      'Màu nhấn': {'accent': AppColors.accent},
      'Nền và bề mặt': {
        'background': theme.scaffoldBackgroundColor,
        'surface': colors.surface,
      },
      'Trạng thái': {
        'success': AppColors.success,
        'warning': AppColors.warning,
        'error': AppColors.error,
        'info': AppColors.info,
      },
      'Màu chữ': {
        'onSurface': colors.onSurface,
        'onSurfaceVariant': colors.onSurfaceVariant,
        'primary': colors.primary,
        'onPrimary': colors.onPrimary,
      },
      'Đường viền': {'border': colors.outline},
    };
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - 32;
        final columns =
            ((width + 12) /
                    (MediaQuery.textScalerOf(context).scale(13) * 11 + 12))
                .floor()
                .clamp(1, 4);
        return ListView(
          key: const PageStorageKey('colors'),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            Text(
              'Chạm vào mẫu màu để sao chép mã HEX.',
              style: theme.textTheme.bodySmall,
            ),
            for (final group in groups.entries) ...[
              Padding(
                padding: const EdgeInsets.only(top: 22, bottom: 10),
                child: Text(group.key, style: theme.textTheme.titleMedium),
              ),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final entry in group.value.entries)
                    SizedBox(
                      width: (width + 12) / columns - 12,
                      child: _Swatch(name: entry.key, color: entry.value),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            const _BorderSample(name: 'thin', width: AppBorderWidth.thin),
            const SizedBox(height: 12),
            const _BorderSample(name: 'strong', width: AppBorderWidth.strong),
          ],
        );
      },
    );
  }
}

class _BorderSample extends StatelessWidget {
  const _BorderSample({required this.name, required this.width});
  final String name;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(color: theme.colorScheme.outline, width: width),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '$name  ·  ${width.round()}px',
        style: theme.textTheme.labelMedium,
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.name, required this.color});
  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hex =
        '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          await Clipboard.setData(ClipboardData(text: hex));
          if (!context.mounted) return;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('Đã sao chép $hex'),
                duration: const Duration(seconds: 1),
              ),
            );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Ink(color: color, height: 76, width: double.infinity),
            Divider(height: 1, color: colors.outline),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: theme.textTheme.labelMedium),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(hex, style: theme.textTheme.bodySmall),
                      ),
                      Icon(
                        Icons.copy_rounded,
                        size: 14,
                        color: colors.onSurfaceVariant,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Typography extends StatelessWidget {
  const _Typography();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = theme.textTheme;
    final colors = theme.colorScheme;
    final styles = {
      'displayLg': t.displayLarge!,
      'headlineLg': t.headlineLarge!,
      'titleLg': t.titleLarge!,
      'titleMd': t.titleMedium!,
      'bodyLg': t.bodyLarge!,
      'bodyMd': t.bodyMedium!,
      'labelLg': t.labelLarge!,
      'labelMd': t.labelMedium!,
      'caption': t.bodySmall!,
    };
    return ListView(
      key: const PageStorageKey('typography'),
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
      children: [
        Text('Noto Serif', style: t.titleLarge),
        const SizedBox(height: 12),
        for (final MapEntry(key: name, value: style) in styles.entries)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border.all(color: colors.outline),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      name,
                      style: t.labelMedium!.copyWith(color: colors.primary),
                    ),
                    Text(
                      'Cỡ ${style.fontSize!.round()}  ·  Dòng ${(style.height! * style.fontSize!).round()}  ·  Đậm ${style.fontWeight!.value}',
                      style: t.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text('Cội nguồn dòng họ', style: style),
              ],
            ),
          ),
      ],
    );
  }
}
