import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/simulacion.dart';
import '../theme/app_theme.dart';
import '../widgets/simulador_grafico.dart';

class SimuladorResultScreen extends StatefulWidget {
  final SimulacionResultado resultado;

  const SimuladorResultScreen({
    super.key,
    required this.resultado,
  });

  @override
  State<SimuladorResultScreen> createState() => _SimuladorResultScreenState();
}

class _SimuladorResultScreenState extends State<SimuladorResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _onCompartir() async {
    final resultado = widget.resultado;
    final esPositivo = resultado.esPositivo;

    final shareText = '''
📊 Resultado de Simulación VERTIX

${resultado.perfil.icono} Perfil: ${resultado.perfil.nombre}
Monto inicial: \$${resultado.montoInicial.toStringAsFixed(0)}
Período: ${resultado.periodoAnos} ${resultado.periodoAnos == 1 ? 'año' : 'años'}

${esPositivo ? '✅' : '❌'} Retorno: ${resultado.formattedRetorno}
Valor final: ${resultado.formattedMontoFinal}
Ganado: ${esPositivo ? '+' : ''}\$${resultado.gananciasTotales.toStringAsFixed(2)}

---
Los resultados son simulaciones y no garantizan rendimientos futuros.
''';

    await Share.share(shareText);
  }

  void _onNuevaSimulacion() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final esPositivo = widget.resultado.esPositivo;
    final colorPrincipal = esPositivo ? AppTheme.success : AppTheme.error;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: _onNuevaSimulacion,
        ),
        title: const Text(
          'Resultado',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded),
            onPressed: _onCompartir,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              color: AppTheme.surface,
              child: const Text(
                'Simulador educativo. No constituye asesoria financiera.',
                style: TextStyle(fontSize: 10, color: AppTheme.textSecondary),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: esPositivo
                              ? [AppTheme.success.withOpacity(0.15), AppTheme.success.withOpacity(0.05)]
                              : [AppTheme.error.withOpacity(0.15), AppTheme.error.withOpacity(0.05)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: colorPrincipal.withOpacity(0.3)),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${widget.resultado.perfil.icono} ${widget.resultado.perfil.nombre} - ${widget.resultado.periodoAnos} ${widget.resultado.periodoAnos == 1 ? 'año' : 'años'}',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.primary),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            esPositivo ? 'Retorno estimado' : 'Perdida proyectada',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppTheme.textSecondary),
                          ),
                          const SizedBox(height: 12),
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: 1),
                            duration: const Duration(milliseconds: 1200),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              final animatedAmount = widget.resultado.gananciasTotales * value;
                              return Text(
                                '${animatedAmount >= 0 ? '+' : ''}\$${animatedAmount.toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w800,
                                  color: colorPrincipal,
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: colorPrincipal.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(esPositivo ? Icons.trending_up_rounded : Icons.trending_down_rounded, color: colorPrincipal, size: 20),
                                const SizedBox(width: 4),
                                Text(
                                  widget.resultado.formattedRetorno,
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: colorPrincipal),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                _BreakdownRow(label: 'Invertido', value: '\$${widget.resultado.montoInicial.toStringAsFixed(2)}'),
                                const Divider(height: 16),
                                _BreakdownRow(label: 'Valor final', value: widget.resultado.formattedMontoFinal, isBold: true),
                                const Divider(height: 16),
                                _BreakdownRow(
                                  label: esPositivo ? 'Ganado' : 'Perdida',
                                  value: '${esPositivo ? '+' : ''}\$${widget.resultado.gananciasTotales.toStringAsFixed(2)}',
                                  valueColor: colorPrincipal,
                                  isBold: true,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SimuladorGrafico(resultado: widget.resultado),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.textSecondary.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppTheme.textSecondary.withOpacity(0.1)),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline_rounded, size: 16, color: AppTheme.textSecondary),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Los resultados son simulaciones basadas en datos historicos y no representan promesas ni garantias de rendimiento futuro.',
                              style: TextStyle(fontSize: 10, color: AppTheme.textSecondary, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _onNuevaSimulacion,
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Nueva'),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              side: const BorderSide(color: AppTheme.primary),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: ElevatedButton.icon(
                            onPressed: _onCompartir,
                            icon: const Icon(Icons.share_rounded),
                            label: const Text('Compartir'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.secondary,
                              foregroundColor: AppTheme.primary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  const _BreakdownRow({
    required this.label,
    required this.value,
    this.valueColor,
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
            color: valueColor ?? (isBold ? AppTheme.primary : AppTheme.textSecondary),
          ),
        ),
      ],
    );
  }
}
