import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/models/tratamiento.dart';

void main() {
  Tratamiento buildTreatment({
    required int cantidadActual,
    required int cantidadTotalCaja,
    int dosisPorToma = 1,
  }) {
    final now = DateTime(2026, 12, 30, 8, 0);
    return Tratamiento(
      id: 'tx_inv',
      nombreMedicamento: 'Ibuprofeno',
      presentacion: 'Comprimidos',
      duracion: '7 días',
      horaPrimeraDosis: const TimeOfDay(hour: 8, minute: 0),
      intervaloDosis: const Duration(hours: 8),
      prescriptionAlarmId: 1,
      fechaInicioTratamiento: now,
      fechaFinTratamiento: now.add(const Duration(days: 7)),
      cantidadActual: cantidadActual,
      cantidadTotalCaja: cantidadTotalCaja,
      dosisPorToma: dosisPorToma,
    );
  }

  group('Tratamiento inventory deduction and reversion', () {
    test('procesarToma deducts dosisPorToma', () {
      final t = buildTreatment(cantidadActual: 30, cantidadTotalCaja: 30);
      final res = t.procesarToma();
      expect(res.tratamiento.cantidadActual, equals(29));
    });

    test('revertirToma restores dosisPorToma and caps at cantidadTotalCaja', () {
      final t = buildTreatment(cantidadActual: 29, cantidadTotalCaja: 30);
      expect(t.revertirToma().cantidadActual, equals(30));

      final full = buildTreatment(cantidadActual: 30, cantidadTotalCaja: 30);
      expect(full.revertirToma().cantidadActual, equals(30));
    });

    test('tomada -> omitida -> tomada results in exactly 1 net deduction', () {
      final initial = buildTreatment(cantidadActual: 30, cantidadTotalCaja: 30, dosisPorToma: 2);
      final afterTaken = initial.procesarToma().tratamiento;
      expect(afterTaken.cantidadActual, equals(28));

      final afterMissed = afterTaken.revertirToma();
      expect(afterMissed.cantidadActual, equals(30));

      final afterRetaken = afterMissed.procesarToma().tratamiento;
      expect(afterRetaken.cantidadActual, equals(28));
    });

    test('revertirToma is a no-op when inventory is not configured', () {
      final t = buildTreatment(cantidadActual: 0, cantidadTotalCaja: 0);
      expect(t.revertirToma().cantidadActual, equals(0));
    });
  });
}
