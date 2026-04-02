# REVIEW ITERACIÓN 3 — DISEÑO VERTIX APP

**Fecha:** 2026-03-30
**Rol:** Product Designer Senior | +12 años fintech
**Revisión:** Estado del diseño post-iteración 2 (Design tokens + Academia theme unificada)

---

## RESUMEN EJECUTIVO

Iteración 2 implementó correctamente:
- ✅ Design tokens en `AppTheme` (colors, spacing, radius, shadows)
- ✅ `AcademiaTheme` con paleta dark unificada (navy + gold)
- ✅ Consistencia en widgets de academia (CursoCard, LeccionTile)

**Sin embargo, persisten 8 issues de diseño que deben resolverse en iteración 3** para alcanzar coherencia sistémica en toda la app.

---

## ISSUE 1: GRADIENTE HOME SCREEN CON COLOR HARDCODED [CRÍTICO → PERSISTE]

**Ubicación:** `home_screen.dart` línea 35
```dart
gradient: LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [AppTheme.primary, Color(0xFF0D3A5F)],  // ← HARDCODED
),
```

`Color(0xFF0D3A5F)` no existe como token en `AppTheme`. Fue identificado en iteración 2 y **no fue corregido**.

**Impacto:** Rompe la consistencia del sistema de color. Si `AppTheme.primary` cambia, el gradiente queda asimétrico.

**Recomendación:**
- Crear `AppTheme.primaryDark = Color(0xFF0D3A5F)` y referenciarlo
- O mejor: usar `AppTheme.primary.withOpacity(0.85)` como segunda opción del gradiente

---

## ISSUE 2: SKELETON LOADING — COLORS DEL SISTEMA EN LUGAR DEL THEME [ALTO → PERSISTE]

**Ubicación:** `dashboard_screen.dart` líneas 53-80
```dart
Container(height: 14, width: 80, color: Colors.grey.shade300),
// y
Container(height: height, decoration: BoxDecoration(
  color: Colors.grey.shade200,  // ← Sistema, no theme
  borderRadius: BorderRadius.circular(20),
)),
```

`Colors.grey.shade300` y `Colors.grey.shade200` son colores del sistema Flutter, no tokens de diseño. Esto significa que:
- En modo claro se ven bien
- En modo oscuro (si se implementa) se rompen
- No hay control sobre el color exacto

**Recomendación:**
```dart
// En AppTheme, agregar:
static const Color skeletonBase = Color(0xFFE2E8F0);
static const Color skeletonHighlight = Color(0xFFF1F5F9);

// En dashboard_screen.dart skeleton:
color: AppTheme.skeletonBase,
```

---

## ISSUE 3: APPBAR PATTERNS — 4 PATRONES DIFERENTES [ALTO → PERSISTE]

| Screen | Background | Foreground | Pattern |
|--------|-----------|------------|---------|
| Dashboard | `Colors.white` | `AppTheme.textPrimary` | Standard |
| Simulador | `AppTheme.primary` | `Colors.white` | Standard |
| Academia | `Color(0xFF0A1628)` (hardcoded) | `Colors.white` | Standard |
| Plans | `AppBar()` default | default | Standard |
| Profiles | `AppBar()` default | default | Standard |
| Home | `SliverAppBar` + custom gradient | white | Sliver |

No hay unify. Academia especialmente debería usar `AcademiaTheme.backgroundDark` en lugar del hardcode.

**Recomendación:**
- Academia: `backgroundColor: AcademiaTheme.backgroundDark` (ya existe como token)
- Home: Unificar AppBar con `AppTheme.primary` background + `Colors.white` foreground (mismo patrón que Simulador)
- Plans/Profiles: Definir explícitamente `AppBarTheme` en cada screen para claridad

---

## ISSUE 4: ACADEMIA WIDGETS — COLORES HARDCODED EN LUGAR DE TOKENS [ALTO → PERSISTE PARCIALMENTE]

AcademiaTheme fue creado, pero **no se usa consistentemente** en los widgets. Ejemplos:

