import 'package:material_ui/material_ui.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gia_toc_so/features/theme_preview/theme_preview_page.dart';

void main() {
  testWidgets('Preview both palettes and text styles', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: ThemePreviewPage()));
    expect(find.text('#F3DDD6'), findsOneWidget);
    await tester.tap(find.byTooltip('Chuyển sang tối'));
    await tester.pumpAndSettle();
    expect(find.text('#4A2A2D'), findsOneWidget);
    await tester.tap(find.text('Cỡ chữ'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cỡ 32'), findsOneWidget);
    Color? sampleColor() =>
        tester.widget<Text>(find.text('Cội nguồn dòng họ').first).style?.color;
    expect(sampleColor(), AppDarkColors.onSurface);
    await tester.tap(find.text('Bật sáng'));
    await tester.pumpAndSettle();
    expect(sampleColor(), AppColors.onSurface);
  });
}
