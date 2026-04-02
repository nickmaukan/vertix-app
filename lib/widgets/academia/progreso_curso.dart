import 'package:flutter/material.dart';

class ProgresoCurso extends StatelessWidget {
  final double porcentaje;
  final int completadas;
  final int total;
  final bool esGrande;
  final bool mostrarLabel;

  const ProgresoCurso({
    super.key,
    required this.porcentaje,
    required this.completadas,
    required this.total,
    this.esGrande = false,
    this.mostrarLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (mostrarLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$completadas/$total lecciones',
                  style: TextStyle(
                    fontSize: esGrande ? 14 : 12,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                Text(
                  '${porcentaje.toInt()}%',
                  style: TextStyle(
                    fontSize: esGrande ? 14 : 12,
                    fontWeight: FontWeight.w600,
                    color: porcentaje >= 100
                        ? const Color(0xFF22C55E)
                        : const Color(0xFFD4A84B),
                  ),
                ),
              ],
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(esGrande ? 6 : 4),
          child: LinearProgressIndicator(
            value: porcentaje / 100,
            backgroundColor: const Color(0xFF2B5278),
            valueColor: AlwaysStoppedAnimation<Color>(
              porcentaje >= 100
                  ? const Color(0xFF22C55E)
                  : const Color(0xFFD4A84B),
            ),
            minHeight: esGrande ? 10 : 6,
          ),
        ),
      ],
    );
  }
}

class ProgresoGeneral extends StatelessWidget {
  final int leccionesCompletadas;
  final int totalLecciones;
  final int cursosCompletados;
  final int totalCursos;
  final int streakDias;

  const ProgresoGeneral({
    super.key,
    required this.leccionesCompletadas,
    required this.totalLecciones,
    required this.cursosCompletados,
    required this.totalCursos,
    this.streakDias = 0,
  });

  @override
  Widget build(BuildContext context) {
    final leccionPorcentaje = totalLecciones > 0
        ? (leccionesCompletadas / totalLecciones) * 100
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF152238),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título con streak
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tu progreso',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              if (streakDias > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B35).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('🔥', style: TextStyle(fontSize: 14)),
                      const SizedBox(width: 4),
                      Text(
                        '$streakDias',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFF6B35),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          // Stats grid
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  '📚',
                  '$leccionesCompletadas/$totalLecciones',
                  'Lecciones',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatItem(
                  '✅',
                  '$cursosCompletados/$totalCursos',
                  'Cursos',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Barra de progreso general
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: leccionPorcentaje / 100,
              backgroundColor: const Color(0xFF2B5278),
              valueColor: AlwaysStoppedAnimation<Color>(
                leccionPorcentaje >= 100
                    ? const Color(0xFF22C55E)
                    : const Color(0xFFD4A84B),
              ),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${leccionPorcentaje.toInt()}% completado',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String emoji, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A5F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}