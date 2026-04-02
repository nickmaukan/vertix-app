import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/academia/curso.dart';
import '../../models/academia/leccion.dart';

class AcademiaProvider extends ChangeNotifier {
  static const String _progressKey = 'academia_progress';
  static const String _savedLessonsKey = 'academia_saved';

  Map<String, LessonProgress> _lessonProgress = {};
  Set<String> _savedLessonIds = {};
  bool _isLoading = true;

  // Mock data cursos
  final List<Curso> _cursos = [
    Curso(
      id: 'fundamentos',
      titulo: 'Fundamentos de Inversión',
      descripcion: 'Aprende los conceptos básicos para empezar a invertir.',
      icono: '📊',
      nivel: CourseLevel.basic,
      lecciones: [
        Leccion(
          id: 'f1',
          titulo: '¿Qué es un ETF?',
          duracion: '8 min',
          tipo: LessonType.text,
          contenido: _contenidoETF,
          tags: ['ETF', 'Conceptos básicos'],
        ),
        Leccion(
          id: 'f2',
          titulo: 'Tipos de ETFs',
          duracion: '10 min',
          tipo: LessonType.text,
          contenido: _contenidoTiposETF,
          tags: ['ETF', 'Tipos'],
        ),
        Leccion(
          id: 'f3',
          titulo: 'Perfiles de riesgo',
          duracion: '12 min',
          tipo: LessonType.text,
          contenido: _contenidoPerfilesRiesgo,
          tags: ['Riesgo', 'Perfil'],
        ),
        Leccion(
          id: 'f4',
          titulo: 'Cómo empezar',
          duracion: '15 min',
          tipo: LessonType.text,
          contenido: _contenidoComoEmpezar,
          tags: ['Guía', 'Primeros pasos'],
        ),
      ],
    ),
    Curso(
      id: 'mercado',
      titulo: 'Lectura de Mercado',
      descripcion: 'Entiende cómo funcionan los mercados.',
      icono: '📈',
      nivel: CourseLevel.intermediate,
      prerrequisitoId: 'fundamentos',
      lecciones: [
        Leccion(
          id: 'm1',
          titulo: 'Entender los gráficos',
          duracion: '10 min',
          tipo: LessonType.text,
          contenido: _contenidoGraficos,
          tags: ['Gráficos', 'Análisis'],
        ),
        Leccion(
          id: 'm2',
          titulo: 'Indicadores básicos',
          duracion: '12 min',
          tipo: LessonType.text,
          contenido: _contenidoIndicadores,
          tags: ['Indicadores', 'Análisis técnico'],
        ),
      ],
    ),
  ];

  List<Curso> get cursos => _cursos;
  Map<String, LessonProgress> get lessonProgress => _lessonProgress;
  Set<String> get savedLessonIds => _savedLessonIds;
  bool get isLoading => _isLoading;

