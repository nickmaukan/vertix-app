# REVIEW ITERACIÓN 1 — VERTIX APP
## Diseño UI/UX | 12+ años fintech/mobile

**Fecha:** 2026-03-30
**Reviewer:** Senior Product Designer (subagent)
**Scope:** 5 tabs — Inicio, Simulador, Portfolio, Academia, Contacto

---

## RESUMEN EJECUTIVO

La app tiene buena base estructural pero suffers de **5 problemas sistémicos** y **10+ issues específicos** que degradan la experiencia. La главная amenaza es la **inconsistencia visual** entre tabs: Academia usa un dark theme hardcodeado mientras el resto de la app es light. Esto rompe el modelo mental de navegación y se siente como 2 apps distintas.

---

## 5 PROBLEMAS SISTÉMICOS (CRÍTICOS)

### PS-1: DOS IDENTIDADES VISUALES — LA APP SE SIENTE COMO 2 APPS DISTINTAS

**Gravedad:** 🔴 CRÍTICO

**Problema:** AcademiaScreen usa `Color(0xFF0A1628)` (navy900 dark) hardcodeado en el scaffold, mientras el resto de tabs usa `AppTheme.background = white` + `AppTheme.primary = navy`. Esto significa que cuando el usuario naviga de Portfolio (blanco) a Academia (negro), hay un cambio abrupto de tema que quebra el modelo mental de navegación tab-based.

**Evidencia:**
```dart
// AcademiaScreen - DARK
Scaffold(
  backgroundColor: const Color(0xFF0A1628), // hardcoded
  appBar: AppBar(
    backgroundColor: const Color(0xFF0A1628),
    ...
  ),
  body: ... // usa Color(0xFF152238), Color(0xFF1E3A5F) hardcoded
)

// Resto de tabs - LIGHT
Scaffold(
  backgroundColor: AppTheme.background, // = white
  body: ... // usa AppTheme.primary = navy
)
```

**Fix:** Unificar bajo un solo tema. Opciones:
1. **Opción A (recomendada):** Usar dark theme consistente para toda la app (más premium/fintech-feel). Definir en `AppTheme.lightTheme` como dark variant.
2. **Opción B:** Convertir Academia a light theme como el resto. Crear un `AcademiaThemeExtension` para detalles específicos.

**Impacto:** UX grave — mudança abrupta de tema rompe context switching. Un usuario en dark mode esperando Academy se desorienta.

---

### PS-2: COLORES DUPLICADOS EN ACADEMIA

**Gravedad:** 🟡 ALTO

**Problema:** Academia hardcodea colores que YA existen definidos en `AcademiaTheme` pero no los usa. Usa `Color(0xFFD4A84B)` en vez de `AcademiaTheme.gold500 = Color(0xFFD4A84B)`. Usa `Color(0xFF0A1628)` en vez de `AcademiaTheme.navy900`. Esto crea deuda técnica y riesgo de drift.

**Fix:** Reemplazar todos los colores hardcoded de Academia con referencias a `AcademiaTheme`:
```dart
// ANTES (hardcoded)
color: const Color(0xFF152238)

// DESPUÉS (tema)
color: AcademiaTheme.backgroundCard
```

**Archivos afectados:** `academia_screen.dart`, `curso_card.dart`, `progreso_curso.dart`, `leccion_tile.dart`

---

### PS-3: NAVEGACIÓN SIN CONTEXTO EN DASHBOARD

**Gravedad:** 🟡 ALTO

**Problema:** DashboardScreen no tiene AppBar, pero SÍ tiene un `DashboardHeader` dentro del contenido. El usuario no tiene forma de saber dónde está si accidentalmente hizo scroll arriba. Además, las otras pantallas SÍ tienen AppBar, creando inconsistência de layout.

**Fix:** Agregar AppBar con identidad visual consistente:
```dart
appBar: AppBar(
  backgroundColor: AppTheme.surface,
  title: const Text('Mi Portfolio'),
  elevation: 0,
  // O usar sliver app bar con header integrado
)
```

---

### PS-4: BOTTOM NAV — ICONOS NO CAMBIAN DE ESTADO EN SIMULADOR

**Gravedad:** 🟡 MEDIO

**Problema:** El item de "Simulador" en el BottomNav usa `activeIcon: Icons.show_chart_rounded` e `icon: Icons.show_chart_rounded` — son IGUALES. Los otros items sí usan par outline/filled (home/home_outlined, dashboard/dashboard_outlined, etc). Esto rompe el affordance de "selected state".

