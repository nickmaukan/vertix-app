import 'package:flutter/material.dart';
import '../../models/academia/leccion.dart';

class LeccionTile extends StatelessWidget {
  final Leccion leccion;
  final int index;
  final LessonProgress? progress;
  final bool isLocked;
  final bool isCurrent;
  final VoidCallback? onTap;

  const LeccionTile({
    super.key,
    required this.leccion,
    required this.index,
    this.progress,
    this.isLocked = false,
    this.isCurrent = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = progress?.status == LessonStatus.completed;
    final isInProgress = progress?.status == LessonStatus.inProgress;

    return Opacity(
      opacity: isLocked ? 0.5 : 1.0,
      child: GestureDetector(
        onTap: isLocked ? null : onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: isCurrent
                ? const Color(0xFF1E3A5F)
                : const Color(0xFF152238),
            borderRadius: BorderRadius.circular(12),
            border: isCurrent
                ? const Border(
                    left: BorderSide(
                      color: Color(0xFFD4A84B),
                      width: 3,
                    ),
                  )
                : null,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Número o estado
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? const Color(0xFF22C55E).withOpacity(0.2)
                        : isCurrent
                            ? const Color(0xFFD4A84B).withOpacity(0.2)
                            : const Color(0xFF1E3A5F),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Text('✅', style: TextStyle(fontSize: 16))
                        : isLocked
                            ? const Text('🔒', style: TextStyle(fontSize: 14))
                            : Text(
                                '${index + 1}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: isCurrent
                                      ? const Color(0xFFD4A84B)
                                      : Colors.white,
                                ),
                              ),
                  ),
                ),
                const SizedBox(width: 12),
                // Info de la lección
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (isCurrent && !isCompleted && !isLocked)
                            Container(
                              margin: const EdgeInsets.only(right: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD4A84B),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'ACTUAL',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0A1628),
                                ),
                              ),
                            ),
                          Expanded(
                            child: Text(
                              leccion.titulo,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: isCompleted
                                    ? const Color(0xFF6B7280)
                                    : Colors.white,
                                decoration: isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          _buildMetaChip(
                            leccion.tipo == LessonType.video ? '📹' : '📝',
                          ),
                          const SizedBox(width: 6),
                          _buildMetaChip(leccion.duracion),
                        ],
                      ),
                      // Progress bar si está en progreso
                      if (isInProgress) ...[
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(2),
                          child: LinearProgressIndicator(
                            value: 0.5, // Placeholder
                            backgroundColor: const Color(0xFF2B5278),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFFD4A84B),
                            ),
                            minHeight: 4,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Chevron
                if (!isLocked)
                  Icon(
                    Icons.chevron_right,
                    color: const Color(0xFF6B7280),
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetaChip(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        color: Color(0xFF6B7280),
      ),
    );
  }
}