  AcademiaProvider() {
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Load lesson progress
      final progressJson = prefs.getString(_progressKey);
      if (progressJson != null) {
        final Map<String, dynamic> decoded = json.decode(progressJson);
        _lessonProgress = decoded.map(
          (key, value) => MapEntry(key, LessonProgress.fromJson(value)),
        );
      }
      
      // Load saved lessons
      final savedJson = prefs.getString(_savedLessonsKey);
      if (savedJson != null) {
        _savedLessonIds = Set<String>.from(json.decode(savedJson));
      }
    } catch (e) {
      debugPrint('Error loading academia progress: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final progressEncoded = json.encode(
        _lessonProgress.map((key, value) => MapEntry(key, value.toJson())),
      );
      await prefs.setString(_progressKey, progressEncoded);
      await prefs.setString(_savedLessonsKey, json.encode(_savedLessonIds.toList()));
    } catch (e) {
      debugPrint('Error saving academia progress: $e');
    }
  }

  // Get progress for a specific lesson
  LessonProgress getLessonProgress(String lessonId) {
    return _lessonProgress[lessonId] ?? LessonProgress(leccionId: lessonId);
  }

  // Get progress for a course
  CourseProgress getCourseProgress(String cursoId) {
    final curso = _cursos.firstWhere(
      (c) => c.id == cursoId,
      orElse: () => const Curso(id: '', titulo: '', descripcion: ''),
    );
    
    int completadas = 0;
    for (final leccion in curso.lecciones) {
      final progress = getLessonProgress(leccion.id);
      if (progress.status == LessonStatus.completed) {
        completadas++;
      }
    }
    
    return CourseProgress(
      cursoId: cursoId,
      leccionesCompletadas: completadas,
      isCompleted: completadas == curso.cantidadLecciones && curso.cantidadLecciones > 0,
    );
  }

  // Get all completed lessons count
  int get totalLeccionesCompletadas {
    return _lessonProgress.values
        .where((p) => p.status == LessonStatus.completed)
        .length;
  }

  // Get total lessons count
  int get totalLecciones {
    return _cursos.fold(0, (sum, c) => sum + c.cantidadLecciones);
  }

  // Get completed courses count
  int get cursosCompletados {
    return _cursos.where((c) => getCourseProgress(c.id).isCompleted).length;
  }

  // Get total courses count
  int get totalCursos => _cursos.length;

  // Mark a lesson as completed
  Future<void> marcarLeccionCompletada(String lessonId) async {
    _lessonProgress[lessonId] = LessonProgress(
      leccionId: lessonId,
      status: LessonStatus.completed,
      completedAt: DateTime.now(),
    );
    notifyListeners();
    await _saveProgress();
  }

  // Toggle saved lesson
  Future<void> toggleSavedLesson(String lessonId) async {
    if (_savedLessonIds.contains(lessonId)) {
      _savedLessonIds.remove(lessonId);
    } else {
      _savedLessonIds.add(lessonId);
    }
    notifyListeners();
    await _saveProgress();
  }

  // Check if lesson is saved
  bool isLessonSaved(String lessonId) {
    return _savedLessonIds.contains(lessonId);
  }

  // Get next lesson in course
  Leccion? getSiguienteLeccion(String cursoId, String leccionId) {
    final curso = _cursos.firstWhere(
      (c) => c.id == cursoId,
      orElse: () => const Curso(id: '', titulo: '', descripcion: ''),
    );
    
    final index = curso.lecciones.indexWhere((l) => l.id == leccionId);
    if (index == -1 || index >= curso.lecciones.length - 1) {
      return null;
    }
    return curso.lecciones[index + 1];
  }

  // Get previous lesson in course
  Leccion? getLeccionAnterior(String cursoId, String leccionId) {
    final curso = _cursos.firstWhere(
      (c) => c.id == cursoId,
      orElse: () => const Curso(id: '', titulo: '', descripcion: ''),
    );
    
    final index = curso.lecciones.indexWhere((l) => l.id == leccionId);
    if (index <= 0) {
      return null;
    }
    return curso.lecciones[index - 1];
  }

  // Check if course is unlocked (prerrequisitos completados)
  bool isCursoDesbloqueado(String cursoId) {
    final curso = _cursos.firstWhere(
      (c) => c.id == cursoId,
      orElse: () => const Curso(id: '', titulo: '', descripcion: ''),
    );
    
    if (curso.prerrequisitoId == null) return true;
    
    final prerrequisitoProgress = getCourseProgress(curso.prerrequisitoId!);
    return prerrequisitoProgress.isCompleted;
  }

  // Get curso by ID
  Curso? getCursoPorId(String cursoId) {
    try {
      return _cursos.firstWhere((c) => c.id == cursoId);
    } catch (_) {
      return null;
    }
  }

  // Get leccion by ID
  Leccion? getLeccionPorId(String leccionId) {
    for (final curso in _cursos) {
      try {
        return curso.lecciones.firstWhere((l) => l.id == leccionId);
      } catch (_) {
        continue;
      }
    }
    return null;
  }

  // Get curso that contains a lesson
  Curso? getCursoDeLeccion(String leccionId) {
    for (final curso in _cursos) {
      if (curso.lecciones.any((l) => l.id == leccionId)) {
        return curso;
      }
    }
    return null;
  }
}

// Placeholder content for lessons
const String _contenidoETF = '''
# ¿Qué es un ETF?

Un **ETF (Exchange-Traded Fund)** es un fondo de inversión que cotiza en la bolsa de valores como si fuera una acción. Permite a los inversores comprar una cesta de activos (acciones, bonos, materias primas) con una sola inversión.

## ¿Por qué son populares?

- **Diversificación instantánea**: Al comprar un ETF, instantáneamente posees cientos o miles de empresas.
- **Bajos costos**: Las comisiones de los ETFs suelen ser menores que las de fondos tradicionales.
- **Transparencia**: Puedes ver qué activos contiene el ETF en cualquier momento.
- **Flexibilidad**: Se compran y venden como acciones normales durante el día.

## Ejemplos populares

- **SPY**: El ETF más grande del mundo, sigue al S&P 500
- **QQQ**: Sigue al Nasdaq 100 (empresas tecnológicas)
- **VOO**: Alternativa más económica a SPY

## 💡 Tip de Mauri

"EI ETF más popular del mundo es el SPY, que sigue al S&P 500. Con una sola compra, obtienes exposición a las 500 empresas más grandes de Estados Unidos."
''';

const String _contenidoTiposETF = '''
# Tipos de ETFs

No todos los ETFs son iguales. Existen diferentes tipos según lo que invertido:

## 1. ETFs de Índices
Sigue un índice bursátil como el S&P 500. Son los más populares y recomendados para principiantes.

## 2. ETFs Sectoriales
Invierten en un sector específico: tecnología, salud, energía, etc.

## 3. ETFs de Bonos
Invierten en bonos de gobierno o corporativos. Menos volátiles, ideales para perfiles conservadores.

## 4. ETFs de Dividendos
Se enfocan en empresas que pagan dividendos regularmente.

## 5. ETFs de Materias Primas
Siguen el precio de oro, petróleo, agrícolas, etc.

## 💡 Tip de Mauri

"Si estás empezando, los ETFs de índices como el S&P 500 son tu mejor opción.ason simplicity y diversificación."
''';

