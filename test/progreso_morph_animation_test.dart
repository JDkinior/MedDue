import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/widgets/reports/animated_progress_widgets.dart';

void main() {
  group('AnimatedMetricNumber', () {
    testWidgets('renders initial value immediately without 0 flicker', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AnimatedMetricNumber(
              value: 85,
              formatter: (v) => '${v.round()}%',
            ),
          ),
        ),
      );

      expect(find.text('85%'), findsOneWidget);
    });

    testWidgets('interpolates smoothly between values across frames', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AnimatedMetricNumber(
              value: 0,
              formatter: (v) => '${v.round()}%',
              duration: const Duration(milliseconds: 300),
            ),
          ),
        ),
      );
      expect(find.text('0%'), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AnimatedMetricNumber(
              value: 100,
              formatter: (v) => '${v.round()}%',
              duration: const Duration(milliseconds: 300),
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 100));
      final midText = tester.widget<Text>(find.byType(Text)).data!;
      final midVal = int.parse(midText.replaceAll('%', ''));
      expect(midVal, greaterThan(0));
      expect(midVal, lessThan(100));

      await tester.pumpAndSettle();
      expect(find.text('100%'), findsOneWidget);
    });

    testWidgets('snaps immediately when disableAnimations is true', (tester) async {
      Widget buildWith(double value) => MaterialApp(
            home: MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: Scaffold(
                body: AnimatedMetricNumber(
                  value: value,
                  formatter: (v) => '${v.round()}',
                ),
              ),
            ),
          );

      await tester.pumpWidget(buildWith(10));
      expect(find.text('10'), findsOneWidget);

      await tester.pumpWidget(buildWith(50));
      await tester.pump();
      expect(find.text('50'), findsOneWidget);
    });
  });

  group('AnimatedSegmentRing', () {
    testWidgets('morphs on add, remove, and rapid mid-flight updates', (tester) async {
      Widget buildRing(List<RingSegment> segments) => MaterialApp(
            home: Scaffold(
              body: Center(
                child: AnimatedSegmentRing(
                  segments: segments,
                  trackColor: Colors.grey.shade200,
                ),
              ),
            ),
          );

      await tester.pumpWidget(buildRing(const [
        RingSegment(value: 4, color: Colors.green, status: DoseStatus.tomada),
      ]));
      expect(find.byType(CustomPaint), findsWidgets);

      // Add a new segment
      await tester.pumpWidget(buildRing(const [
        RingSegment(value: 6, color: Colors.green, status: DoseStatus.tomada),
        RingSegment(value: 2, color: Colors.red, status: DoseStatus.omitida),
      ]));
      await tester.pump(const Duration(milliseconds: 80));

      // Rapid mid-flight change removing one segment and adding another
      await tester.pumpWidget(buildRing(const [
        RingSegment(value: 3, color: Colors.green, status: DoseStatus.tomada),
        RingSegment(value: 5, color: Colors.orange, status: DoseStatus.aplazada),
      ]));
      await tester.pump(const Duration(milliseconds: 80));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });

    testWidgets('respects disableAnimations', (tester) async {
      Widget buildRing(List<RingSegment> segments) => MaterialApp(
            home: MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: Scaffold(
                body: Center(
                  child: AnimatedSegmentRing(
                    segments: segments,
                    trackColor: Colors.grey.shade200,
                  ),
                ),
              ),
            ),
          );

      await tester.pumpWidget(buildRing(const [
        RingSegment(value: 2, color: Colors.green, status: DoseStatus.tomada),
      ]));
      await tester.pumpWidget(buildRing(const [
        RingSegment(value: 8, color: Colors.green, status: DoseStatus.tomada),
        RingSegment(value: 2, color: Colors.red, status: DoseStatus.omitida),
      ]));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('departing aplazada segment stays in canonical order and fades in place', (tester) async {
      Widget buildRing(List<RingSegment> segments) => MaterialApp(
            home: Scaffold(
              body: Center(
                child: AnimatedSegmentRing(
                  segments: segments,
                  trackColor: Colors.grey.shade200,
                ),
              ),
            ),
          );

      // Año: [tomada, aplazada, notificada, omitida]
      await tester.pumpWidget(buildRing(const [
        RingSegment(value: 126, color: Colors.green, status: DoseStatus.tomada),
        RingSegment(value: 10, color: Colors.orange, status: DoseStatus.aplazada),
        RingSegment(value: 12, color: Colors.amber, status: DoseStatus.notificada),
        RingSegment(value: 34, color: Colors.red, status: DoseStatus.omitida),
      ]));

      // Mes: [tomada, notificada, omitida] (aplazada removed)
      await tester.pumpWidget(buildRing(const [
        RingSegment(value: 4, color: Colors.green, status: DoseStatus.tomada),
        RingSegment(value: 1, color: Colors.amber, status: DoseStatus.notificada),
        RingSegment(value: 1, color: Colors.red, status: DoseStatus.omitida),
      ]));

      await tester.pump(const Duration(milliseconds: 80));
      final customPaint = tester.widget<CustomPaint>(
        find.descendant(
          of: find.byType(AnimatedSegmentRing),
          matching: find.byType(CustomPaint),
        ),
      );
      final painter = customPaint.painter! as SegmentRingPainter;
      expect(
        painter.segments.map((s) => s.status).toList(),
        equals([
          DoseStatus.tomada,
          DoseStatus.aplazada,
          DoseStatus.notificada,
          DoseStatus.omitida,
        ]),
      );
      final earlyAplazada = painter.segments[1];
      expect(earlyAplazada.presence, lessThan(1.0));
      expect(earlyAplazada.presence, greaterThan(0.0));

      // Advance further: presence and normalized value continue decreasing in place
      await tester.pump(const Duration(milliseconds: 100));
      final midPaint = tester.widget<CustomPaint>(
        find.descendant(
          of: find.byType(AnimatedSegmentRing),
          matching: find.byType(CustomPaint),
        ),
      );
      final midPainter = midPaint.painter! as SegmentRingPainter;
      expect(midPainter.segments[1].status, DoseStatus.aplazada);
      expect(midPainter.segments[1].presence, lessThan(earlyAplazada.presence));
      expect(midPainter.segments[1].value, lessThan(earlyAplazada.value));

      await tester.pumpAndSettle();
      final finalPaint = tester.widget<CustomPaint>(
        find.descendant(
          of: find.byType(AnimatedSegmentRing),
          matching: find.byType(CustomPaint),
        ),
      );
      final finalPainter = finalPaint.painter! as SegmentRingPainter;
      expect(
        finalPainter.segments.map((s) => s.status).toList(),
        equals([
          DoseStatus.tomada,
          DoseStatus.notificada,
          DoseStatus.omitida,
        ]),
      );
    });
  });

  group('AnimatedSegmentedBar', () {
    testWidgets('renders and animates across zero, partial, and full states', (tester) async {
      Widget buildBar({
        required int tomadas,
        required int omitidas,
        required int notificadas,
        required int aplazadas,
        required int programadas,
      }) =>
          MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 240,
                child: AnimatedSegmentedBar(
                  tomadas: tomadas,
                  omitidas: omitidas,
                  notificadas: notificadas,
                  aplazadas: aplazadas,
                  programadas: programadas,
                  trackColor: Colors.grey.shade200,
                  takenColor: Colors.green,
                  missedColor: Colors.red,
                  notifiedColor: Colors.amber,
                  snoozedColor: Colors.orange,
                ),
              ),
            ),
          );

      // Zero state
      await tester.pumpWidget(buildBar(
        tomadas: 0,
        omitidas: 0,
        notificadas: 0,
        aplazadas: 0,
        programadas: 0,
      ));
      expect(tester.takeException(), isNull);

      // Partial state
      await tester.pumpWidget(buildBar(
        tomadas: 3,
        omitidas: 1,
        notificadas: 1,
        aplazadas: 0,
        programadas: 10,
      ));
      await tester.pump(const Duration(milliseconds: 100));

      // Full state
      await tester.pumpWidget(buildBar(
        tomadas: 8,
        omitidas: 1,
        notificadas: 0,
        aplazadas: 1,
        programadas: 10,
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