**Fix:**
```dart
// ANTES
activeIcon: Icons.show_chart_rounded,
icon: Icons.show_chart_rounded,

// DESPUÉS
activeIcon: Icons.show_chart_rounded,
icon: Icons.show_chart_outlined, // o similar outline variant
```

---

### PS-5: TOUCH TARGETS INSUFICIENTES EN MÚLTIPLES COMPONENTES

**Gravedad:** 🟡 ALTO

**Problema:** Multiple componentes tienen áreas táctiles por debajo de los 44x44px recomendados por Apple HIG y Material Guidelines.

| Componente | Altura actual | Recomendado |
|---|---|---|
| FAQ items | ~52px total (16+16 padding + 20 texto) | 44px mínimo |
| TrustItem en TrustBar | ~50px (columna con icono + texto) | 44px mínimo |
| _NavItem | ~44px padding (8+4+10) + icono 24 = ~36px visual | 44px mínimo |
| Meta chips en CursoCard | ~24px altura | 32px mínimo |
| PerfilSelector cards | ~80px altura | OK |

**Fix específico para FAQ:**
```dart
// En _FaqItem - aumentar padding del InkWell
child: Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16), // antes 16,16
  child: Row(...),
),
```

**Fix específico para _NavItem:**
```dart
// Aumentar padding vertical
padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10), // antes 10, 8
```

---

## 10 ISSUES ESPECÍFICOS

### IS-1: TYPO EN HERO SECTION — "Tu portafolio,\.hecho"

**Gravedad:** 🔴 CRÍTICO
**Archivo:** `home_screen.dart` (línea ~80)

**Problema:** El texto del Hero tiene un backslash antes del punto:
```dart
'Tu portafolio,\.hecho por expertos.'
// Renderiza como: Tu portafolio,\.hecho por expertos.
```

**Fix:**
```dart
// ANTES
'Tu portafolio,\.hecho por expertos.'

// DESPUÉS
'Tu portafolio, hecho por expertos.'
```

---

### IS-2: SPLIT HORIZONTAL EN HERO — PALABRA CORTADA EN LÍNEA

**Gravedad:** 🟡 MEDIO
**Archivo:** `home_screen.dart`

**Problema:** El tagline "hecho" queda solo en la segunda línea, separados del resto. El split es arbitrario y crea jerarquía incómoda.

**Fix:** Ajustar el string para que el wrap sea natural:
```dart
// DESPUÉS
'Tu portafolio, hecho por\nexpertos.'
// O usar maxLines=2 con textAlign.center
```

---

### IS-3: SHADOWS INCONSISTENTES EN CARDS

**Gravedad:** 🟢 MENOR
**Archivos:** Multiple (home_screen.dart, contact_screen.dart, dashboard_screen.dart)

**Problema:** Algunas cards usan `Colors.black.withOpacity(0.04)` otras `Colors.black.withOpacity(0.03)`, otras `Colors.black.withOpacity(0.1)`. No hay sistema unificado.

**Fix:** Definir en AppTheme:
```dart
static BoxShadow cardShadowLight = BoxShadow(
  color: Colors.black.withOpacity(0.04),
  blurRadius: 8,
  offset: const Offset(0, 2),
);

static BoxShadow cardShadowMedium = BoxShadow(
  color: Colors.black.withOpacity(0.08),
  blurRadius: 12,
  offset: const Offset(0, 4),
);
```

---

### IS-4: CONTACT SCREEN APPBAR NO MATCHEA EL RESTO

**Gravedad:** 🟡 MEDIO
**Archivo:** `contact_screen.dart`

**Problema:** ContactScreen usa AppBar por defecto (blanco con texto oscuro) mientras las otras pantallas de landing usan AppBar custom con `backgroundColor: AppTheme.primary`. El color del AppBar de Contact debería ser navy para consistencia.

**Fix:**
```dart
appBar: AppBar(
  backgroundColor: AppTheme.primary,
  foregroundColor: Colors.white,
  title: const Text('Contacto'),
  elevation: 0,
)
```

---

### IS-5: ELEVATED BUTTON EN HOME PERDE CONTRASTE EN DISABLED STATE

**Gravedad:** 🟡 MEDIO
**Archivo:** `simulador_screen.dart`