const String _contenidoPerfilesRiesgo = '''
# Perfiles de Riesgo

Tu **perfil de riesgo** define cuánto dinero estás dispuesto a perder para ganar un retorno mayor. No es solo sobre cuánto puedes perder, sino cuánto estás dispuesto a VER perder sin entrar en pánico.

## Los 4 Perfiles Principales

### 1. 🐢 CONSERVADOR
- **Prioridad**: Preservar capital
- **Retorno esperado**: 4-6% anual
- **Tolerancia**: Baja a volatilidad
- **Portafolio típico**: 80% bonos, 20% acciones

### 2. ⚖️ EQUILIBRADO
- **Prioridad**: Crecimiento moderado
- **Retorno esperado**: 6-9% anual
- **Tolerancia**: Media
- **Portafolio típico**: 50% acciones, 50% bonos

### 3. 🚀 AGRESIVO
- **Prioridad**: Maximizar returns
- **Retorno esperado**: 10-15% anual
- **Tolerancia**: Alta
- **Portafolio típico**: 90% acciones, 10% bonos

### 4. 🛡️ DEFENSIVO
- **Prioridad**: Protección extrema
- **Retorno esperado**: 2-4% anual
- **Tolerancia**: Ninguna
- **Portafolio típico**: 100% bonos/fixed income

## 💡 Tip de Mauri

"La mayoría de las personas se consideran más agresivas de lo que realmente son. Cuando ves tu portafolio caer 30% en una semana, ¿vendes todo o duermes tranquilo? Esa es tu verdadera tolerancia al riesgo."
''';

const String _contenidoComoEmpezar = '''
# Cómo Empezar a Invertir

Ahora que conoces los conceptos básicos, es hora de dar el paso. Aquí te guiar paso a paso.

## 1. Define tu Perfil de Riesgo
Antes de invertir, conoce tu perfil. Esto determinará tu estrategia.

## 2. Establece tu Horizonte de Tiempo
- ¿Para qué estás invirtiendo?
- ¿Cuándo necesitarás ese dinero?

## 3. Elige un Broker
Para invertir necesitas una plataforma que te permita comprar ETFs:
- **Interactive Brokers**: El más popular para inversores internacionales
- **DEGIRO**: Buena opción para europeos
- **Local**: Busca brokers disponibles en tu país

## 4. Comienza con un Plan
- Decide cuánto puedes invertir mensualmente
- No necesitas grandes cantidades para empezar
- Lo importante es la constancia

## 5. Diversifica
No pongas todo en un solo lugar. Distribuye tu inversión.

## Checklist Práctico

- [ ] Definí mi perfil de riesgo
- [ ] Investigué brokers disponibles en mi país
- [ ] Abrí mi cuenta de inversión
- [ ] Definí mi monto mensual a invertir
- [ ] Hice mi primera inversión

## 💡 Tip de Mauri

"No necesitas \$10,000 para empezar. Con \$100 al mes en un ETF de índice, en 20 años tendrás un portafolio significativo. EI secreto es la constancia."
''';

const String _contenidoGraficos = '''
# Entender los Gráficos

Los gráficos son la herramienta fundamental para entender cómo se mueve el mercado. Aquí aprenderás a leerlos.

## Tipos de Gráficos

### Gráfico de Líneas
El más simple. Une los precios de cierre de cada día.

### Gráfico de Barras
Muestra precio de apertura, cierre, máximo y mínimo.

### Velas Japonesas (Candlesticks)
La más popular entre traders. Muestra la misma información pero de forma más visual.

## Partes de una Vela
- ** Cuerpo**: Precio de apertura a cierre
- ** Mechas (shadows)**: Máximos y mínimos del día
- ** Verde/Blanco**: Precio subió en el día
- ** Rojo/Negro**: Precio bajó en el día

## Timeframes
- **Diario**: Para ver tendencias a largo plazo
- **Semanal**: Para análisis de mediano plazo
- **1 hora / 15 min**: Para trading activo

## 💡 Tip de Mauri

"Para inversionistas a largo plazo, el gráfico diario es suficiente. No necesitas ver cada fluctuación de minutos."
''';

const String _contenidoIndicadores = '''
# Indicadores Básicos

Los indicadores son fórmulas matemáticas que nos ayudan a interpretar el precio y tomar decisiones.

## 1. Medias Móviles (MA)

La más popular es la **media móvil simple (SMA)** de 50 y 200 días. Cuando el precio está por encima, tendencia es alcista.

## 2. RSI (Relative Strength Index)

Mide si un activo está sobrecomprado o sobrevendido:
- **RSI > 70**: Puede estar sobrecomprado (posible caída)
- **RSI < 30**: Puede estar sobrevendido (posible subida)

## 3. MACD

Muestra la relación entre dos medias móviles. Se usa para identificar cambios de tendencia.

## Cómo Usarlos

No uses un solo indicador. Combina 2-3 para confirmar señales.

## 💡 Tip de Mauri

"Los indicadores son herramientas, no verdades absolutas. Úsalos para confirmar lo que ya ves en el gráfico, no para predicir el futuro."
''';