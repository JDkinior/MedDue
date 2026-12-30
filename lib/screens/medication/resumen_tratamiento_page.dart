// lib/screens/medication/resumen_tratamiento_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/core/app_icons.dart';

class ResumenTratamientoPage extends StatelessWidget {
  final Tratamiento tratamiento;

  const ResumenTratamientoPage({super.key, required this.tratamiento});

  int _calcularTotalDosis() {
    final DateTime inicio = tratamiento.fechaInicioTratamiento;
    final DateTime fin = tratamiento.fechaFinTratamiento;
    final int intervaloMinutos = tratamiento.intervaloDosis.inMinutes;

    if (inicio.isAfter(fin) || intervaloMinutos <= 0) {
      return 0;
    }

    final totalMinutes = fin.difference(inicio).inMinutes;
    return (totalMinutes / intervaloMinutos).ceil().clamp(0, 100000);
  }

  @override
  Widget build(BuildContext context) {
    final String nombreMedicamento = tratamiento.nombreMedicamento;
    final DateTime fechaInicio = tratamiento.fechaInicioTratamiento;
    final DateTime fechaFin = tratamiento.fechaFinTratamiento;

    // Consolidar dosis omitidas desde skippedDoses y doseStatus
    final Set<DateTime> omittedDatesSet = {...tratamiento.skippedDoses};
    int tomadasEnStatus = 0;
    tratamiento.doseStatus.forEach((key, status) {
      if (status == DoseStatus.tomada) {
        tomadasEnStatus++;
      } else if (status == DoseStatus.omitida) {
        final parsed = DateTime.tryParse(key);
        if (parsed != null) {
          omittedDatesSet.add(parsed);
        }
      }
    });

    final List<DateTime> dosisOmitidas = omittedDatesSet.toList()..sort();
    final int totalDosis = _calcularTotalDosis();
    final int numOmitidas = dosisOmitidas.length;
    final int numTomadas = tomadasEnStatus > 0
        ? tomadasEnStatus
        : (tratamiento.isFinalizado && totalDosis > numOmitidas
            ? totalDosis - numOmitidas
            : 0);
    final double cumplimiento =
        totalDosis > 0 ? ((numTomadas / totalDosis) * 100).clamp(0.0, 100.0) : 0.0;

    return Scaffold(
      appBar: ModernAppBar(
        child: AppBar(
          centerTitle: true,
          title: const Text('Resumen del Tratamiento'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: AppTheme.of(context).primaryTextColor,
        ),
      ),
      body: ModernContentFade(
        height: 28,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeaderCard(context, nombreMedicamento, fechaInicio, fechaFin),
              const SizedBox(height: 24),
              _buildStatsGrid(context, totalDosis, numTomadas, numOmitidas),
              const SizedBox(height: 24),
              _buildComplianceCard(context, cumplimiento),
              const SizedBox(height: 24),
              _buildSkippedDosesList(context, dosisOmitidas),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    String nombreMedicamento,
    DateTime fechaInicio,
    DateTime fechaFin,
  ) {
    final palette = AppTheme.of(context);
    final DateFormat formatter = DateFormat('d MMM y', 'es_ES');
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: palette.headerGradient,
        border: AppTheme.cardBorderOf(context),
        boxShadow: [
          BoxShadow(
            color: palette.primaryColor.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nombreMedicamento,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Chip(
            label: Text(
              tratamiento.presentacion,
              style: TextStyle(color: Colors.blue.shade800),
            ),
            backgroundColor: Colors.white.withValues(alpha: 0.9),
            avatar: AppIcon(icon: HugeIcons.strokeRoundedMedicine02, color: Colors.blue.shade800),
            side: BorderSide.none,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDateColumn('Inicio', formatter.format(fechaInicio)),
              _buildDateColumn('Fin', formatter.format(fechaFin)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateColumn(String label, String date) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 14,
          ),
        ),
        Text(
          date,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(BuildContext context, int total, int tomadas, int omitidas) {
    final textScale = MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 1.5);
    return GridView.count(
      crossAxisCount: 3,
      childAspectRatio: (1.0 / textScale).clamp(0.65, 1.0),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildStatCard(
          context,
          'Programadas',
          total.toString(),
          HugeIcons.strokeRoundedPackage,
          Colors.blue,
        ),
        _buildStatCard(
          context,
          'Tomadas',
          tomadas.toString(),
          HugeIcons.strokeRoundedCheckmarkCircle02,
          Colors.green,
        ),
        _buildStatCard(
          context,
          'Omitidas',
          omitidas.toString(),
          HugeIcons.strokeRoundedCancelCircle,
          AppTheme.errorColor,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    AppIconData icon,
    Color color,
  ) {
    final palette = AppTheme.of(context);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: AppTheme.cardBorderOf(context),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppIcon(icon: icon, color: color, size: 26),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: palette.secondaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComplianceCard(BuildContext context, double cumplimiento) {
    final palette = AppTheme.of(context);
    final color =
        cumplimiento >= 80
            ? Colors.green.shade600
            : (cumplimiento >= 50
                ? Colors.orange.shade600
                : AppTheme.errorColor);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: palette.cardColor,
        borderRadius: BorderRadius.circular(15),
        border: AppTheme.cardBorderOf(context),
        boxShadow: palette.cardShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Tasa de Cumplimiento',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: palette.primaryTextColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${cumplimiento.toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkippedDosesList(BuildContext context, List<DateTime> skipped) {
    final palette = AppTheme.of(context);
    final DateFormat formatter = DateFormat('EEEE, d MMM', 'es_ES');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (skipped.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
            child: Text(
              'Historial de Dosis Omitidas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: palette.secondaryTextColor,
              ),
            ),
          ),
        if (skipped.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: AppTheme.cardBorderOf(context),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppIcon(icon: HugeIcons.strokeRoundedStar, color: Colors.green),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    '¡Tratamiento perfecto!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: palette.primaryTextColor,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          ListView.builder(
            itemCount: skipped.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final dt = skipped[index];
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: palette.cardColor,
                  borderRadius: BorderRadius.circular(10),
                  border: AppTheme.cardBorderOf(context),
                  boxShadow: palette.cardShadow,
                ),
                child: ListTile(
                  leading: const AppIcon(
icon: HugeIcons.strokeRoundedAlert02,
color: Colors.orange,
),
                  title: Text(formatter.format(dt)),
                  trailing: Text(
                    AppUtils.formatDoseTime(dt),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
