// lib/widgets/simulador_grafico.dart
// Gráfico simple de barras para mostrar evolución anual

import 'package:flutter/material.dart';
import '../models/simulacion.dart';
import '../theme/app_theme.dart';
import '../services/simulador_service.dart';

class SimuladorGrafico extends StatelessWidget {
  final SimulacionResultado resultado;

  const SimuladorGrafico({
    super.key,
    required this.resultado,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.show_chart_rounded,
              size: 18,
              color: AppTheme.primary,
            ),
            const SizedBox(width: 8),
            const Text(
              'Evolución del Portafolio',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.primary,
              ),
            ),
            const Spacer(),
            _LegendItem(
              color: AppTheme.secondary,
              label: 'Valor portafolio',
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 200,
          padding: const EdgeInsets.fromLTRB(8, 16, 16, 32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE8ECF0)),
          ),
          child: CustomPaint(
            size: Size.infinite,
            painter: _BarChartPainter(
              datosAnuales: resultado.datosAnuales,
              montoInicial: resultado.montoInicial,
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Desglose anual
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Desglose anual',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              ...resultado.datosAnuales.map((dato) {
                final esPositivo = dato.rendimiento >= 0;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 40,
                        child: Text(
                          '${dato.anio}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 24,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Stack(
                            children: [
                              FractionallySizedBox(
                                widthFactor: _getBarWidth(
                                  dato.valorFinal,
                                  resultado.montoFinal,
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppTheme.secondary,
                                        AppTheme.secondary.withOpacity(0.7),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 8,
                                top: 4,
                                child: Text(
                                  SimuladorService.formatearMonto(dato.valorFinal),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 50,
                        child: Text(
                          '${dato.rendimiento >= 0 ? '+' : ''}${dato.rendimiento.toStringAsFixed(1)}%',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: esPositivo
                                ? AppTheme.success
                                : AppTheme.error,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  double _getBarWidth(double valor, double maximo) {
    if (maximo <= 0) return 0.1;
    final width = valor / maximo;
    return width.clamp(0.1, 1.0);
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _BarChartPainter extends CustomPainter {
  final List<ResultadoAnual> datosAnuales;
  final double montoInicial;

  _BarChartPainter({
    required this.datosAnuales,
    required this.montoInicial,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (datosAnuales.isEmpty) return;

    final maxValor = datosAnuales
        .map((d) => d.valorFinal)
        .reduce((a, b) => a > b ? a : b);

    final barWidth = (size.width - 40) / datosAnuales.length - 8;
    final chartHeight = size.height - 30;
    final leftPadding = 50.0;

    // Grid lines
    final gridPaint = Paint()
      ..color = const Color(0xFFE8ECF0)
      ..strokeWidth = 1;

    final textStyle = TextStyle(
      color: AppTheme.textSecondary,
      fontSize: 10,
    );

    // Draw horizontal grid lines and Y-axis labels
    for (int i = 0; i <= 4; i++) {
      final y = chartHeight - (chartHeight / 4 * i);
      canvas.drawLine(
        Offset(leftPadding, y),
        Offset(size.width, y),
        gridPaint,
      );

      final value = (maxValor / 4 * i);
      final textSpan = TextSpan(
        text: _formatShort(value),
        style: textStyle,
      );
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(leftPadding - textPainter.width - 8, y - textPainter.height / 2),
      );
    }

    // Draw bars
    for (int i = 0; i < datosAnuales.length; i++) {
      final dato = datosAnuales[i];
      final x = leftPadding + i * (barWidth + 8) + 4;
      final barHeight = (dato.valorFinal / maxValor) * chartHeight;

      final barPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            AppTheme.secondary,
            AppTheme.secondary.withOpacity(0.6),
          ],
        ).createShader(Rect.fromLTWH(x, chartHeight - barHeight, barWidth, barHeight));

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, chartHeight - barHeight, barWidth, barHeight),
        const Radius.circular(4),
      );
      canvas.drawRRect(rect, barPaint);

      // Initial investment line
      final initialY = chartHeight - (montoInicial / maxValor) * chartHeight;
      if (i == 0) {
        final linePaint = Paint()
          ..color = AppTheme.error.withOpacity(0.5)
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke;

        canvas.drawLine(
          Offset(leftPadding, initialY),
          Offset(size.width, initialY),
          linePaint,
        );
      }

      // X-axis label (año)
      final yearSpan = TextSpan(
        text: '${dato.anio}',
        style: textStyle,
      );
      final yearPainter = TextPainter(
        text: yearSpan,
        textDirection: TextDirection.ltr,
      );
      yearPainter.layout();
      yearPainter.paint(
        canvas,
        Offset(x + barWidth / 2 - yearPainter.width / 2, chartHeight + 8),
      );
    }
  }

  String _formatShort(double value) {
    if (value >= 1000000) {
      return '\$${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '\$${(value / 1000).toStringAsFixed(0)}K';
    }
    return '\$${value.toStringAsFixed(0)}';
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
