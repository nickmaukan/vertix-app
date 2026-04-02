import 'package:flutter/foundation.dart';
import '../models/recurso.dart';

class RecursosProvider extends ChangeNotifier {
  List<Recurso> _recursos = [];
  String _categoriaSeleccionada = 'Todas';
  String _busqueda = '';
  bool _isLoading = true;

  List<Recurso> get recursos => _recursos;
  String get categoriaSeleccionada => _categoriaSeleccionada;
  String get busqueda => _busqueda;
  bool get isLoading => _isLoading;

  List<String> get categorias {
    final cats = _recursos.map((r) => r.categoria).toSet().toList();
    cats.insert(0, 'Todas');
    return cats;
  }

  List<Recurso> get recursosFiltrados {
    return _recursos.where((r) {
      final matchCategoria = _categoriaSeleccionada == 'Todas' ||
          r.categoria == _categoriaSeleccionada;
      final matchBusqueda = _busqueda.isEmpty ||
          r.titulo.toLowerCase().contains(_busqueda.toLowerCase()) ||
          r.descripcion.toLowerCase().contains(_busqueda.toLowerCase());
      return matchCategoria && matchBusqueda;
    }).toList();
  }

  RecursosProvider() {
    _loadRecursos();
  }

  void _loadRecursos() {
    // Datos de ejemplo - Fácil de editar o reemplazar por JSON
    _recursos = [
      const Recurso(
        id: '1',
        titulo: 'Guía de Inversiones para Principiantes',
        descripcion: 'Aprende los fundamentos de invertir en bolsa desde cero.',
        imagenUrl: 'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?w=400',
        downloadUrl: 'https://example.com/guiainversion.pdf',
        categoria: 'Inversión',
        tipoArchivo: 'PDF',
      ),
      const Recurso(
        id: '2',
        titulo: 'Manual de ETFs',
        descripcion: 'Todo lo que necesitas saber sobre ETFs y cómo invertir en ellos.',
        imagenUrl: 'https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?w=400',
        downloadUrl: 'https://example.com/manualetfs.pdf',
        categoria: 'Inversión',
        tipoArchivo: 'PDF',
      ),
      const Recurso(
        id: '3',
        titulo: 'Plantilla de Portafolio',
        descripcion: 'Plantilla en Excel para rastrear tu portafolio de inversiones.',
        imagenUrl: 'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=400',
        downloadUrl: 'https://example.com/plantilla-portafolio.xlsx',
        categoria: 'Herramientas',
        tipoArchivo: 'XLSX',
      ),
      const Recurso(
        id: '4',
        titulo: 'Curso de Análisis Técnico',
        descripcion: 'Aprende a leer gráficos y usar indicadores técnicos.',
        imagenUrl: 'https://images.unsplash.com/photo-1642790106117-e829e14a795f?w=400',
        downloadUrl: 'https://example.com/analisis-tecnico.pdf',
        categoria: 'Educación',
        tipoArchivo: 'PDF',
      ),
      const Recurso(
        id: '5',
        titulo: 'Checklist dedue Diligence',
        descripcion: 'Lista completa para evaluar empresas antes de invertir.',
        imagenUrl: 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=400',
        downloadUrl: 'https://example.com/due-diligence.pdf',
        categoria: 'Inversión',
        tipoArchivo: 'PDF',
      ),
      const Recurso(
        id: '6',
        titulo: 'Glosario Financiero',
        descripcion: 'Diccionario de términos financieros que necesitas conocer.',
        imagenUrl: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400',
        downloadUrl: 'https://example.com/glosario.pdf',
        categoria: 'Educación',
        tipoArchivo: 'PDF',
      ),
      const Recurso(
        id: '7',
        titulo: 'Estrategias de Dividendos',
        descripcion: 'Cómo construir un portafolio de dividendos sostenibles.',
        imagenUrl: 'https://images.unsplash.com/photo-1579532537598-459ecdaf39cc?w=400',
        downloadUrl: 'https://example.com/dividendos.pdf',
        categoria: 'Inversión',
        tipoArchivo: 'PDF',
      ),
      const Recurso(
        id: '8',
        titulo: 'Calculadora de Riesgo',
        descripcion: 'Herramienta Excel para calcular el riesgo de tu portafolio.',
        imagenUrl: 'https://images.unsplash.com/photo-1554224154-26032ffc0d07?w=400',
        downloadUrl: 'https://example.com/calculadora-riesgo.xlsx',
        categoria: 'Herramientas',
        tipoArchivo: 'XLSX',
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  void setCategoria(String categoria) {
    _categoriaSeleccionada = categoria;
    notifyListeners();
  }

  void setBusqueda(String busqueda) {
    _busqueda = busqueda;
    notifyListeners();
  }

  // Método para agregar un recurso (para uso futuro con JSON real)
  void agregarRecurso(Recurso recurso) {
    _recursos.add(recurso);
    notifyListeners();
  }

  // Método para eliminar un recurso
  void eliminarRecurso(String id) {
    _recursos.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}
