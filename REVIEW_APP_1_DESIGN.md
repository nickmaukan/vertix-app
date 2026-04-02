# VERTIX App — Design Review (Iteration 4)

**Reviewer:** UX/UI Senior Designer  
**Fecha:** 2026-03-30  
**Alcance:** 5 tabs (Inicio, Simulador, Portfolio, Academia, Contacto) — Theme navy/dorado  
**Archivos analizados:** 25+ archivos Dart (screens, widgets, themes, models, providers)

---

## Resumen Ejecutivo

La app tiene una base sólida: tokens de diseño definidos, tema centralizado, sistema de estados para dashboard, y una Academia bien estructurada con gamificación. Sin embargo, hay **5 issues críticos** que afectan consistencia de marca, accesibilidad táctil y coherencia visual. El issue #1 (dos sistemas de tema) es el más urgente porque genera deuda técnica y visual significativa.

---

## TOP 5 ISSUES DE DISEÑO

---

### ISSUE #1 — DOS SISTEMAS DE TEMA COMPLETAMENTE INCOMPATIBLES

**Gravedad:** 🔴 CRÍTICO  
**Archivos:** `lib/theme/app_theme.dart`, `lib/theme/academia_theme.dart`, `lib/screens/academia/academia_screen.dart`

**Descripción:**

Academia usa `AcademiaTheme` con valores hardcodeados que no tienen relación con `AppTheme`:

|属性|AppTheme (main)|AcademiaTheme (hardcoded)|
|---|---|---|
|Navy primary|`#0F2A4A`|#`0A1628`|
|Gold|`#D4AF37`|#`D4A84B`|
|Surface|`#F8FAFC`|#`152238`|
|Text secondary|`#64748B`|#`B4BCC8`|

Academia también hardcodea colores directamente:
```dart
// academia_screen.dart
Text('👋 ¡Hola!', style: TextStyle(fontSize: 24, color: Colors.white.withOpacity(0.9)))
```

**Impacto:**
- No hay forma de cambiar el brand y que se refleje en toda la app
- El bottom nav sigue usando AppTheme mientras Academia usa su propia paleta
- Inconsistencia cuando el usuario transiciona de Academia → otra tab
- Textos como "CONTINUAR", "CURSOS" hardcodeados en español sin soporte i18n

**Fix específico:**

1. Eliminar `AcademiaTheme` y crear variables en `AppTheme` para el tema oscuro de Academia:
```dart
// En app_theme.dart, agregar:
static const Color darkBackground = Color(0xFF0A1628);
static const Color darkSurface = Color(0xFF152238);
static const Color darkNavy700 = Color(0xFF1E3A5F);
static const Color darkGold = Color(0xFFD4A84B);
static const Color darkGoldLight = Color(0xFFE5C06E);
static const Color darkTextPrimary = Color(0xFFFFFFFF);
static const Color darkTextSecondary = Color(0xFFB4BCC8);
static const Color darkTextTertiary = Color(0xFF6B7280);
```

2. Crear `AppTheme.darkTheme` basado en `ThemeData.dark()`:
```dart
static ThemeData get darkTheme {
  return ThemeData.dark().copyWith(
    scaffoldBackgroundColor: darkBackground,
    primaryColor: primary, // navy
    colorScheme: ColorScheme.dark(
      primary: primary,
      secondary: darkGold,
      surface: darkSurface,
    ),
    // ... unificar con Inter font, spacing tokens, etc.
  );
}
```

3. En `AcademiaScreen`, `AcademiaScreen`, `LeccionScreen`, `CursoDetailScreen` — reemplazar todos los `withOpacity` hardcodeados por variables del tema.

4. En `VertixApp`, pasar el tema oscuro a AcademiaScreen via `Theme.of(context)`:
```dart
// En main.dart, AcademiaScreen recibe ThemeData oscuro
// y usa Theme.of(context).colorScheme.secondary para el gold
```

---

