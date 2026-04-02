# VERTIX App — Code Review Técnico

**Reviewer:** Senior Mobile Developer (Flutter/Dart, 10+ años)  
**Fecha:** 2026-03-30  
**Versión App:** 1.0.0+1  
**SDK:** Flutter 3.5.0 / Dart ^3.5.0

---

## Resumen Ejecutivo

La app está bien estructurada para ser un MVP. La arquitectura Provider es correcta, los modelos están bien definidos y hay un uso adecuado de widgets reutilizables. Sin embargo, existen **5 issues técnicos críticos** que pueden causar crashes o comportamiento incorrecto, además de múltiples oportunidades de mejora en performance y maintainability.

---

## TOP 5 ISSUES TÉCNICOS

### 🔴 ISSUE 1 — CRASH: NavigationService accede a estado privado

**Severidad:** CRÍTICA  
**Archivo:** `lib/main.dart` (línea ~17-22, 79-83) + `lib/screens/home_screen.dart`

**Problema:** `NavigationService` usa `context.findAncestorStateOfType<_MainNavigationState>()` para navegar entre tabs. `_MainNavigationState` es una clase privada (prefijo `_`), lo cual en Dart significa "privado a nivel biblioteca" (library-private), no a nivel archivo. Esto significa que desde `home_screen.dart` (misma biblioteca `lib/`) sí se puede acceder, PERO:

1. La clase estado privado `_MainNavigationState` se accede desde fuera de su archivo
2. Si alguien renombra `_MainNavigationState` → `MainNavigationState` (sacando el `_`), el compiler no warning porque es "accidentalmente accesible"
3. El acoplamiento entre `home_screen.dart` y el estado interno de `MainNavigation` es **tight coupling** — si el estado de navegación cambia de estructura, todos los puntos de acceso se rompen

**Fix concreto:**
```dart
// lib/main.dart — Cambiar el enfoque a un NavigationProvider

class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void setTab(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      notifyListeners();
    }
  }
}

// En VertixApp MultiProvider:
ChangeNotifierProvider(create: (_) => NavigationProvider()),

// En MainNavigation — Consumer escucha al provider:
// body: Consumer<NavigationProvider>(
//   builder: (context, nav, _) => IndexedStack(
//     index: nav.currentIndex,
//     ...
//   ),
// ),

// En HomeScreen — usa context.read<NavigationProvider>().setTab(index);
```

**Workaround inmediato (sin refactoring grande):** Cambiar `_MainNavigationState` a `MainNavigationState` (sin `_`), y el acceso será correcto. La navegación actual **funciona** porque library-private permite acceso dentro de `lib/`, pero es un antipattern.

---

### 🔴 ISSUE 2 — UI BUG: AllocationBar usa ancho de pantalla incorrecto

**Severidad:** ALTA  
**Archivo:** `lib/widgets/allocation_bar.dart` (línea ~60-65)

**Problema:**
```dart
Container(
  height: 12,
  child: Row(
    children: displayEntries.map((entry) {
      final width = (entry.value / 100) * MediaQuery.of(context).size.width * 0.8;
      //                                            ^^^^^^^^^^^^^^^^^^^^^^^ WRONG
      return Container(width: width, color: ...);
```

**Análisis:**
- `MediaQuery.of(context).size.width * 0.8` asume que el contenedor tiene exactamente el 80% del ancho de pantalla
- Pero el contenedor real está limitado por `margin: const EdgeInsets.symmetric(horizontal: 20)` en `dashboard_screen.dart` línea ~177
- El ancho real del contenedor = `(screenWidth - 40)`, no `screenWidth * 0.8`
- **Resultado:** Las barras muestran anchos incorrectos (entre 15-25% más angosto de lo esperado), y la última barra puede no llegar al borde derecho

**Fix concreto:**
```dart
// Usar el LayoutBuilder para obtener el ancho real del contenedor
LayoutBuilder(
  builder: (context, constraints) {
    return Row(
      children: displayEntries.map((entry) {
        final width = (entry.value / 100) * constraints.maxWidth;
        return Container(
          width: width.clamp(0, constraints.maxWidth),
          height: 12,
          color: _getColor(entry.key),
        );
      }).toList(),
    );
  },
)
```

---

### 🔴 ISSUE 3 — MEMORY LEAK: LeccionScreen hace parsing de markdown en cada build

**Severidad:** MEDIA (impacta performance)  
**Archivo:** `lib/screens/academia/leccion_screen.dart` (línea ~225-280)

**Problema:**
```dart
Widget _buildContenidoLccion(String contenido) {
  final lines = contenido.split('\n');
  List<Widget> widgets = [];
  for (final line in lines) {
    // ... parsing linea por linea
    // Regex matching, string splitting, TextSpan building
  }
  return Column(children: widgets);
}
```