**`curso_card.dart`:**
```dart
color: const Color(0xFF152238),  // Debería ser AcademiaTheme.backgroundCard
color: const Color(0xFF1E3A5F),  // Debería ser AcademiaTheme.backgroundElevated
color: const Color(0xFFB4BCC8),   // Debería ser AcademiaTheme.textSecondary
color: const Color(0xFF6B7280),  // Debería ser AcademiaTheme.textTertiary
```

**`leccion_tile.dart`:**
```dart
color: isCurrent ? const Color(0xFF1E3A5F) : const Color(0xFF152238),
// Mismo problema — deberían referenciar AcademiaTheme
```

**`academia_screen.dart`:**
```dart
backgroundColor: const Color(0xFF0A1628),  // AcademiaTheme.backgroundDark ✓ (ok)
```

Solo `academia_screen.dart` usa parcialmente el theme. Los widgets internos no.

**Recomendación:**
- Reemplazar todos los `Color(0xFF...)` en `CursoCard` y `LeccionTile` con constantes de `AcademiaTheme`
- `AcademiaTheme` ya tiene todos los colores necesarios — solo falta usarlos

---

## ISSUE 5: HOME NAVIGATION — SIVERAPPBAR vs SCAFFOLD [MEDIO → PERSISTE]

Home screen usa `CustomScrollView + SliverAppBar` mientras todas las demás screens usan `Scaffold + AppBar`. Esto:
- Añade complejidad innecesaria
- Crea inconsistencia en el comportamiento de scroll
- Hace más difícil mantener un patrón de navegación estándar

**Recomendación:**
- Convertir Home a `Scaffold(appBar: AppBar(...))` con `body: SingleChildScrollView`
- Slivers son para scroll effects avanzados (sticky headers, parallax); Home no los necesita

---

## ISSUE 6: VOSEO EN PROFILES SCREEN [MEDIO]

**Ubicación:** `profiles_screen.dart` línea 16
```dart
'Encontrá el perfil que va con vos'  // ← "Encontrá" es voseo
```

Pero en otras screens se usa español neutro:
- `simulador_screen.dart`: "tu dinero" ✓
- `plans_screen.dart`: "tu plan" ✓
- `dashboard_screen.dart`: "tu portafolio" ✓

**Recomendación:**
```dart
'Encontrá el perfil ideal para ti'
// O
'Encuentra el perfil que se adapta a ti'
```

---

## ISSUE 7: BORDER RADIUS — DOS ESTÁNDARES [MEDIO → PERSISTE]

| Contexto | Border Radius | Ubicación |
|----------|--------------|-----------|
| Cards de Home/Feature | 16px | `home_screen.dart` |
| Cards de Dashboard | 20px | `dashboard_screen.dart` |
| Cards de Plans/Profiles | 16px | `plan_card.dart`, `profile_card.dart` |
| Cards de Academia | 16px | `academia_screen.dart` |
| Chips de Academia | 8px | varies |
| Meta chips de Academia | 8px | varies |

`AppTheme.radiusLg = 16` y `AppTheme.radiusXl = 20` coexisten sin criterio claro de cuándo usar cada uno.

**Recomendación:** Documentar decisión:
- `radiusLg (16px)` → Cards, containers principales
- `radiusXl (20px)` → Cards con énfasis/mayor jerarquía (portfolio value, featured)
- `radiusSm (8px)` → Chips, tags, elementos pequeños
- `radiusMd (12px)` → Buttons, inputs

---

## ISSUE 8: SHADOW OPACITY — VALORES ARBITRARIOS [MEDIO → PERSISTE]

| Widget | Opacity |
|--------|---------|
| `DashboardScreen` card shadow | `0.03` |
| `HomeScreen` card shadow | `0.04` |
| `PlanCard` | `0.05` |
| `ProfileCard` | `0.03` |
| `AcademiaTheme.shadowSm` | `0.1` |
| `AcademiaTheme.shadowMd` | `0.15` |

No hay consistencia. Los valores de Dashboard/Home/Plans (0.03-0.05) son mucho más bajos que AcademiaTheme (0.1-0.15).

**Recomendación:**
- Definir en `AppTheme`:
```dart
static const double shadowOpacitySm = 0.04;
static const double shadowOpacityMd = 0.08;
```
- Usar `AppTheme.shadowOpacitySm` en lugar de valores hardcodeados

---

## ISSUE 9: FAQ EN HOME — BORDER COLOR HARDCODED [MEDIO]