**Problema:** El botón "SIMULAR PORTAFOLIO" usa `disabledBackgroundColor: AppTheme.textSecondary.withOpacity(0.3)` y `disabledForegroundColor: Colors.white`. El texto blanco sobre fondo gris-30% tiene contraste insuficiente (~3:1, necesita 4.5:1 para AA).

**Fix:**
```dart
// Opción A: Desaturar el fondo
disabledBackgroundColor: AppTheme.textSecondary.withOpacity(0.5),

// Opción B: Texto gris oscuro
disabledForegroundColor: Colors.white54,

// Opción C (mejor): Mantener disabled state visualmente distinto
disabledBackgroundColor: Colors.grey.shade300,
disabledForegroundColor: Colors.grey.shade600,
```

---

### IS-6: SIN ESTADOS DE ERROR EN SIMULADOR SCREEN

**Gravedad:** 🟡 ALTO
**Archivo:** `simulador_screen.dart`

**Problema:** Si el servicio de simulación falla o el usuario ingresa datos inválidos (monto < 500 o > 1M), no hay feedback visual de errorinline. Solo el `_errorMonto` del MontoInput muestra validación, pero no hay manejo de error de red o servicio.

**Fix:** Agregar manejo de error global del simulador:
```dart
Future<void> _onSimular() async {
  if (!_puedeSimular) return;

  setState(() => _isLoading = true);

  try {
    await Future.delayed(const Duration(milliseconds: 1500));
    final input = SimulacionInput(...);
    final resultado = SimuladorService.calcular(input);
    
    if (!mounted) return;
    Navigator.of(context).push(...);
  } catch (e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al generar simulación: $e'),
        backgroundColor: AppTheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  } finally {
    if (mounted) setState(() => _isLoading = false);
  }
}
```

---

### IS-7: LOADING STATE EN DASHBOARD — SKELETONS NO MATCHEAN EL LAYOUT REAL

**Gravedad:** 🟡 MEDIO
**Archivo:** `dashboard_screen.dart`

**Problema:** Los skeleton placeholders en `_buildLoadingState()` no corresponden al layout real del contenido. El header skeleton muestra 2 elementos en columna, pero el `DashboardHeader` real tiene más estructura. Las card skeletons tienen heights arbitrarios (180, 120, 200, 150) que no corresponden a las cards reales.

**Fix:** Crear skeleton que replique exactamente la estructura del `_buildContent()`:
```dart
Widget _buildLoadingState() {
  return SafeArea(
    child: SingleChildScrollView(
      child: Column(
        children: [
          _buildHeaderSkeleton(), // Header real
          _buildValueCardSkeleton(), // PortfolioValueCard: 200px
          _buildSectionTitleSkeleton(), // "Mi Portafolio"
          _buildAllocationBarSkeleton(), // AllocationBar: ~80px
          _buildPositionTileSkeleton(),
          _buildPositionTileSkeleton(),
          // etc
        ],
      ),
    ),
  );
}
```

---

### IS-8: CONTRASTE INSUFICIENTE EN PORTFOLIO VALUE CARD

**Gravedad:** 🟡 MEDIO
**Archivo:** `widgets/portfolio_value_card.dart`

**Problema:** El texto `lastUpdated` se muestra en `Colors.white54` sobre fondo `AppTheme.primary` (navy). white54 ≈ rgba(255,255,255,0.54) tiene un contraste de ~3.2:1, por debajo del mínimo AA de 4.5:1 para texto de cuerpo.

**Fix:**
```dart
// ANTES
color: Colors.white54,

// DESPUÉS  
color: Colors.white.withOpacity(0.7), // ~4.5:1
// O mejor: usar un gris claro específico
color: Color(0xFFB0C4DE), // light steel blue
```

---

### IS-9: PLANS_SCREEN USA APPBAR GENÉRICO

**Gravedad:** 🟢 MENOR
**Archivo:** `plans_screen.dart`

**Problema:** PlansScreen usa `AppBar()` por defecto, que usa `AppTheme.appBarTheme` con `backgroundColor: AppTheme.background` (white). Pero los planes son parte del flujo de "Inicio" que usa el AppBar con navy. Inconsistente con el resto de la navegación.

**Fix:** Usar AppBar custom con navy:
```dart
appBar: AppBar(
  backgroundColor: AppTheme.primary,
  foregroundColor: Colors.white,
  title: const Text('Planes'),
)
```