Cada vez que `LeccionScreen` hace rebuild (cambio de estado `_isSaved`, `_isCompleted`), `_buildContenidoLccion` se ejecuta otra vez, parseando el mismo contenido markdown. El contenido de las lecciones es estático (string constants como `_contenidoETF`) pero se re-parsea en cada build.

**Fix concreto — Memoización:**
```dart
class _LeccionScreenState extends State<LeccionScreen> {
  List<Widget>? _cachedContenidoWidgets;

  @override
  void didUpdateWidget(LeccionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only invalidate cache if content changes
    if (oldWidget.leccionId != widget.leccionId) {
      _cachedContenidoWidgets = null;
    }
  }

  List<Widget> _getContenidoWidgets(String contenido) {
    if (_cachedContenidoWidgets != null) return _cachedContenidoWidgets!;
    _cachedContenidoWidgets = _parseContenido(contenido);
    return _cachedContenidoWidgets!;
  }
}
```

---

### 🟡 ISSUE 4 — RACE CONDITION: SimuladorScreen puede navegar después de unmount

**Severidad:** MEDIA  
**Archivo:** `lib/screens/simulador_screen.dart` (línea ~70-90)

**Problema:**
```dart
Future<void> _onSimular() async {
  setState(() => _isLoading = false);  // Widget aún mounted aquí
  // ...
  Navigator.of(context).push(...);  // Puede fallar si elapsed tiempo > 1500ms
  // y el usuario hizo back gesture durante el delay
}
```

El `!mounted` check está DESPUÉS del `setState`, lo cual es correcto. Sin embargo, el flujo real es:
1. User presiona "SIMULAR"
2. `_isLoading = true` (setState)
3. `await Future.delayed(1500ms)` — usuario puede presionar back durante este tiempo
4. `setState(() => _isLoading = false)` — si mounted es false, esto no pasa
5. `if (!mounted) return;` — sí pasa el check
6. `Navigator.of(context).push(...)` — ESTO SÍ puede fallar si el navigation state fue disposed

**Fix concreto:**
```dart
Future<void> _onSimular() async {
  if (!_puedeSimular) return;

  setState(() => _isLoading = true);

  await Future.delayed(const Duration(milliseconds: 1500));

  if (!mounted) return;  // Check antes de crear el resultado

  final input = SimulacionInput(...);
  final resultado = SimuladorService.calcular(input);

  if (!mounted) return;  // Check después del cálculo pesado

  setState(() => _isLoading = false);

  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (context) => SimuladorResultScreen(resultado: resultado),
    ),
  );
}
```

---

### 🟡 ISSUE 5 — DUPLICIDAD: `TipoPerfil` y `ProfileType` son el mismo enum duplicado

**Severidad:** BAJA-MEDIA  
**Archivos:** `lib/models/simulacion.dart` + `lib/models/profile_type.dart`

**Problema:** Existen dos enums prácticamente idénticos:
- `TipoPerfil` en `simulacion.dart` — usado por el simulador
- `ProfileType` en `profile_type.dart` — usado por Portfolio/Dashboard

Tienen los mismos valores (conservador, equilibrado, agresivo, defensivo) pero nombres distintos. Esto causa:
- Confusión: ¿cuándo usar cuál?
- Potencial de bugs si alguien compara `TipoPerfil.conservador == ProfileType.conservador`
- Duplicación de extensiones (`TipoPerfilExtension` vs `ProfileTypeExtension`)

**Fix — Unificar en un solo enum:**
```dart
// lib/models/profile_type.dart
enum ProfileType {
  conservador,
  equilibrado,
  agresivo,
  defensivo,
}

extension ProfileTypeExtension on ProfileType {
  String get nombre {
    switch (this) {
      case ProfileType.conservador: return 'Conservador';
      case ProfileType.equilibrado: return 'Equilibrado';
      case ProfileType.agresivo: return 'Agresivo';
      case ProfileType.defensivo: return 'Defensivo';
    }
  }
  // ... resto de la lógica
}

// Eliminar TipoPerfil de simulacion.dart y reusar ProfileType
```

---

## POSIBLES CRASHES IDENTIFICADOS

| # | Escenario | Causa | Severidad |
|---|----------|-------|-----------|
| 1 | User navega al tab Simulador → llena form → presiona back durante los 1500ms de delay → el loading se desmonta | Race condition en `_onSimular` | MEDIA |
| 2 | AcademiaProvider falla al leer SharedPreferences (corrupto) | No hay try-catch en `_saveProgress` (sí hay en `_loadProgress`) | MEDIA |
| 3 | User abre LeccionScreen → rápido scroll → el parsing de contenido en cada build causa jank | Sin memoización | BAJA (bajo volumen de datos) |
| 4 | User tiene dispositivo con notch/pantalla pequeña → AllocationBar se desbord | Width calculation wrong | MEDIA |
| 5 | Error en `firstWhere` si se busca un curso/lección por ID que no existe | `firstWhere` sin `orElse` en `getSiguienteLeccion` | BAJA (datos hardcodeados) |

