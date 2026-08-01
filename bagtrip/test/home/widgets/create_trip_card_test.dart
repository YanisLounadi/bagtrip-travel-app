// The white-glow `lightShadow` variant of CreateTripCard was designed for the
// navy home header. Now that the light-mode header is light, the glow (white
// border + white box shadows) must only render under a dark theme.
import 'package:bagtrip/design/app_theme.dart';
import 'package:bagtrip/home/widgets/create_trip_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/pump_widget.dart';

void main() {
  Future<void> pumpCard(WidgetTester tester, {required ThemeData theme}) {
    return pumpLocalized(
      tester,
      const SingleChildScrollView(
        child: CreateTripCard(isFirstTrip: true, lightShadow: true),
      ),
      theme: theme,
    );
  }

  BoxDecoration cardDecoration(WidgetTester tester) {
    final container = tester.widget<Container>(
      find
          .descendant(
            of: find.byType(CreateTripCard),
            matching: find.byType(Container),
          )
          .first,
    );
    return container.decoration! as BoxDecoration;
  }

  group('CreateTripCard lightShadow gating', () {
    testWidgets('dark theme renders the white glow border', (tester) async {
      await pumpCard(tester, theme: AppTheme.dark());
      await tester.pump();

      final decoration = cardDecoration(tester);
      expect(decoration.border, isNotNull);
      expect(
        decoration.boxShadow,
        everyElement(
          isA<BoxShadow>().having(
            (s) => s.color.r,
            'white-based shadow',
            1.0,
          ),
        ),
      );
    });

    testWidgets('light theme falls back to the regular dark shadow', (
      tester,
    ) async {
      await pumpCard(tester, theme: AppTheme.light());
      await tester.pump();

      final decoration = cardDecoration(tester);
      expect(decoration.border, isNull);
      expect(decoration.boxShadow, hasLength(1));
      expect(decoration.boxShadow!.single.color, const Color(0x1A0E1A2B));
    });
  });
}
