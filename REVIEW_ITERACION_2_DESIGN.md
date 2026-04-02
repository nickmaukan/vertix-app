# REVIEW ITERACIÓN 2 — DISEÑO VERTIX APP

**Fecha:** 2026-03-30
**Rol:** Product Designer Senior | +12 años fintech
**Revisión:** Archivos de screens y widgets post-fixes de iteración 1

---

## RESUMEN EJECUTIVO

Los fixes de Academia theme y Dashboard AppBar fueron correctos. Sin embargo, hay inconsistencias sistemáticas en el uso del tema, tipografía, colores hardcodeados, y patrones de navegación que requieren corrección.

---

## ISSUE 1: COLORES HARCODEADOS EN DASHBOARD [CRÍTICO]

**Ubicación:** `dashboard_screen.dart` línea 42
**Problema:** 
```dart
backgroundColor: Colors.white,  // Hardcodeado
foregroundColor: AppTheme.textPrimary, // Mezcla de approaches
```

El AppBar usa `Colors.white` como background, pero `AppTheme.surface` (#F8FAFC) es el color definido para fondos. Además, `AppTheme.background` es `Colors.white` — existe duplicación conceptual.

**Recomendación:**
- Unificar: `backgroundColor: AppTheme.background`
- O crear un token específico para AppBar backgrounds en apps light: `AppTheme.appBarBackground`

---

## ISSUE 2: GRADIENTE EN HOME SCREEN NO MATCHEA THEMES [CRÍTICO]

**Ubicación:** `home_screen.dart` línea 32-36
```dart
gradient: LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [AppTheme.primary, Color(0xFF0D3A5F)],  // ← Hardcodeado
),
```

`Color(0xFF0D3A5F)` no existe en `AppTheme`. Debería ser `AppTheme.primary.withOpacity(0.8)` o definir un color específico.

**Recomendación:** Crear `AppTheme.primaryDark = Color(0xFF0D3A5F)` y usarlo consistentemente.

---

## ISSUE 3: SKELETON LOADING COLORS NO USAN THEME [ALTO]

**Ubicación:** `dashboard_screen.dart` líneas 53-80
```dart
Container(height: 14, width: 80, color: Colors.grey.shade300),
```

`Colors.grey` es un color del sistema, no del tema de Vertix. Si el tema cambia, los skeletons se rompen.

**Recomendación:**
- Definir `AppTheme.skeletonBase`, `AppTheme.skeletonHighlight`
- O usar directamente los colores del light theme: `AppTheme.surface`, `AppTheme.textSecondary.withOpacity(0.1)`

---

## ISSUE 4: INCONSISTENCIA EN APPBAR PATTERNS [ALTO]

| Screen | AppBar Pattern |
|--------|----------------|
| Dashboard | `backgroundColor: Colors.white` + `AppTheme.textPrimary` |
| Simulador | `backgroundColor: AppTheme.primary` + `Colors.white` |
| Position Detail | `backgroundColor: AppTheme.surface` + `AppTheme.textPrimary` |
| Home (SliverAppBar) | Sin background explícito |
| Profiles | `AppBar()` default |
| Plans | `AppBar()` default |

No hay un patrón unificado para AppBars.

**Recomendación:** Definir un widget `VertixAppBar` o统一的 `AppBarTheme` en `ThemeData` que se aplique globalmente.

---

## ISSUE 5: HOME SCREEN SKEWED NAVIGATION ARCHITECTURE [MEDIO-ALTO]

**Ubicación:** `home_screen.dart`
```dart
Scaffold(
  body: CustomScrollView(
    slivers: [
      SliverAppBar(...)
```

Home usa `SliverAppBar` con `CustomScrollView`, pero todas las demás screens usan `Scaffold` + `AppBar` standard. Esto crea dos patrones de navegación.

**Recomendación:** Convertir Home a patrón standard con `Scaffold(appBar: AppBar(...))`. Slivers son para scroll effects, pero aquí no aportan valor que justifique la inconsistencia.

---

## ISSUE 6: TRUST BAR CON COLOR HARCODEADO [MEDIO]

**Ubicación:** `home_screen.dart` línea 64
```dart
Container(
  padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
  color: AppTheme.primary,  // OK
  child: ...
```

El Trust Bar usa `AppTheme.primary` — esto está bien. Pero el gradient hero usa color hardcodeado (Issue 2).

---

## ISSUE 7: INCONSISTENCY EN BORDER RADIUS [MEDIO]

| Widget | Border Radius |
|--------|---------------|
| `DashboardScreen` cards | `BorderRadius.circular(20)` |
| `HomeScreen` cards | `BorderRadius.circular(16)` |
| `PositionDetailScreen` header | `BorderRadius.circular(20)` |
| `RecommendationCard` | `BorderRadius.circular(16)` |

**Recomendación:** Unificar en el theme:
```dart
static const double radiusSm = 8.0;
static const double radiusMd = 12.0;
static const double radiusLg = 16.0;
static const double radiusXl = 20.0;  // ← Estandarizar
```

---

## ISSUE 8: PROFILES SCREEN TIENE TEXTO EN VOSEVO [MEDIO]

**Ubicación:** `profiles_screen.dart` línea 16
```dart
'Encontrá el perfil que va con vos'  // ← "Encontrá" convos
```

Pero en otras screens se usa español neutro ("tu", "tu"):
- `simulador_screen.dart`: "tu dinero" ✓
- `dashboard_screen.dart`: "tu portafolio" ✓
- `academia_screen.dart`: "tu" ✓

Inconsistente registro dialectal.

**Recomendación:** Usar español neutro ("tu") consistentemente en toda la app.

---

## ISSUE 9: CARD SHADOWS INCONSISTENTES [MEDIO]

| Screen | Shadow approach |
|--------|----------------|
| Dashboard | `color: Colors.black.withOpacity(0.03)` |
| Home | `color: Colors.black.withOpacity(0.04)` |
| RecommendationCard | `color: Colors.black.withOpacity(0.03)` |

Los valores de opacity no están sistematizados.

**Recomendación:** En `AcademiaTheme`, ya hay shadows definidas:
```dart
static BoxShadow shadowSm = BoxShadow(
  color: Colors.black.withOpacity(0.1),  // ← 0.1 no 0.03
  blurRadius: 4,
  offset: const Offset(0, 2),
);
```

Unificar shadows bajo el theme.

---

## ISSUE 10: PADDING/MARGIN PATTERNS NO SISTEMATIZADOS [MEDIO]

| Screen | Padding horizontal |
|--------|-------------------|
| Dashboard | 20px |
| Home | 20px |
| Simulador | 20px |
| Profiles | 20px |
| Plans | 20px |
| Academia (dark) | 16px |

El estándar es 20px en light mode, 16px en dark mode. Academia está correcto, pero no hay variable que enforce esto.

**Recomendación:** Crear constantes de spacing en `AppTheme`:
```dart
static const double paddingScreen = 20.0;
static const double paddingCard = 16.0;
```

---

## ISSUE 11: REUTILIZACIÓN DE WIDGETS — PERFIL SELECTOR [MEDIO]

**Ubicación:** `simulador_screen.dart` — `_PreviewCard`

Este widget es específico del simulador pero podría reutilizarse en otras partes (dashboard preview, por ejemplo).

**Recomendación:** Mover `_PreviewCard` a `widgets/` para reutilización. Nombre sugerido: `simulation_preview_card.dart`.

---

## ISSUE 12: PERFIL SELECTOR WIDGET — FUERA DE CONTEXTO [BAJO]

El widget `PerfilSelector` no está en la carpeta widgets principal, sino inline en el screen. Si se reutiliza en otros lugares, debe extraerse.

**Recomendación:** Verificar si `PerfilSelector` se usa en más de un lugar. Si sí, mover a `widgets/`.

---

## PRIORIZACIÓN

| Priority | Issues |
|----------|--------|
| **CRÍTICO** | #1 (Dashboard colors), #2 (Home gradient hardcodeado) |
| **ALTO** | #3 (Skeleton colors), #4 (AppBar patterns inconsistency), #5 (Sliver vs standard nav) |
| **MEDIO** | #7 (Border radius), #9 (Shadows), #10 (Spacing), #11 (Preview card reuse) |
| **BAJO** | #8 (Voseo), #12 (PerfilSelector location) |

---

## RECOMENDACIONES GENERALES

1. **Crear un Design System Token document** que incluya:
   - Colors (con aliases para uso semántico)
   - Spacing scale
   - Border radius scale
   - Typography scale
   - Shadow presets

2. **Audit de hardcoded colors** — hacer un grep por `Color(0xFF` en toda la codebase y reemplazar con constantes del theme.

3. **Crear widget base** para screens con estructura común:
   - `VertixScreen` que wrappea `Scaffold` con AppBar estilizado
   - `VertixCard` con shadow y border radius predefinidos

4. **Unificar AppBar pattern** — todas las screens deben usar la misma estructura de AppBar.

---

*Documento preparado para iteración 3 de desarrollo.*