### ISSUE #2 — TOUCH TARGETS DEL BOTTOM NAVIGATION (36px vs 44px mínimo)

**Gravedad:** 🟠 ALTO  
**Archivo:** `lib/main.dart` → `_NavItem` widget (línea ~220)

**Descripción:**

Los items del bottom navigation tienen padding vertical de solo 8px sobre un Container de contenido 36px total:

```dart
// main.dart _NavItem
Container(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), // 8+8=16px padding
  // El icono es 24px + texto ~12px + padding = ~36px total
)
```

Apple HIG y Material Design Guidelines requieren **mínimo 44x44px** para touch targets. Un usuario con dedos promedio (>10mm) puede tocar accidentalmente el item vecino.

**Fix específico:**

```dart
// En _NavItem, cambiar:
child: Container(
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), // 12+12=24px padding
  decoration: BoxDecoration(
    color: isActive ? AppTheme.primary.withOpacity(0.1) : Colors.transparent,
    borderRadius: BorderRadius.circular(16), // más redondeado para feedback visual
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min, // ya está, mantener
    children: [
      Icon(isActive ? activeIcon : icon, size: 26), // icono ligeramente más grande
      const SizedBox(height: 4),
      Text(label, ...)
    ],
  ),
)

// Esto da ~44-48px de altura total por item
```

**Adicional:** Agregar `splashColor: AppTheme.secondary.withOpacity(0.1)` al InkWell para feedback táctil visible en gold.

---

### ISSUE #3 — HOME SCREEN: TYPO EN HERO Y CTA INCONSISTENTE CON COPY

**Gravedad:** 🟡 MEDIO  
**Archivo:** `lib/widgets/hero_section.dart` (línea ~38)

**Descripción:**

```dart
// HERO SECTION (widget separado)
'Tu portafolio,\.hecho por expertos.'  // ← typo: backslash antes del punto
```

vs en `home_screen.dart` (screen inline):

```dart
'Tu portafolio, hecho por expertos.'  // ← correcto
```

El widget `HeroSection` tiene un typo con `\.` que renderiza incorrectamente.

Además, el CTA del HeroSection dice "Sin mínimo · Sin compromiso" pero la pantalla de Contacto dice "Escríbeme por Telegram y agendamos una llamada sin compromiso" — el mensaje de "sin mínimo" no está validado en ningún lugar del flujo.

**Fix específico:**

1. Corregir el typo en `hero_section.dart`:
```dart
// Línea 38, cambiar:
'Tu portafolio,\.hecho por expertos.'
// por:
'Tu portafolio, hecho por expertos.'
```

2. Si "Sin mínimo" es una promesa de brand, documentarla y consistency check en:
   - HeroSection CTA
   - HomeScreen trust bar
   - Contacto screen
   - Simulador screen (tercero más reacio a invertir)

---

### ISSUE #4 — DASHBOARD: CARDS USAN COLORES GENÉRICOS EN LUGAR DE TOKENS DE DISEÑO

**Gravedad:** 🟡 MEDIO  
**Archivos:** `lib/widgets/position_tile.dart`, `lib/widgets/recommendation_card.dart`, `lib/screens/dashboard_screen.dart`

**Descripción:**

Los widgets de dashboard usan `grey.shade200`, `grey.shade300` de Material en lugar de los tokens de diseño definidos:

```dart
// position_tile.dart
borderRadius: BorderRadius.circular(16),
border: Border.all(color: Colors.grey.shade200),  // ← no es un token
boxShadow: [
  BoxShadow(color: Colors.black.withOpacity(0.03), ...)  // ← magic number
]

// dashboard_screen.dart
Container(height: 14, width: 80, color: Colors.grey.shade300)  // skeleton
Container(height: 24, width: 120, color: Colors.grey.shade300)  // skeleton
```

Esto causa:
- Inconsistencia visual cuando se cambia el tema
- No hay soporte para dark mode
- Los skeletons usan `grey.shade300` que puede no combinar con `AppTheme.surface`

