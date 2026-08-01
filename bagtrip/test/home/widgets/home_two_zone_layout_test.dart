// Brightness-aware home header zone: after signup the idle home used to be
// painted ColorName.primaryDark regardless of theme, reading as forced dark
// mode. The header background and greeting text must now follow the theme.
import 'package:bagtrip/design/app_colors.dart';
import 'package:bagtrip/design/app_theme.dart';
import 'package:bagtrip/home/widgets/home_greeting_header.dart';
import 'package:bagtrip/home/widgets/home_two_zone_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/pump_widget.dart';

void main() {
  Future<void> pumpLayout(WidgetTester tester, {required ThemeData theme}) {
    return pumpLocalized(
      tester,
      const HomeTwoZoneLayout(
        greeting: 'Bonjour Yanis',
        subtitle: 'Pret pour le prochain voyage ?',
        bottomChildren: [SizedBox(height: 40)],
      ),
      theme: theme,
    );
  }

  ColoredBox layoutBackground(WidgetTester tester) {
    return tester.widget<ColoredBox>(
      find
          .descendant(
            of: find.byType(HomeTwoZoneLayout),
            matching: find.byType(ColoredBox),
          )
          .first,
    );
  }

  Color? greetingColor(WidgetTester tester) {
    final text = tester.widget<Text>(find.text('Bonjour Yanis'));
    return text.style?.color;
  }

  group('HomeTwoZoneLayout brightness-aware header', () {
    testWidgets('light theme paints the light header zone', (tester) async {
      await pumpLayout(tester, theme: AppTheme.light());
      await tester.pump();

      expect(
        layoutBackground(tester).color,
        AppColors.homeHeaderBackgroundOf(Brightness.light),
      );
      expect(
        layoutBackground(tester).color,
        isNot(AppColors.primaryDark),
      );
      expect(
        greetingColor(tester),
        AppColors.homeHeaderForegroundOf(Brightness.light),
      );
    });

    testWidgets('dark theme keeps the navy header zone', (tester) async {
      await pumpLayout(tester, theme: AppTheme.dark());
      await tester.pump();

      expect(
        layoutBackground(tester).color,
        AppColors.homeHeaderBackgroundOf(Brightness.dark),
      );
      expect(layoutBackground(tester).color, AppColors.primaryDark);
      expect(
        greetingColor(tester),
        AppColors.homeHeaderForegroundOf(Brightness.dark),
      );
    });

    testWidgets('greeting subtitle uses the muted header color', (
      tester,
    ) async {
      await pumpLayout(tester, theme: AppTheme.light());
      await tester.pump();

      final subtitle = tester.widget<Text>(
        find.text('Pret pour le prochain voyage ?'),
      );
      expect(
        subtitle.style?.color,
        AppColors.homeHeaderMutedOf(Brightness.light),
      );
      expect(find.byType(HomeGreetingHeader), findsOneWidget);
    });
  });
}
