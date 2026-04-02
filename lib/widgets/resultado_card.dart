// lib/widgets/resultado_card.dart
// Card que muestra el resultado de la simulación

import 'package:flutter/material.dart';
import '../models/simulacion.dart';
import '../theme/app_theme.dart';
import '../services/simulador_service.dart';

class ResultadoCard extends StatelessWidget {
  final SimulacionResultado resultado;
  final VoidCallback onCompartir;
  final VoidCallback onNuevaSimulacion;

  const ResultadoCard({
    super.key,
    required this.resultado,
    required this.onCompartir,
    required this.onNuevaSimulacion,
  });

  @override
  Widget build(BuildContext context) {
    final esPositivo = resultado.esPositivo;
    final colorPrincipal = esPositivo ? AppTheme.success : AppTheme.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Card principal con el resultado
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: esPositivo
                  ? [
                      AppTheme.success.withOpacity(0.1),
                      AppTheme.success.withOpacity(0.05),
                    ]
                  : [
                      AppTheme.error.withOpacity(0.1),
                      AppTheme.error.withOpacity(0.05),
                    ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: colorPrincipal.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              // Perfil badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${resultado.perfil.icono} ${resultado.perfil.nombre} · ${resultado.periodoAnos} ${resultado.periodoAnos == 1 ? 'año' : 'años'}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Monto final
              Text(
                resultado.formattedMontoFinal,
                style: TextStyle(
                  fontSize: _getFontSize(resultado.montoFinal),
                  fontWeight: FontWeight.w800,
                  color: colorPrincipal,
                ),
              ),
              const SizedBox(height: 8),
              // Retorno porcentaje
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: colorPrincipal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      esPositivo
                          ? Icons.trending_up_rounded
                          : Icons.trending_down_rounded,
                      color: colorPrincipal,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      resultado.formattedRetorno,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: colorPrincipal,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Desglose
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _DesgloseRow(
                      label: 'Invertido',
                      value: SimuladorService.formatearMonto(
                        resultado.montoInicial,
                      ),
                      color: AppTheme.textSecondary,
                    ),
                    const Divider(height: 16),
                    _DesgloseRow(
                      label: 'Ganado',
                      value: '+${SimuladorService.formatearMonto(resultado.gananciasTotales)}',
                      color: colorPrincipal,
                      isBold: true,
                    ),
                    const Divider(height: 16),
                    _DesgloseRow(
                      label: 'Retorno anualizado',
                      value: '${resultado.retornoAnualizado >= 0 ? '+' : ''}${resultado.retornoAnualizado.toStringAsFixed(1)}%',
                      color: AppTheme.textSecondary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Comparativas
        _ComparativasSection(
          resultado: resultado,
        ),
        const SizedBox(height: 24),
        // Disclaimer
        _DisclaimerLegal(),
        const SizedBox(height: 24),
        // Botones
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onNuevaSimulacion,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Nueva'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: AppTheme.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: onCompartir,
                icon: const Icon(Icons.share_rounded),
                label: const Text('Compartir'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.secondary,
                  foregroundColor: AppTheme.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  double _getFontSize(double monto) {
    if (monto >= 1000000) return 32;
    if (monto >= 100000) return 36;
    if (monto >= 10000) return 40;
    return 48;
  }
}

class _DesgloseRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final bool isBold;

  const _DesgloseRow({
    required this.label,
    required this.value,
    required this.color,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            color: AppTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _ComparativasSection extends StatelessWidget {
  final SimulacionResultado resultado;

  const _ComparativasSection({required this.resultado});

  @override
  Widget build(BuildContext context) {
    final comparativas = SimuladorService.obtenerComparativas(
      resultado.montoInicial,
      resultado.periodoAnos,
      resultado.montoFinal,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8ECF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📊 Comparativas',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _ComparativaItem(
                  label: 'vs Inflación USD',
                  porcentaje: comparativas.vsInflacion,
                  icon: Icons.price_change_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ComparativaItem(
                  label: 'vs Cuenta ahorro',
                  porcentaje: comparativas.vsCuentaAhorro,
                  icon: Icons.savings_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ComparativaItem extends StatelessWidget {
  final String label;
  final double porcentaje;
  final IconData icon;

  const _ComparativaItem({
    required this.label,
    required this.porcentaje,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final esPositivo = porcentaje >= 0;
    final color = esPositivo ? AppTheme.success : AppTheme.error;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppTheme.textSecondary),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${porcentaje >= 0 ? '+' : ''}${porcentaje.toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            'extra',
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.textSecondary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _DisclaimerLegal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.textSecondary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.textSecondary.withOpacity(0.1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 16,
            color: AppTheme.textSecondary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '⚠️ Los resultados son simulaciones basadas en datos históricos y no representan promesas ni garantías de rendimiento futuro.',
              style: TextStyle(
                fontSize: 10,
                color: AppTheme.textSecondary.withOpacity(0.8),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