---

### IS-10: "TRUST BAR" USA DATOS QUE PARECEN PLACEHOLDER

**Gravedad:** 🟢 MENOR (perception)
**Archivo:** `home_screen.dart` (_TrustItem en TrustBar)

**Problema:** Las métricas "+50 Clientes", "5+ Años", "$2M+ Asesorados", "24h Respuesta" parecen invented. No hay fuente ni contexto. En fintech, claims sin verificación erosionan trust en vez de construirlo.

**Fix (copy):**
```dart
// ANTES
_TrustItem(number: '+50', label: 'Clientes')

// DESPUÉS - añadir contexto
_TrustItem(number: '+50', label: 'Inversores asesorados')

// O cambiar a métrica más creíble
_TrustItem(number: '2019', label: 'Desde')
```

---

## BREAKDOWN POR CATEGORÍA

### ✅ LO QUE ESTÁ BIEN

1. **Estados de carga/empty/error en Dashboard** — Implementación sólida con skeleton screens, retry buttons, y mensajes contextuales
2. **PerfilSelector** — Excelente feedback visual con animación y expanded info card
3. **Bottom Nav** — Íconos + labels, haptic feedback implícito, active state claro
4. ** academIA gamificación** — Streaks, progress bars, unlock system están bien diseñados
5. **CTA de Telegram** — Ubicación correcta, copy claro, flow correcto
6. **PortfolioValueCard** — Buena jerarquía, gradient background, indicators de retorno claros

### ❌ LO QUE HAY QUE ARREGLAR

| Priority | Issue | Tab/Screen |
|---|---|---|
| 🔴 CRÍTICO | Typo "Tu portafolio,\.hecho" | Home |
| 🔴 CRÍTICO | Dark/Light theme split en Academia | Academia |
| 🟡 ALTO | Colores hardcoded en Academia (no usa AcademiaTheme) | Academia |
| 🟡 ALTO | Dashboard sin AppBar/navegación contextual | Portfolio |
| 🟡 ALTO | Touch targets < 44px en FAQ, Nav, Chips | Varios |
| 🟡 ALTO | Sin manejo de errores en Simulador | Simulador |
| 🟡 MEDIO | Simulador nav icon no cambia de estado | Simulador |
| 🟡 MEDIO | Contact AppBar no matchea | Contacto |
| 🟡 MEDIO | Skeleton screens no replican layout real | Portfolio |
| 🟡 MEDIO | Contraste bajo en PortfolioValueCard | Portfolio |
| 🟡 MEDIO | Disabled button contraste insuficiente | Simulador |
| 🟡 MEDIO | Shadows inconsistentes entre cards | Varios |
| 🟡 MEDIO | Plans screen AppBar genérico | Plans |
| 🟢 MINOR | Trust bar claims sin fuente | Home |
| 🟢 MINOR | Split de línea incómodo en Hero | Home |

---

## RECOMENDACIONES PRIORITARIAS

### Inmediato (esta semana)
1. **FIX PS-1 + PS-2:** Unificar tema de Academia — usar dark theme consistente con referencias a `AcademiaTheme`
2. **FIX IS-1:** Corregir typo en Hero
3. **FIX PS-3:** Agregar AppBar a Dashboard
4. **FIX PS-4:** Corregir icon de Simulador en BottomNav

### Corto plazo (próxima iteración)
5. Fix IS-6: Agregar manejo de errores en Simulador
6. Fix IS-7: Skeleton screens fidedignos
7. Fix IS-8: Contraste en PortfolioValueCard
8. Fix PS-5: Touch targets

### Mediano plazo
9. Sistema de sombras unificado en AppTheme
10. Plans screen con AppBar custom
11. Trust bar con métricas verificables

---

## MÉTRICAS DE DISEÑO

| Métrica | Estado |
|---|---|
| Brand consistency (navy/dorado) | ⚠️ Parcial — split theme |
| Jerarquía de información | ✅ Bien — generally clear |
| Espaciado y layout | ⚠️ Inconsistente — 4px vs 6px vs 8px gaps |
| Responsive design | ⚠️ No evaluado — necesita test en múltiples devices |
| Touch targets | ⚠️ Varios < 44px |
| Estados (loading/error/empty) | ✅ Dashboard bien / Simulador falta error |
| Accesibilidad (contraste) | ⚠️ Varios puntos bajos |