**Fix específico:**

1. En `app_theme.dart`, definir:
```dart
static const Color cardBorder = Color(0xFFE8ECF0);  // para cards en light mode
static const Color skeletonBase = Color(0xFFEEF0F2);
static const Color skeletonHighlight = Color(0xFFF8F9FB);
```

2. Reemplazar en `position_tile.dart`:
```dart
// Antes:
border: Border.all(color: Colors.grey.shade200)
// Después:
border: Border.all(color: AppTheme.cardBorder)

// Skeleton en dashboard_screen.dart skeleton widgets:
Container(height: 14, width: 80, decoration: BoxDecoration(
  color: AppTheme.skeletonBase,
  borderRadius: BorderRadius.circular(4),
))
```

3. Para `BoxShadow`, crear un token:
```dart
static BoxShadow get cardShadow => BoxShadow(
  color: Colors.black.withOpacity(0.04),
  blurRadius: 8,
  offset: const Offset(0, 2),
);
```

---

### ISSUE #5 — ACADEMIA: "CONTINUAR" CARD TIENE LÓGICA CONFUSA Y FALTA ESTADO DE ERROR

**Gravedad:** 🟡 MEDIO  
**Archivos:** `lib/screens/academia/academia_screen.dart` → `_getLeccionEnProgreso()`, `lib/providers/academia/academia_provider.dart`

**Descripción:**

La lógica de `_getLeccionEnProgreso` es difícil de seguir y tiene un bug potencial:

```dart
// academia_screen.dart
MapEntry<Curso, Leccion>? _getLeccionEnProgreso(AcademiaProvider provider) {
  for (final curso in provider.cursos) {
    for (final leccion in curso.lecciones) {
      final progress = provider.getLessonProgress(leccion.id);
      if (progress.status == LessonStatus.inProgress ||
          (progress.status == LessonStatus.notStarted &&
              provider.getCourseProgress(curso.id).leccionesCompletadas > 0)) {
        // Find first incomplete lesson
        for (final l in curso.lecciones) {  // ← re-iteración innecesaria
          final p = provider.getLessonProgress(l.id);
          if (p.status != LessonStatus.completed) {
            return MapEntry(curso, l);  // ← retorna el primer incompleto
          }
        }
      }
    }
  }
  return null;
}
```

**Problemas:**
1. La condición `inProgress || (notStarted && curso tiene progreso)` puede mostrar una lección no-start que NO es la siguiente lógica
2. El inner loop sobrescribe `l` y retorna el primer no-completado de cualquier curso, no necesariamente del mismo `curso` del outer loop donde se encontró el match
3. No hay estado de error si `provider.cursos` está vacío
4. Consumer en AcademiaScreen no tiene manejo de `provider.hasError`

**Fix específico:**

1. Simplificar la lógica en un método del provider:
```dart
// En academia_provider.dart
MapEntry<Curso, Leccion>? getLeccionEnProgreso() {
  for (final curso in cursos) {
    final courseProgress = getCourseProgress(curso.id);
    if (courseProgress.leccionesCompletadas == 0) continue; // skip cursos sin progreso
    
    for (final leccion in curso.lecciones) {
      final lessonProgress = getLessonProgress(leccion.id);
      if (lessonProgress.status != LessonStatus.completed) {
        return MapEntry(curso, leccion); // retorna la primera incompleta del primer curso con progreso
      }
    }
  }
  return null;
}
```

2. En AcademiaScreen, agregar manejo de error:
```dart
Consumer<AcademiaProvider>(
  builder: (context, provider, _) {
    if (provider.hasError) {
      return _buildErrorState(provider); // estado faltante
    }
    // ... resto del código
  }
)
```

3. Definir `_buildErrorState` similar a DashboardScreen.

---

## ANÁLISIS DETALLADO POR DIMENSIÓN

### 1. Consistencia Visual con el Brand (Navy/Dorado)

