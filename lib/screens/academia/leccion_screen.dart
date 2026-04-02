import 'package:flutter/material.dart';
import '../../theme/academia_theme.dart';
import 'package:provider/provider.dart';
import '../../providers/academia/academia_provider.dart';
import '../../models/academia/leccion.dart';
import 'leccion_screen.dart';

class LeccionScreen extends StatefulWidget {
  final String leccionId;
  final String cursoId;

  const LeccionScreen({
    super.key,
    required this.leccionId,
    required this.cursoId,
  });

  @override
  State<LeccionScreen> createState() => _LeccionScreenState();
}

class _LeccionScreenState extends State<LeccionScreen> {
  bool _isSaved = false;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<AcademiaProvider>();
      setState(() {
        _isSaved = provider.isLessonSaved(widget.leccionId);
        final progress = provider.getLessonProgress(widget.leccionId);
        _isCompleted = progress.status == LessonStatus.completed;
      });
    });
  }

  void _toggleSaved(AcademiaProvider provider) {
    provider.toggleSavedLesson(widget.leccionId);
    setState(() {
      _isSaved = !_isSaved;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isSaved ? 'Guardado en favoritos' : 'Eliminado de favoritos'),
        backgroundColor: const Color(0xFF152238),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _markAsCompleted(AcademiaProvider provider) {
    provider.marcarLeccionCompletada(widget.leccionId);
    setState(() {
      _isCompleted = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Text('✅ ', style: TextStyle(fontSize: 16)),
            const Text('Lección completada'),
            const SizedBox(width: 8),
            const Text('+15 XP', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFFFFD700))),
          ],
        ),
        backgroundColor: AcademiaTheme.success,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AcademiaProvider>(
      builder: (context, provider, _) {
        final leccion = provider.getLeccionPorId(widget.leccionId);
        final curso = provider.getCursoDeLeccion(widget.leccionId);

        if (leccion == null || curso == null) {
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
                'Lección no encontrada',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }

        final lessonIndex = curso.lecciones.indexWhere((l) => l.id == widget.leccionId);
        final prevLeccion = provider.getLeccionAnterior(widget.cursoId, widget.leccionId);
        final nextLeccion = provider.getSiguienteLeccion(widget.cursoId, widget.leccionId);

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
              'Lección ${lessonIndex + 1}/${curso.cantidadLecciones}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFFB4BCC8),
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(
                  _isSaved ? Icons.favorite : Icons.favorite_border,
                  color: _isSaved ? const Color(0xFFEF4444) : Colors.white,
                ),
                onPressed: () => _toggleSaved(provider),
              ),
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
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF1E3A5F).withOpacity(0.3),
                        AcademiaTheme.primary,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Curso info
                      Row(
                        children: [
                          Text(
                            curso.icono,
                            style: const TextStyle(fontSize: 20),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              curso.titulo,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.6),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        leccion.titulo,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildMetaChip(
                            leccion.tipo == LessonType.video ? '📹 Video' : '📝 Texto',
                          ),
                          const SizedBox(width: 8),
                          _buildMetaChip('⏱ ${leccion.duracion}'),
                          if (_isCompleted) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AcademiaTheme.success.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.check_circle, size: 14, color: AcademiaTheme.success),
                                  SizedBox(width: 4),
                                  Text(
                                    'Completada',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: AcademiaTheme.success,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Contenido
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tags
                      if (leccion.tags.isNotEmpty) ...[
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: leccion.tags.map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF152238),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                tag,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFFB4BCC8),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Contenido de la lección
                      _buildContenidoLccion(leccion.contenido),

                      const SizedBox(height: 32),

                      // Tip de Mauri
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AcademiaTheme.secondary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AcademiaTheme.secondary.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AcademiaTheme.secondary.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    '💡',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Tip de Mauri',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AcademiaTheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              '"La mayoría de las personas se consideran más agresivas de lo que realmente son. Cuando ves tu portafolio caer 30% en una semana, ¿vendes todo o duermes tranquilo? Esa es tu verdadera tolerancia al riesgo."',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFFF0D590),
                                fontStyle: FontStyle.italic,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Checklist de temas
                      const Text(
                        'LO QUE APRENDERÁS',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFB4BCC8),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...leccion.tags.map((tag) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: _isCompleted
                                      ? AcademiaTheme.success
                                      : const Color(0xFF1E3A5F),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Icon(
                                  _isCompleted ? Icons.check : Icons.circle_outlined,
                                  size: 12,
                                  color: _isCompleted ? Colors.white : const Color(0xFF6B7280),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                tag,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: _isCompleted
                                      ? const Color(0xFF6B7280)
                                      : Colors.white.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 32),

                      // Navegación entre lecciones
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF152238),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            if (prevLeccion != null)
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => LeccionScreen(
                                          leccionId: prevLeccion.id,
                                          cursoId: widget.cursoId,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.chevron_left,
                                        color: Color(0xFFB4BCC8),
                                        size: 20,
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          prevLeccion.titulo,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFFB4BCC8),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            else
                              const Expanded(child: SizedBox()),
                            Container(
                              width: 1,
                              height: 24,
                              color: const Color(0xFF2B5278),
                              margin: const EdgeInsets.symmetric(horizontal: 16),
                            ),
                            if (nextLeccion != null)
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => LeccionScreen(
                                          leccionId: nextLeccion.id,
                                          cursoId: widget.cursoId,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          nextLeccion.titulo,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFFB4BCC8),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.chevron_right,
                                        color: Color(0xFFB4BCC8),
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            else
                              const Expanded(child: SizedBox()),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Botón marcar como completada
                      if (!_isCompleted)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _markAsCompleted(provider),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AcademiaTheme.success,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle_outline, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'MARCAR COMO COMPLETADA',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      // Botón siguiente lección
                      if (nextLeccion != null) ...[
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              if (!_isCompleted) {
                                _markAsCompleted(provider);
                              }
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LeccionScreen(
                                    leccionId: nextLeccion.id,
                                    cursoId: widget.cursoId,
                                  ),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AcademiaTheme.secondary,
                              side: const BorderSide(color: AcademiaTheme.secondary),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _isCompleted ? 'SIGUIENTE LECCIÓN' : 'COMPLETAR Y CONTINUAR',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward, size: 18),
                              ],
                            ),
                          ),
                        ),
                      ],

                      // Si es la última lección
                      if (nextLeccion == null && _isCompleted)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF1E3A5F), Color(0xFF152238)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AcademiaTheme.secondary.withOpacity(0.5),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                '🎉',
                                style: TextStyle(fontSize: 40),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                '¡Curso completado!',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Has terminado todas las lecciones de ${curso.titulo}.',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.7),
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 20),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.popUntil(context, (route) => route.isFirst);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AcademiaTheme.secondary,
                                  foregroundColor: AcademiaTheme.primary,
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Ver todos los cursos',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),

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

  Widget _buildContenidoLccion(String contenido) {
    // Simple markdown-like rendering
    final lines = contenido.split('\n');
    List<Widget> widgets = [];

    for (final line in lines) {
      if (line.trim().isEmpty) {
        widgets.add(const SizedBox(height: 12));
      } else if (line.startsWith('# ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 12, top: 8),
            child: Text(
              line.substring(2),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        );
      } else if (line.startsWith('## ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8, top: 16),
            child: Text(
              line.substring(3),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AcademiaTheme.secondary,
              ),
            ),
          ),
        );
      } else if (line.startsWith('### ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6, top: 12),
            child: Text(
              line.substring(4),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        );
      } else if (line.startsWith('- ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '• ',
                  style: TextStyle(
                    fontSize: 14,
                    color: AcademiaTheme.secondary,
                  ),
                ),
                Expanded(
                  child: _buildRichText(line.substring(2)),
                ),
              ],
            ),
          ),
        );
      } else if (line.startsWith('1. ') || line.startsWith('2. ') || line.startsWith('3. ') || line.startsWith('4. ') || line.startsWith('5. ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: _buildRichText(line),
          ),
        );
      } else {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: _buildRichText(line),
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  Widget _buildRichText(String text) {
    // Simple bold and italic handling
    List<InlineSpan> spans = [];
    
    // Process **bold** text
    final regex = RegExp(r'\*\*(.+?)\*\*');
    int lastEnd = 0;
    
    for (final match in regex.allMatches(text)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: text.substring(lastEnd, match.start),
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFFB4BCC8),
            height: 1.7,
          ),
        ));
      }
      spans.add(TextSpan(
        text: match.group(1),
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          height: 1.7,
        ),
      ));
      lastEnd = match.end;
    }
    
    if (lastEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastEnd),
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFFB4BCC8),
          height: 1.7,
        ),
      ));
    }
    
    if (spans.isEmpty) {
      return Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFFB4BCC8),
          height: 1.7,
        ),
      );
    }
    
    return RichText(
      text: TextSpan(children: spans),
    );
  }
}