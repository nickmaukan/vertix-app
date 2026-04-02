import 'package:flutter/material.dart';
import '../../models/academia/curso.dart';
import '../../providers/academia/academia_provider.dart';

class CursoCard extends StatelessWidget {
  final Curso curso;
  final CourseProgress? progress;
  final bool isLocked;
  final VoidCallback? onTap;

  const CursoCard({
    super.key,
    required this.curso,
    this.progress,
    this.isLocked = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final completionPercent = progress != null
        ? progress!.completionPercentage(curso.cantidadLecciones)
        : 0.0;
    final isCompleted = progress?.isCompleted ?? false;

    return Opacity(
      opacity: isLocked ? 0.6 : 1.0,
      child: GestureDetector(
        onTap: isLocked ? null : onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF152238),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Icono del curso
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E3A5F),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          curso.icono,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Info del curso
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              if (isLocked)
                                const Padding(
                                  padding: EdgeInsets.only(right: 6),
                                  child: Text('🔒', style: TextStyle(fontSize: 14)),
                                ),
                              Expanded(
                                child: Text(
                                  curso.titulo,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: isCompleted
                                        ? const Color(0xFFB4BCC8)
                                        : Colors.white,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            curso.descripcion,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.6),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _buildMetaChip(
                                '📚 ${curso.cantidadLecciones}',
                              ),
                              const SizedBox(width: 8),
                              _buildMetaChip(
                                '⏱ ${_formatDuration(curso.duracionEstimadaMinutos)}',
                              ),
                              const SizedBox(width: 8),
                              _buildMetaChip(curso.nivelEmoji),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Flecha
                    const Icon(
                      Icons.chevron_right,
                      color: Color(0xFFB4BCC8),
                    ),
                  ],
                ),
              ),
              // Barra de progreso
              if (!isLocked) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: completionPercent / 100,
                          backgroundColor: const Color(0xFF2B5278),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isCompleted
                                ? const Color(0xFF22C55E)
                                : const Color(0xFFD4A84B),
                          ),
                          minHeight: 6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${progress?.leccionesCompletadas ?? 0}/${curso.cantidadLecciones}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withOpacity(0.5),
                            ),
                          ),
                          if (isCompleted)
                            const Text(
                              '✅',
                              style: TextStyle(fontSize: 12),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              // Prerrequisito lock
              if (isLocked && curso.prerrequisitoId != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lock_outline,
                        size: 14,
                        color: Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Requiere: ${curso.prerrequisitoId}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetaChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A5F),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFFB4BCC8),
        ),
      ),
    );
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '$minutes min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) return '${hours}h';
    return '${hours}h ${mins}m';
  }
}