**Ubicación:** `home_screen.dart`
```dart
border: Border.all(color: Colors.grey.shade200),
```

`Colors.grey.shade200` es hardcodeado del sistema. Debería ser `AppTheme.surface` (que es `#F8FAFC`, equivalente a `grey.shade100`) o definir un token específico.

**Recomendación:**
```dart
border: Border.all(color: AppTheme.surface)  // o
border: Border.all(color: AppTheme.textSecondary.withOpacity(0.1))
```

---

## ISSUE 10: ACADEMIA SECTION TITLES — LETTER SPACING INCONSISTENTE [BAJO]

En `academia_screen.dart`:
```dart
style: TextStyle(
  fontSize: 13,
  fontWeight: FontWeight.w600,
  color: Colors.white.withOpacity(0.5),
  letterSpacing: 1.2,
),
```

Letter spacing de 1.2 está bien, pero no está definido como token. Si cambia el style guide, hay que reemplazarlo en 4+ lugares.

**Recomendación:** Agregar a `AcademiaTheme`:
```dart
static const TextStyle sectionTitle = TextStyle(
  fontSize: 13,
  fontWeight: FontWeight.w600,
  color: textSecondary,  // o un color específico
  letterSpacing: 1.2,
);
```

---

## PRIORIZACIÓN ITERACIÓN 3

| Prioridad | Issue | Esfuerzo | Impacto |
|-----------|-------|----------|---------|
| **CRÍTICO** | #1 (Home gradient hardcodeado) | Bajo | Rompe sistema de color |
| **ALTO** | #2 (Skeleton colors) | Bajo | Consistencia, modo oscuro futuro |
| **ALTO** | #3 (AppBar inconsistency) | Medio | Navegación coherente |
| **ALTO** | #4 (Academia widgets no usan AcademiaTheme) | Medio | Mantenibilidad dark theme |
| **MEDIO** | #5 (SliverAppBar en Home) | Medio | Consistencia navegación |
| **MEDIO** | #6 (Voseo profiles) | Bajo | Registro dialectal consistente |
| **MEDIO** | #7 (Border radius 16 vs 20) | Bajo | Claridad del sistema |
| **MEDIO** | #8 (Shadow opacity arbitrarios) | Bajo | Consistencia visual |
| **MEDIO** | #9 (FAQ border hardcodeado) | Muy bajo | Coherencia colores |
| **BAJO** | #10 (Section title letter spacing) | Muy bajo | Mantenibilidad |

---

## ROADMAP SUGERIDO

### Fase 1: Quick wins (bajo esfuerzo, alto impacto)
- Fix Issue #1: Agregar `AppTheme.primaryDark` y corregir gradient
- Fix Issue #2: Definir skeleton colors en `AppTheme`
- Fix Issue #6: Corregir voseo en profiles
- Fix Issue #9: Reemplazar `Colors.grey.shade200` con token

### Fase 2: Consistencia sistémica
- Fix Issue #4: Reemplazar colores hardcodeados en `CursoCard` y `LeccionTile` con `AcademiaTheme`
- Fix Issue #7: Documentar y unificar uso de `radiusLg` vs `radiusXl`
- Fix Issue #8: Definir constantes de shadow opacity en `AppTheme`
- Fix Issue #10: Extraer `sectionTitle` a `AcademiaTheme`

### Fase 3: Arquitectura de navegación
- Fix Issue #3: Unificar AppBar pattern en todas las screens
- Fix Issue #5: Convertir Home de SliverAppBar a Scaffold estándar

---

## NOTAS ADICIONALES

1. **Modo oscuro no está implementado** — El uso de `Colors.grey.shade300` y otros colores del sistema significa que cuando se implemente modo oscuro, estos widgets se romperán. Es importante resolver esto ahora.

2. **AcademiaTheme está bien diseñada** — La paleta de colores navy/gold está correctamente implementada en `AcademiaTheme`. El problema es que los widgets no la consumen.

3. **No hay widget base** — Sería valioso crear un `VertixScreen` o `VertixCard` base que encapsule padding, border radius y shadows estándar, reduciendo repeticiones.

---

*Documento preparado para iteración 3 de desarrollo.*
