import 'package:flutter/material.dart';
import '../../theme/academia_theme.dart';
import 'package:provider/provider.dart';
import '../../providers/academia/academia_provider.dart';
import '../../models/academia/curso.dart';
import '../../models/academia/leccion.dart';
import '../../widgets/academia/leccion_tile.dart';
import '../../widgets/academia/progreso_curso.dart';
import 'leccion_screen.dart';

class CursoDetailScreen extends StatelessWidget {
  final String cursoId;

  const CursoDetailScreen({super.key, required this.cursoId});

  @override
  Widget build(BuildContext context) {
    return Consumer<AcademiaProvider>(
      builder: (context, provider, _) {
        final curso = provider.getCursoPorId(cursoId);
        if (curso == null) {
          return Scaffold(
            backgroundColor: AcademiaTheme.primary,
            appBar: AppBar(
              backgroundColor: AcademiaTheme.primary,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: const Center(
              child: Text(
                'Curso no encontrado',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }

        final progress = provider.getCourseProgress(cursoId);
        final completionPercent = progress.completionPercentage(curso.cantidadLecciones);

        // Find the next lesson to continue
        Leccion? nextLesson;
        for (final leccion in curso.lecciones) {
          final lessonProgress = provider.getLessonProgress(leccion.id);
          if (lessonProgress.status != LessonStatus.completed) {
            nextLesson = leccion;
            break;
          }
        }

        return Scaffold(
          backgroundColor: AcademiaTheme.primary,
          appBar: AppBar(
            backgroundColor: AcademiaTheme.primary,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              curso.titulo,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.share_outlined, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header del curso
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF1E3A5F).withOpacity(0.5),
                        AcademiaTheme.primary,
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      // Icono grande
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: const Color(0xFF152238),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AcademiaTheme.secondary.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            curso.icono,
                            style: const TextStyle(fontSize: 40),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Título y descripción
                      Text(
                        curso.titulo,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        curso.descripcion,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.7),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      // Meta info
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildMetaChip('📚 ${curso.cantidadLecciones} lecciones'),
                          const SizedBox(width: 12),
                          _buildMetaChip('⏱ ${_formatDuration(curso.duracionEstimadaMinutos)}'),
                          const SizedBox(width: 12),
                          _buildMetaChip(curso.nivelEmoji),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Progreso
                      ProgresoCurso(
                        porcentaje: completionPercent,
                        completadas: progress.leccionesCompletadas,
                        total: curso.cantidadLecciones,
                      ),
                    ],
                  ),
                ),

                // Lecciones
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CONTENIDO',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFB4BCC8),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Lista de lecciones
                      ...curso.lecciones.asMap().entries.map((entry) {
                        final index = entry.key;
                        final leccion = entry.value;
                        final lessonProgress = provider.getLessonProgress(leccion.id);
                        
                        return LeccionTile(
                          leccion: leccion,
                          index: index,
                          progress: lessonProgress,
                          isCurrent: leccion.id == nextLesson?.id,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => LeccionScreen(
                                  leccionId: leccion.id,
                                  cursoId: cursoId,
                                ),
                              ),
                            );
                          },
                        );
                      }),

                      const SizedBox(height: 24),

                      // CTA continuar
                      if (nextLesson != null)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LeccionScreen(
                                    leccionId: nextLesson!.id,
                                    cursoId: cursoId,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AcademiaTheme.secondary,
                              foregroundColor: AcademiaTheme.primary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (progress.leccionesCompletadas == 0)
                                  const Text('EMPEZAR CURSO')
                                else
                                  const Text('CONTINUAR'),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward, size: 18),
                              ],
                            ),
                          ),
                        ),

                      // Si está completado
                      if (progress.isCompleted) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AcademiaTheme.success.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AcademiaTheme.success.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                '🏆',
                                style: TextStyle(fontSize: 40),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                '¡Curso completado!',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: AcademiaTheme.success,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Has completado todas las lecciones de ${curso.titulo}.',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.7),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMetaChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF152238),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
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