import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/recursos_provider.dart';
import '../models/recurso.dart';

class RecursosScreen extends StatefulWidget {
  const RecursosScreen({super.key});

  @override
  State<RecursosScreen> createState() => _RecursosScreenState();
}

class _RecursosScreenState extends State<RecursosScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late List<Animation<double>> _fadeAnimations;
  bool _isDownloading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
  }

  void _buildAnimations(int count) {
    _fadeAnimations = List.generate(
      count,
      (index) => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            (index * 0.1).clamp(0.0, 0.6),
            ((index * 0.1) + 0.4).clamp(0.4, 1.0),
            curve: Curves.easeOut,
          ),
        ),
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            _SearchBar(),
            _CategoriasFilter(),
            Expanded(child: _RecursosGrid(animationController: _animationController)),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecursosProvider>();
    final count = provider.recursosFiltrados.length;
    final total = provider.recursos.length;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '📚 Recursos',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$count de $total recursos',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.download_for_offline_outlined,
              color: Color(0xFF6366F1),
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          onChanged: (value) {
            context.read<RecursosProvider>().setBusqueda(value);
          },
          decoration: const InputDecoration(
            hintText: 'Buscar recursos...',
            hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
            prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF)),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }
}

class _CategoriasFilter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecursosProvider>();
    final categorias = provider.categorias;

    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categorias.length,
        itemBuilder: (context, index) {
          final categoria = categorias[index];
          final isSelected = provider.categoriaSeleccionada == categoria;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(categoria),
              selected: isSelected,
              onSelected: (_) => provider.setCategoria(categoria),
              backgroundColor: Colors.white,
              selectedColor: const Color(0xFF6366F1).withOpacity(0.15),
              labelStyle: TextStyle(
                color: isSelected ? const Color(0xFF6366F1) : const Color(0xFF6B7280),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected ? const Color(0xFF6366F1) : Colors.transparent,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            ),
          );
        },
      ),
    );
  }
}

class _RecursosGrid extends StatefulWidget {
  final AnimationController animationController;

  const _RecursosGrid({required this.animationController});

  @override
  State<_RecursosGrid> createState() => _RecursosGridState();
}

class _RecursosGridState extends State<_RecursosGrid> {
  late List<Animation<double>> _fadeAnimations;
  bool _animationsBuilt = false;

  @override
  void didUpdateWidget(_RecursosGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Rebuild animations when list changes
    if (mounted) {
      _buildAnimationsIfNeeded();
    }
  }

  void _buildAnimationsIfNeeded() {
    final provider = context.read<RecursosProvider>();
    final count = provider.recursosFiltrados.length;

    if (!_animationsBuilt || _fadeAnimations.length != count) {
      _fadeAnimations = List.generate(
        count,
        (index) => Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: widget.animationController,
            curve: Interval(
              (index * 0.08).clamp(0.0, 0.6),
              ((index * 0.08) + 0.3).clamp(0.3, 1.0),
              curve: Curves.easeOut,
            ),
          ),
        ),
      );
      _animationsBuilt = true;
      widget.animationController.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecursosProvider>();

    // Build animations on first build
    if (!_animationsBuilt && !provider.isLoading) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _buildAnimationsIfNeeded();
      });
    }

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final recursos = provider.recursosFiltrados;

    if (recursos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No se encontraron recursos',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: recursos.length,
      itemBuilder: (context, index) {
        final fadeAnim = _fadeAnimations.length > index
            ? _fadeAnimations[index]
            : const AlwaysStoppedAnimation(1.0);

        return FadeTransition(
          opacity: fadeAnim as Animation<double>,
          child: _RecursoCard(recurso: recursos[index]),
        );
      },
    );
  }
}

class _RecursoCard extends StatefulWidget {
  final Recurso recurso;

  const _RecursoCard({required this.recurso});

  @override
  State<_RecursoCard> createState() => _RecursoCardState();
}

class _RecursoCardState extends State<_RecursoCard> {
  bool _isDownloading = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _downloadRecurso(context, widget.recurso.downloadUrl),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen
            Expanded(
              flex: 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image.network(
                      widget.recurso.imagenUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFF6366F1).withOpacity(0.1),
                        child: const Icon(
                          Icons.menu_book_outlined,
                          size: 48,
                          color: Color(0xFF6366F1),
                        ),
                      ),
                      loadingBuilder: (_, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.grey[100],
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      },
                    ),
                  ),
                  // Badge tipo archivo
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getColorPorTipo(widget.recurso.tipoArchivo),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        widget.recurso.tipoArchivo,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  // Overlay de descarga
                  if (_isDownloading)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Contenido
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Categoría
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        widget.recurso.categoria,
                        style: const TextStyle(
                          color: Color(0xFF6366F1),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Título
                    Expanded(
                      child: Text(
                        widget.recurso.titulo,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A2E),
                          height: 1.2,
                        ),
                      ),
                    ),

                    // Botón descargar - MÁS GRANDE
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isDownloading
                            ? null
                            : () => _downloadRecurso(
                                context, widget.recurso.downloadUrl),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6366F1),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                              const Color(0xFF6366F1).withOpacity(0.5),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _isDownloading
                                  ? Icons.hourglass_top
                                  : Icons.download,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _isDownloading ? 'Abriendo...' : 'Descargar',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorPorTipo(String tipo) {
    switch (tipo.toUpperCase()) {
      case 'PDF':
        return const Color(0xFFEF4444);
      case 'XLSX':
      case 'XLS':
        return const Color(0xFF22C55E);
      case 'EPUB':
        return const Color(0xFF8B5CF6);
      default:
        return const Color(0xFF6366F1);
    }
  }

  Future<void> _downloadRecurso(BuildContext context, String url) async {
    if (_isDownloading) return;

    setState(() => _isDownloading = true);

    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No se pudo abrir el enlace'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isDownloading = false);
      }
    }
  }
}
