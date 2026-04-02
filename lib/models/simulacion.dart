// lib/models/simulacion.dart
// Modelo de datos para el simulador de portafolio

enum TipoPerfil {
  conservador,
  equilibrado,
  agresivo,
  defensivo,
}

extension TipoPerfilExtension on TipoPerfil {
  String get nombre {
    switch (this) {
      case TipoPerfil.conservador:
        return 'Conservador';
      case TipoPerfil.equilibrado:
        return 'Equilibrado';
      case TipoPerfil.agresivo:
        return 'Agresivo';
      case TipoPerfil.defensivo:
        return 'Defensivo';
    }
  }

  String get icono {
    switch (this) {
      case TipoPerfil.conservador:
        return '🛡️';
      case TipoPerfil.equilibrado:
        return '⚖️';
      case TipoPerfil.agresivo:
        return '🚀';
      case TipoPerfil.defensivo:
        return '🛡️‍🛡️';
    }
  }

  String get descripcion {
    switch (this) {
      case TipoPerfil.conservador:
        return 'Rendimiento estable, bajo riesgo. Ideal para preservar capital.';
      case TipoPerfil.equilibrado:
        return 'Equilibrio entre riesgo y rendimiento. Para objetivos de largo plazo.';
      case TipoPerfil.agresivo:
        return 'Máximo crecimiento. Alta volatilidad, para inversores con experiencia.';
      case TipoPerfil.defensivo:
        return 'Protege tu capital. cash + depósitos, mínima exposición.';
    }
  }

  String get composicion {
    switch (this) {
      case TipoPerfil.conservador:
        return '40% Equity / 60% Bonos';
      case TipoPerfil.equilibrado:
        return '60% Equity / 40% Bonos';
      case TipoPerfil.agresivo:
        return '90% Equity / 10% Bonos';
      case TipoPerfil.defensivo:
        return 'Cash + Depósitos';
    }
  }

  // Rentabilidad anual histórica (como tuple: min, max)
  (double, double) get rangoRendimientoAnual {
    switch (this) {
      case TipoPerfil.conservador:
        return (0.04, 0.06); // 4-6%
      case TipoPerfil.equilibrado:
        return (0.05, 0.08); // 5-8%
      case TipoPerfil.agresivo:
        return (0.08, 0.12); // 8-12%
      case TipoPerfil.defensivo:
        return (0.02, 0.04); // 2-4%
    }
  }

  double get rendimientoMedio {
    final (min, max) = rangoRendimientoAnual;
    return (min + max) / 2;
  }
}

class SimulacionInput {
  final TipoPerfil perfil;
  final double montoInicial;
  final int periodoAnos;

  const SimulacionInput({
    required this.perfil,
    required this.montoInicial,
    required this.periodoAnos,
  });
}

class ResultadoAnual {
  final int anio;
  final double valorInicial;
  final double valorFinal;
  final double rendimiento;
  final double montoInvertido;
  final double ganancias;

  const ResultadoAnual({
    required this.anio,
    required this.valorInicial,
    required this.valorFinal,
    required this.rendimiento,
    required this.montoInvertido,
    required this.ganancias,
  });
}

class SimulacionResultado {
  final TipoPerfil perfil;
  final double montoInicial;
  final int periodoAnos;
  final double montoFinal;
  final double retornoTotal;
  final double retornoAnualizado;
  final double gananciasTotales;
  final List<ResultadoAnual> datosAnuales;
  final DateTime fechaSimulacion;

  const SimulacionResultado({
    required this.perfil,
    required this.montoInicial,
    required this.periodoAnos,
    required this.montoFinal,
    required this.retornoTotal,
    required this.retornoAnualizado,
    required this.gananciasTotales,
    required this.datosAnuales,
    required this.fechaSimulacion,
  });

  bool get esPositivo => retornoTotal >= 0;

  String get formattedMontoFinal {
    if (montoFinal >= 1000000) {
      return '\$${(montoFinal / 1000000).toStringAsFixed(2)}M';
    }
    return '\$${_formatNumber(montoFinal)}';
  }

  String get formattedRetorno {
    final sign = retornoTotal >= 0 ? '+' : '';
    return '$sign${retornoTotal.toStringAsFixed(1)}%';
  }

  static String _formatNumber(double value) {
    if (value >= 1000) {
      return value.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (Match m) => '${m[1]},',
      );
    }
    return value.toStringAsFixed(2);
  }
}
