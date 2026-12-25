// Độ dày viền chuẩn, luôn cùng một màu context.colorScheme.outline.
// Dùng: Border.all(color: context.colorScheme.outline, width: AppBorderWidth.strong)

abstract final class AppBorderWidth {
  /// 1px: viền mặc định.
  static const double thin = 1;

  /// 2px: viền đậm nét.
  static const double strong = 2;
}