**Lo que funciona ✅:**
- `AppTheme` centraliza los colores primarios: `primary = #0F2A4A`, `secondary = #D4AF37`
- Simulador usa consistentemente `AppTheme.secondary` para acentos gold
- PortfolioValueCard tiene gradient navy apropiado
- Bottom nav activo usa `AppTheme.primary.withOpacity(0.1)` como background

**Problemas ❌:**
- Academia tiene su propio `AcademiaTheme` incompatible (ver Issue #1)
- Dashboard cards usan `grey.shade200/300` en lugar de tokens (ver Issue #4)
- Skeleton loading de Dashboard usa `grey.shade300` hardcodeado
- Academia usa `Colors.white.withOpacity(...)` en lugar de `darkTextPrimary`

**Brand Tokens inconsistentes encontrados:**
- `#0F2A4A` (AppTheme.primary) vs `#0A1628` (AcademiaTheme.darkBackground)
- `#D4AF37` (AppTheme.secondary) vs `#D4A84B` (AcademiaTheme.darkGold)
- Superposición de opacity: algunos usan `withOpacity(0.5)`, otros `withOpacity(0.7)`, sin sistema

---

### 2. Jerarquía de Información

**Lo que funciona ✅:**
- Dashboard: Header con greeting → PortfolioValueCard → Allocation → Positions → Recommendations → Next revision (flujo lógico)
- Simulador: Header → Perfil → Monto → Período → Preview → CTA (flujo de formulario correcto)
- Academia: Hero banner → Progreso → Continuar card → Cursos (priorización correcta)
- SimuladorResultScreen: Hero con retorno grande → Breakdown → Gráfico → Disclaimer → CTAs (jerarquía de resultados correcta)

**Problemas ❌:**

1. **HomeScreen:** La Trust Bar (stats) está entre el Hero y Features — interrumpe el flujo de conversión. Los stats deberían estar más abajo o integrados en el Hero.

2. **ContactScreen:** Usa `ListView` con padding 20px pero los elementos tienen sus propios padding — genera doble espaciado inconsistente.

3. **SimuladorScreen:** El preview card aparece solo cuando `monto >= 500` pero no hay mensaje de "mínimo $500" visible hasta que el usuario intenta. El `_PreviewCard` muestra "Ganancia estimada" pero usa el rendimiento medio sin mostrar el rango (best/worst case).

4. **AcademiaScreen:** El banner de stats ("📚 X Lecciones", "🎓 Y Cursos", "⏱ 3h") muestra "3h" hardcodeado que debería venir del provider.

5. **Dashboard → Recommendations:** El badge de contador (`${provider.pendingRecommendationsCount}`) está dentro del título en vez de un chip separado. Ocupa espacio de lectura.

---

### 3. Usabilidad Mobile

**Lo que funciona ✅:**
- Pull-to-refresh en Dashboard (`RefreshIndicator`)
- SliverAppBar con `floating: true` en HomeScreen
- Form validation inline con errores bajo el input (MontoInput)
- Back navigation funcional en todas las pantallas detalle
- Uso de `SafeArea` en todas las pantallas

**Problemas ❌:**

1. **No hay haptic feedback** en ninguna interacción de selección:
   - PerfilSelector: cuando el usuario selecciona un perfil, no hay feedback táctil
   - PeriodoSelector: misma situación
   - Quick amounts en MontoInput: ningún feedback al tap

2. **El período selector usa `Wrap` con `spacing: 8`** — en pantallas muy pequeñas (iPhone SE 1st gen, 320pt width), los períodos de "1 año" y "2 años" podrían requerir 2 líneas, desplazando el layout. Necesita breakpoint para ≤360pt width.

3. **SimuladorResultScreen usa `SingleTickerProviderStateMixin` para animación de entrada** — pero la animación no es interrupible. Si el usuario hace back rápido, hay un frame de flash. Usar `addPostFrameCallback` para asegurar que la navegación está completa antes de animar.

4. **La Academy lesson navigation usa `Navigator.pushReplacement`** — esto destruye el historial de lecciones. Un usuario que navega Lección 1 → Lección 2 → Lección 3 no puede volver a Lección 1 con back. Usar un stack simple o mantener las pantallas en el mismo `PageController`.

5. **ContactScreen no tiene deep linking** — el botón de Telegram está en 3 lugares (HomeScreen CTA, TrustBar, ContactScreen). Pero ContactScreen tiene el username `@Maukanx` HARDCODED en 2 lugares diferentes (`home_screen.dart` y `contact_screen.dart`). Si cambia el username, hay que actualizar en 2 sitios.

---

### 4. Touch Targets (mínimo 44px)

| Elemento | Medida actual | Recomendado | Estado |
|---|---|---|---|
| Bottom Nav Items | ~36px altura | 44px | ❌ |
| Simulador Period buttons | 48px (12*2) | 44px min | ✅ |
| Quick Amount buttons | 44px exact | 44px min | ✅ |
| Perfil cards (Simulador) | ~40px | 44px min | ⚠️ borderline |
| Outlined buttons "Ya la hice" | ~42px vertical | 44px min | ⚠️ borderline |
| Hero CTA (HomeScreen) | ~52px | 44px min | ✅ |
| PlanCard feature items | ~36px row | 44px | ❌ |
| LeccionTile | ~38px | 44px | ❌ |

**Elementos que necesitan ajuste urgente:**

```dart
// main.dart _NavItem — AGREGAR 4px más de padding vertical
padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), // era 8

// plan_card.dart — las filas de features necesitan más altura
padding: const EdgeInsets.only(bottom: 12), // eran 8

// leccion_tile.dart — altura mínima del tile
padding: const EdgeInsets.all(16), // ya está en 16, el tile es ~90px así que OK
// PERO: el número contenedor es 32x32px — demasiado pequeño para 44x44
width: 32, height: 32, // debería ser 40x40 para match con el contenedor del position_tile
```

---

### 5. Estados (loading, error, empty)

**Lo que funciona ✅:**
- **Dashboard:** Skeleton loading states → Error state con retry → Empty state con CTA
- **Simulador:** Loading state en botón (CircularProgressIndicator) con disabled state
- **Academia:** Spinner mientras carga (`CircularProgressIndicator(color: Color(0xFFD4A84B))`)
- **MontoInput:** Error state inline con icono y mensaje

**Estados FALTANTES ❌:**

| Pantalla | Loading | Error | Empty |
|---|---|---|---|
| HomeScreen | ❌ | ❌ | ❌ |
| SimuladorScreen | ⚠️ solo botón | ⚠️ inline solo monto | ⚠️ preview no existe |
| ContactScreen | ❌ | ❌ | ⚠️ siempre lleno |
| AcademiaScreen | ✅ | ❌ | ⚠️ depende de provider |
| LeccionScreen | ❌ | ❌ | ⚠️ siempre lleno |

**Detalles:**

1. **HomeScreen:** Si la Trust Bar o Features fallan en cargar (caso improbable ya que son estáticos), no hay feedback. Para contenido estático esto es aceptable, pero debería tener `FutureBuilder` envolviendo cada sección si alguna data viene de API.

2. **AcademiaScreen:** El `Consumer<AcademiaProvider>` maneja `isLoading` pero NO `hasError`. Si el provider tiene un error, se muestra la pantalla vacía sin mensaje.

3. **SimuladorResultScreen:** La animación de números (`TweenAnimationBuilder<double>`) no tiene callback de completitud. No hay forma de saber cuándo termina la animación para, por ejemplo, hacer vibrate o mostrar un snackbar.

4. **Empty states inconsistentes:**
   - Dashboard empty state: Icon + Título + Descripción + CTA button ✅
   - Academia empty state: NO EXISTE (si `cursos` está vacío, no hay fallback)
   - PositionTile: No hay estado vacío individual (pero es un tile, no una pantalla)

---

### 6. Espaciado y Padding

**Tokens definidos en AppTheme ✅:**
```dart
spacingXs: 4, spacingSm: 8, spacingMd: 16, spacingLg: 24, spacingXl: 32
radiusSm: 8, radiusMd: 12, radiusLg: 16, radiusXl: 20
```

**Problemas de uso inconsistente ❌:**

1. **HomeScreen feature cards:** usan `padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6)` pero la primera card no tiene margin-top — queda pegada al título. Debería ser `padding: const EdgeInsets.fromLTRB(20, 8, 20, 6)`.

2. **AllocationBar (dashboard):** Calcula width de barras con `(entry.value / 100) * MediaQuery.of(context).size.width * 0.8` — esto asume que el Container padre tiene 80% del screen width, pero no hay garantía. Si el card tiene padding diferente, las barras no suman 100%. Debería usar el width real del container con `LayoutBuilder`.

3. **FAQ items en HomeScreen:** `padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4)` — el gap vertical de 4px entre items es correcto para collapse/expand, pero el padding horizontal de 20px no matchea con el padding del `_FeatureCard` (que también usa 20px). Está bien, pero no usa los tokens de AppTheme.

4. **Padding de cards no unificado:**
   - `_FeatureCard`: 16px padding interno
   - `_PlanPreviewCard`: 16px padding interno
   - `PositionTile`: 16px padding interno
   - `RecommendationCard`: 16px padding interno
   - ✅ Bien: 16px es el valor correcto para `spacingMd`

5. **Card border radius inconsistente:**
   - Feature cards: `BorderRadius.circular(16)` ✅
   - PlanPreviewCard: `BorderRadius.circular(16)` ✅
   - PositionTile: `BorderRadius.circular(16)` ✅
   - Simulador hero: `BorderRadius.circular(20)` — ligeramente diferente
   - Perfil cards: `BorderRadius.circular(12)` — más pequeño

6. **Academia card radius no usa tokens:** `BorderRadius.circular(16)` hardcodeado en `CursoCard`, `LeccionTile` en lugar de `AcademiaTheme.radiusLg`.

---

### 7. Tipografía

**Lo que funciona ✅:**
- Google Fonts Inter usado consistentemente en `AppTheme.lightTheme.textTheme`
- Jerarquía clara: `displayLarge(32)` → `headlineLarge(24)` → `titleLarge(18)` → `bodyLarge(16)` → `bodyMedium(14)` → `labelLarge(14)`
- Line heights adecuados: 1.2 para títulos, 1.5-1.7 para body text
- Bold weights para énfasis correcto

**Problemas ❌:**

1. **Academia NO USA `GoogleFonts.inter`** — en toda la sección Academia se usan `TextStyle(fontSize: X, color: ...)` sin Google Fonts. Esto es especialmente notorio porque Academia usa un tema oscuro donde la tipografía tiene que контрастировать con el fondo.

2. **Tamaños inconsistentes de labels de sección:**
   - HomeScreen: "PLanes" usa `fontSize: 22, fontWeight.bold` — no usa textTheme
   - Dashboard: "Mi Portafolio" usa `fontSize: 18, fontWeight.bold` — 4px de diferencia
   - Academia: "CONTINUAR" usa `fontSize: 13, fontWeight.w600, letterSpacing: 1.2` — sí usa uppercase con letter-spacing que es correcto para labels

3. **El emoji como icono textual** ("📊", "👋", "📚") en Academia tiene tamaños inconsistentes:
   - Banner stats: emoji 20px
   - LeccionTile: emoji 11px (inline con texto)
   - Meta chips: emoji 12px
   - Esto no es un problema per se, pero rompe la consistencia visual

4. **MontoInput input usa `fontSize: 20`** — pero `AppTheme` no tiene un text style de 20px para input (solo display que es 32, y body que es 16). Debería definirse como `titleLarge` (18px) o crear un estilo específico `inputLarge`.

5. **Tipografía de error:** Los mensajes de error usan `fontSize: 12` hardcodeado. No hay `TextStyle` definido en AppTheme para errores.

---

## SUGERENCIAS DE NUEVAS FUNCIONALIDADES UI/UX

### 1. Sistema de Notificaciones In-App (Prioridad ALTA)
**Por qué:** La app promete "Seguimiento continuo" pero no hay canal de notificaciones. Un usuario debería poder recibir alerts cuando:
- Su portafolio cae/sube X%
- Hay una nueva recomendación del coach
- Una lección de Academia está desbloqueada

**Implementación sugerida:** Badge en el bottom nav (ya existe en Portfolio tab con el badge de pending recommendations) — pero faltaría:
- Notificaciones push (Firebase Cloud Messaging o OneSignal)
- Centro de notificaciones accesible desde el AppBar

### 2. Onboarding de 3 slides para nuevos usuarios (Prioridad ALTA)
**Por qué:** La HomeScreen funciona como landing page para usuarios que llegan de un link/Telegram. Un onboarding de 3 slides ( "¿Qué es VERTIX?" → "¿Cómo funciona?" → "Empezar") reduciría la curva de aprendizaje.

**Elementos:** PageView con indicadores, skip button, CTAs hacia Simulador y Contacto.

### 3. Dark Mode (Prioridad MEDIA)
**Por qué:** La Academia ya tiene tema oscuro hardcodeado. Pero el resto de la app no tiene modo oscuro. Un toggle en settings (o detection automática) mejoraría la UX significativamente, especialmente para usuarios que usan la app de noche.

**Nota:** El Issue #1 (temas incompatibles) es prerrequisito para implementar dark mode correctamente.

### 4. Biometric Authentication (Prioridad BAJA)
**Por qué:** La app muestra información financiera sensible (portafolio personal). Face ID / Touch ID agregarían una capa de seguridad. Aunque no es crítico para un MVP, es una expectativa creciente en apps fintech.

### 5. Gráfico interactivo en Portfolio Dashboard (Prioridad MEDIA)
**Por qué:** El `AllocationBar` actual es estático. Un mini chart (sparkline de 7 días) en el `PortfolioValueCard` mostraría la tendencia reciente de forma más intuitiva.

### 6. Pull-to-refresh en Academia (Prioridad MEDIA)
**Por qué:** Currently Dashboard has pull-to-refresh but Academia doesn't. Since Academia content could be updated (new lessons, course unlocks), adding `RefreshIndicator` would be consistent.

### 7. Test de perfil de riesgo in-app (Prioridad ALTA)
**Por qué:** El Simulador pide al usuario seleccionar un perfil, pero no hay un test para determinar cuál es su perfil real. Un cuestionario de 5-7 preguntas (tolerancia al riesgo, horizonte temporal, experiencia) antes del simulador haría la experiencia más personalizada y educativa.

---

## CHECKLIST DE IMPLEMENTACIÓN PRIORIZADA

| Prioridad | Issue | Tiempo estimado |
|---|---|---|
| 🔴 P1 | Issue #1: Unificar temas (AppTheme + darkTheme) | 4-6h |
| 🔴 P1 | Issue #2: Fix bottom nav touch targets | 30min |
| 🟠 P2 | Issue #4: Reemplazar grey.shade por tokens | 1h |
| 🟠 P2 | Issue #5: Academia error states + lógica continuar | 1.5h |
| 🟡 P3 | Issue #3: Typo hero + copy consistency | 30min |
| 🟡 P3 | Feature: Onboarding de 3 slides | 3h |
| 🟡 P3 | Feature: Pull-to-refresh en Academia | 30min |
| 🟢 P4 | Feature: Dark mode | Depende de P1 |
| 🟢 P4 | Feature: Gráfico sparkline portfolio | 2h |

---

*Review completado. Archivos generados: REVIEW_APP_1_DESIGN.md*
