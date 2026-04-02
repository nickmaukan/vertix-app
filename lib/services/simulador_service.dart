// lib/services/simulador_service.dart
// Lógica de cálculo del simulador de portafolio

import 'dart:math' as math;
import '../models/simulacion.dart';

class SimuladorService {
  /// Calcula la simulación de portafolio usando compound interest simple
  /// basado en el perfil de riesgo y período seleccionados.
  static SimulacionResultado calcular(SimulacionInput input) {
    final perfil = input.perfil;
    final montoInicial = input.montoInicial;
    final anos = input.periodoAnos;

    // Usar el rendimiento medio anual del perfil
    final rendimientoAnual = perfil.rendimientoMedio;

    final List<ResultadoAnual> datosAnuales = [];
    double valorActual = montoInicial;
    double totalInvertido = montoInicial;
    final anioActual = DateTime.now().year;

    for (int i = 1; i <= anos; i++) {
      final valorInicialAnual = valorActual;
      // Aplicar rendimiento anual con variación simulada (±2% de variación)
      final variacion = (math.sin(i * 1.5) * 0.02); // deterministic variation ±2%
      final rendimientoConVariacion = rendimientoAnual + variacion;
      valorActual = valorActual * (1 + rendimientoConVariacion);
      final gananciasAnuales = valorActual - valorInicialAnual;
      final rendimientoPorcentaje = ((valorActual / valorInicialAnual) - 1) * 100;

      datosAnuales.add(ResultadoAnual(
        anio: anioActual - anos + i,
        valorInicial: valorInicialAnual,
        valorFinal: valorActual,
        rendimiento: rendimientoPorcentaje,
        montoInvertido: montoInicial,
        ganancias: gananciasAnuales,
      ));
    }

    final gananciasTotales = valorActual - montoInicial;
    final retornoTotal = ((valorActual / montoInicial) - 1) * 100;
    // CAGR: Compound Annual Growth Rate
    final retornoAnualizado = ((math.pow(valorActual / montoInicial, 1.0 / anos) - 1) * 100).toDouble();

    return SimulacionResultado(
      perfil: perfil,
      montoInicial: montoInicial,
      periodoAnos: anos,
      montoFinal: valorActual,
      retornoTotal: retornoTotal,
      retornoAnualizado: retornoAnualizado,
      gananciasTotales: gananciasTotales,
      datosAnuales: datosAnuales,
      fechaSimulacion: DateTime.now(),
    );
  }

  /// Valida el monto ingresado
  static String? validarMonto(double? monto) {
    if (monto == null || monto <= 0) {
      return 'El monto debe ser mayor a \$0';
    }
    if (monto < 500) {
      return 'El monto mínimo es \$500 USD';
    }
    if (monto > 1000000) {
      return 'El monto máximo es \$1,000,000 USD';
    }
    return null;
  }

  /// Formatea un monto para display
  static String formatearMonto(double monto) {
    if (monto >= 1000000) {
      return '\$${(monto / 1000000).toStringAsFixed(2)}M';
    }
    return '\$${monto.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    )}';
  }

  /// Obtiene comparativas vs inflación y cuenta de ahorro
  static ComparativasSimulacion obtenerComparativas(
    double montoInicial,
    int anos,
    double montoFinal,
  ) {
    // Inflación USD aprox 3% anual
    final inflacionAnual = 0.03;
    final montoAjustadoInflacion = montoInicial * math.pow(1 + inflacionAnual, anos);
    final porcentajeVsInflacion = ((montoFinal / montoAjustadoInflacion) - 1) * 100;

    // Cuenta de ahorro ~0.45% APY
    final tasaAhorro = 0.0045;
    final montoAhorro = montoInicial * math.pow(1 + tasaAhorro, anos);
    final porcentajeVsAhorro = ((montoFinal / montoAhorro) - 1) * 100;

    return ComparativasSimulacion(
      vsInflacion: porcentajeVsInflacion,
      vsCuentaAhorro: porcentajeVsAhorro,
      montoAjustadoInflacion: montoAjustadoInflacion,
      montoCuentaAhorro: montoAhorro,
    );
  }
}

class ComparativasSimulacion {
  final double vsInflacion;
  final double vsCuentaAhorro;
  final double montoAjustadoInflacion;
  final double montoCuentaAhorro;

  const ComparativasSimulacion({
    required this.vsInflacion,
    required this.vsCuentaAhorro,
    required this.montoAjustadoInflacion,
    required this.montoCuentaAhorro,
  });
}