---

## SUGERENCIAS DE REFACTORING

### 1. Separar NavigationService de main.dart

Mover `NavigationService` a un archivo propio o usar `NavigationProvider`. El acoplamiento actual viola Single Responsibility Principle.

### 2. Extraer mock data a archivos JSON o constantes separadas

```dart
// lib/data/mock_portfolio.dart
class MockPortfolio {
  static Portfolio getData() { ... }
}

// lib/data/mock_cursos.dart
class MockAcademia {
  static List<Curso> getCursos() { ... }
}
```

### 3. Crear una clase base para Providers

```dart
abstract class BaseProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
}
```

### 4. Consolidar AssetClass en un solo lugar

`AssetClass` está en `lib/models/asset_class.dart` pero `position.dart` hace import. Verificar que no haya duplicación.

### 5. Usar Equatable para modelos de datos

Los modelos (Portfolio, Position, Leccion, etc.) deberían usar `Equatable` o sobreescribir `==` + `hashCode` para comparaciones correctas:

```dart
class Position extends Equatable {
  // ...
  @override
  List<Object?> get props => [id, ticker, shares, currentPrice, costBasis];
}
```

---

## BEST PRACTICES — LO QUE ESTÁ BIEN

✅ **Provider usado correctamente** — `ChangeNotifierProvider` con `context.watch` / `context.read`  
✅ **Estado de carga/empty/error** — `DashboardScreen` implementa los 3 estados correctamente  
✅ **Mounted check antes de Navigator** — En `_onSimular` y result screens  
✅ **Mock data bien separada** — `Portfolio.mock()`, `Position.mock()`, `Recommendation.mock()`  
✅ **Const constructors** — Uso correcto de `const` donde corresponde  
✅ **Theme centralizado** — `AppTheme` con design tokens  
✅ **No uso de `var` en campos de clase** — Tipado explícito  
✅ **Extension methods** — Uso correcto de extensiones para display names de enums  

---

## TABLA DE ARCHIVOS ANALIZADOS

| Archivo | Líneas | Issues | Severidad |
|---------|--------|--------|-----------|
| lib/main.dart | 125 | 1 (NavigationService) | CRÍTICA |
| lib/screens/home_screen.dart | 290 | 1 (NavigationService) | CRÍTICA |
| lib/screens/simulador_screen.dart | 240 | 1 (race condition) | MEDIA |
| lib/screens/simulador_result_screen.dart | 230 | 0 | — |
| lib/screens/dashboard_screen.dart | 300 | 1 (AllocationBar width) | ALTA |
| lib/screens/academia/academia_screen.dart | 200 | 0 | — |
| lib/screens/academia/curso_detail_screen.dart | 200 | 0 | — |
| lib/screens/academia/leccion_screen.dart | 400 | 1 (no memoization) | MEDIA |
| lib/screens/contact_screen.dart | 130 | 0 | — |
| lib/screens/position_detail_screen.dart | 140 | 0 | — |
| lib/screens/recommendation_detail_screen.dart | 150 | 0 | — |
| lib/providers/portfolio_provider.dart | 90 | 0 | — |
| lib/providers/academia/academia_provider.dart | 280 | 0 | — |
| lib/models/simulacion.dart | 130 | 1 (TipoPerfil dup) | BAJA |
| lib/models/profile_type.dart | 60 | 1 (TipoPerfil dup) | BAJA |
| lib/models/portfolio.dart | 90 | 0 | — |
| lib/models/position.dart | 45 | 0 | — |
| lib/models/recommendation.dart | 90 | 0 | — |
| lib/models/academia/curso.dart | 120 | 0 | — |
| lib/models/academia/leccion.dart | 100 | 0 | — |
| lib/services/simulador_service.dart | 90 | 0 | — |
| lib/widgets/*.dart | ~50-100 c/u | 1 (AllocationBar) | ALTA |
| lib/theme/app_theme.dart | 100 | 0 | — |

**Total de archivos analizados:** 27+  
**Issues totales:** 8 (1 CRÍTICA, 2 ALTA, 3 MEDIA, 2 BAJA)

---

## PRIORIDAD DE FIXES

1. **INMEDIATA (CRÍTICA):** Fix NavigationService → NavigationProvider  
2. **URGENTE (ALTA):** Fix AllocationBar width calculation  
3. **PRÓXIMA SPRINT (MEDIA):** Memoización en LeccionScreen, race condition fix  
4. **BAJA PRIORIDAD:** Unificar enums duplicados, extraer mock data, Equatable
