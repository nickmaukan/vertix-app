// lib/screens/simulador_screen.dart
// Pantalla principal del simulador de portafolio

import 'package:flutter/material.dart';
import '../models/simulacion.dart';
import '../services/simulador_service.dart';
import '../theme/app_theme.dart';
import '../widgets/perfil_selector.dart';
import '../widgets/monto_input.dart';
import '../widgets/periodo_selector.dart';
import 'simulador_result_screen.dart';

class SimuladorScreen extends StatefulWidget {
  const SimuladorScreen({super.key});

  @override
  State<SimuladorScreen> createState() => _SimuladorScreenState();
}

class _SimuladorScreenState extends State<SimuladorScreen> {
  TipoPerfil? _perfilSeleccionado;
  double? _monto;
  int _periodoSeleccionado = 3;
  String? _errorMonto;
  bool _isLoading = false;

  bool get _puedeSimular =>
      _perfilSeleccionado != null &&
      _monto != null &&
      _monto! >= 500 &&
      _monto! <= 1000000 &&
      _errorMonto == null;

  void _onPerfilSelected(TipoPerfil perfil) {
    setState(() {
      _perfilSeleccionado = perfil;
    });
  }

  void _onMontoChanged(double? monto) {
    setState(() {
      _monto = monto;
      _errorMonto = SimuladorService.validarMonto(monto);
    });
  }

  void _onPeriodoSelected(int periodo) {
    setState(() {
      _periodoSeleccionado = periodo;
    });
  }

  Future<void> _onSimular() async {
    if (!_puedeSimular) return;

    setState(() => _isLoading = true);

    // Simular delay para mostrar loading
    await Future.delayed(const Duration(milliseconds: 1500));

    final input = SimulacionInput(
      perfil: _perfilSeleccionado!,
      montoInicial: _monto!,
      periodoAnos: _periodoSeleccionado,
    );

    final resultado = SimuladorService.calcular(input);

    setState(() => _isLoading = false);

    if (!mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SimuladorResultScreen(resultado: resultado),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.show_chart_rounded, color: AppTheme.secondary, size: 24),
            SizedBox(width: 8),
            Text(
              'SIMULADOR',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              const SizedBox(height: 8),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.secondary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '📊',
                    style: TextStyle(fontSize: 40),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '¿Cuánto podrías haber ganado\nsi inviertes?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primary,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Simula el rendimiento de tu dinero con diferentes perfiles de inversión basados en datos históricos.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Perfil selector
              PerfilSelector(
                perfilSeleccionado: _perfilSeleccionado,
                onPerfilSelected: _onPerfilSelected,
              ),
              const SizedBox(height: 24),

              // Monto input
              MontoInput(
                value: _monto,
                onChanged: _onMontoChanged,
                errorText: _errorMonto,
              ),
              const SizedBox(height: 24),

              // Periodo selector
              PeriodoSelector(
                periodoSeleccionado: _periodoSeleccionado,
                onPeriodoSelected: _onPeriodoSelected,
              ),
              const SizedBox(height: 32),

              // Preview card
              if (_perfilSeleccionado != null && _monto != null && _monto! >= 500) ...[
                _PreviewCard(
                  perfil: _perfilSeleccionado!,
                  monto: _monto!,
                  periodo: _periodoSeleccionado,
                ),
                const SizedBox(height: 24),
              ],

              // Botón simular
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _puedeSimular ? 1.0 : 0.5,
                child: ElevatedButton(
                  onPressed: _puedeSimular ? _onSimular : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondary,
                    foregroundColor: AppTheme.primary,
                    disabledBackgroundColor: AppTheme.textSecondary.withOpacity(0.3),
                    disabledForegroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: _puedeSimular ? 4 : 0,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.primary,
                            ),
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.auto_graph_rounded, size: 22),
                            SizedBox(width: 8),
                            Text(
                              'SIMULAR PORTAFOLIO',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 12),
              // Legal
              Text(
                'Al simular aceptas nuestros Términos y Condiciones.',
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.textSecondary.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final TipoPerfil perfil;
  final double monto;
  final int periodo;

  const _PreviewCard({
    required this.perfil,
    required this.monto,
    required this.periodo,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate a rough preview using the profile's medium return
    final rendimientoPreview = perfil.rendimientoMedio;
    final montoFinalPreview = monto * (1 + rendimientoPreview * periodo);
    final gananciaPreview = montoFinalPreview - monto;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primary.withOpacity(0.05),
            AppTheme.secondary.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.secondary.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.preview_rounded,
                size: 18,
                color: AppTheme.secondary,
              ),
              const SizedBox(width: 8),
              const Text(
                'Preview de simulación',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Si hubieras invertido ${SimuladorService.formatearMonto(monto)} hace $periodo ${periodo == 1 ? 'año' : 'años'} en el perfil ${perfil.nombre}...',
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '💎 Ganancia estimada: ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
              Text(
                '+${SimuladorService.formatearMonto(gananciaPreview)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.success,
                ),
              ),
            ],
          ),
          Text(
            '(~${(rendimientoPreview * 100).toStringAsFixed(1)}% anual promedio)',
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.textSecondary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
