import 'package:flutter/material.dart';
import '../../theme/academia_theme.dart';
import 'package:provider/provider.dart';
import '../../providers/academia/academia_provider.dart';
import '../../models/academia/curso.dart';
import '../../models/academia/leccion.dart';
import '../../widgets/academia/curso_card.dart';
import '../../widgets/academia/progreso_curso.dart';
import 'curso_detail_screen.dart';

class AcademiaScreen extends StatelessWidget {
  const AcademiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AcademiaTheme.primary,
      appBar: AppBar(
        backgroundColor: AcademiaTheme.primary,
        elevation: 0,
        title: const Text(
          'ACADEMIA',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Consumer<AcademiaProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AcademiaTheme.secondary,
              ),
            );
          }

          final tieneProgreso = provider.totalLeccionesCompletadas > 0;
          final continuarLeccion = _getLeccionEnProgreso(provider);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Saludo
                Text(
                  '👋 ¡Hola!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Aprende a invertir paso a paso',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
                const SizedBox(height: 24),

                // Banner principal
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1E3A5F), Color(0xFF152238)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AcademiaTheme.secondary.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '📚 Academia de Inversión',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AcademiaTheme.secondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Domina el arte de invertir con contenido estructurado paso a paso.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFB4BCC8),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildBannerStat('📚', '${provider.totalLecciones}', 'Lecciones'),
                          const SizedBox(width: 24),
                          _buildBannerStat('🎓', '${provider.totalCursos}', 'Cursos'),
                          const SizedBox(width: 24),
                          _buildBannerStat('⏱', '3h', 'Contenido'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Progreso personal (si tiene)
                if (tieneProgreso) ...[
                  ProgresoGeneral(
                    leccionesCompletadas: provider.totalLeccionesCompletadas,
                    totalLecciones: provider.totalLecciones,
                    cursosCompletados: provider.cursosCompletados,
                    totalCursos: provider.totalCursos,
                  ),
                  const SizedBox(height: 24),
                ],

                // Continuar donde dejó
                if (continuarLeccion != null) ...[
                  _buildSectionTitle('CONTINUAR'),
                  const SizedBox(height: 12),
                  _buildContinuarCard(context, provider, continuarLeccion),
                  const SizedBox(height: 24),
                ],

                // Cursos disponibles
                _buildSectionTitle('CURSOS'),
                const SizedBox(height: 12),
                ...provider.cursos.map((curso) {
                  final progress = provider.getCourseProgress(curso.id);
                  final isLocked = !provider.isCursoDesbloqueado(curso.id);
                  return CursoCard(
                    curso: curso,
                    progress: progress,
                    isLocked: isLocked,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CursoDetailScreen(cursoId: curso.id),
                        ),
                      );
                    },
                  );
                }),

                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.white.withOpacity(0.5),
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildBannerStat(String emoji, String value, String label) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.white.withOpacity(0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildContinuarCard(
    BuildContext context,
    AcademiaProvider provider,
    MapEntry<Curso, Leccion> continuar,
  ) {
    final curso = continuar.key;
    final leccion = continuar.value;
    final progress = provider.getCourseProgress(curso.id);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CursoDetailScreen(cursoId: curso.id),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF152238),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AcademiaTheme.secondary.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  curso.icono,
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        curso.titulo,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Lección: ${leccion.titulo}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.play_circle_fill,
                  color: AcademiaTheme.secondary,
                  size: 40,
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress.completionPercentage(curso.cantidadLecciones) / 100,
                backgroundColor: const Color(0xFF2B5278),
                valueColor: const AlwaysStoppedAnimation<Color>(AcademiaTheme.secondary),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${progress.leccionesCompletadas}/${curso.cantidadLecciones} completada',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
                const Text(
                  'Continuar →',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AcademiaTheme.secondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  MapEntry<Curso, Leccion>? _getLeccionEnProgreso(AcademiaProvider provider) {
    for (final curso in provider.cursos) {
      for (final leccion in curso.lecciones) {
        final progress = provider.getLessonProgress(leccion.id);
        if (progress.status == LessonStatus.inProgress ||
            (progress.status == LessonStatus.notStarted &&
                provider.getCourseProgress(curso.id).leccionesCompletadas > 0)) {
          // Find first incomplete lesson
          for (final l in curso.lecciones) {
            final p = provider.getLessonProgress(l.id);
            if (p.status != LessonStatus.completed) {
              return MapEntry(curso, l);
            }
          }
        }
      }
    }
    return null;
  }
}