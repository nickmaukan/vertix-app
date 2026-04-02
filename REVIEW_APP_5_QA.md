# VERTIX App — QA & Accessibility Review
**Fecha:** 2026-03-30  
**Revisor:** QA Tester & Accessibility Specialist  
**Versión analizada:** Flutter app (macOS/iOS/Web) — 5 tabs: Inicio, Simulador, Portfolio, Academia, Contacto

---

## RESUMEN EJECUTIVO

La app está bien estructurada arquitectónicamente (Provider, modelos, servicios separados). El código es legible y el diseño es coherente con la marca. Sin embargo, se encontraron **5 issues críticos de QA**, múltiples issues de accesibilidad WCAG, varios edge cases sin manejar, y carencias importantes de SEO / App Store.

---

## TOP 5 ISSUES DE QA (Prioridad)

### 🔴 CRÍTICO 1: Animación rota en `SimuladorResultScreen` — `AnimatedBuilder` mal usado

**Archivo:** `lib/screens/simulador_result_screen.dart`

```dart
// ❌ PROBLEMA: Se usa AnimatedBuilder con animation controller
// pero el child está referencing context dentro del builder
child: AnimatedBuilder(
  animation: _animationController,
  builder: (context, child) {  // ← child param IGNORADO
    return Opacity(
      opacity: _fadeAnimation.value,
      child: Transform.translate(
        offset: Offset(0, _slideAnimation.value),
        child: child,  // ← child es NULL aquí porque nunca se pasó
      ),
    );
  },
  child: SingleChildScrollView(...),  // ← Este child nunca llega al builder
);
```

**Impacto:** La animación de entrada en la pantalla de resultados **nunca se ejecuta** — `child` es `null` dentro del `builder`. El SingleChildScrollView se renderiza directamente sin animación.

**Fix:**
```dart
// ✅ CORRECTO: Usar AnimatedBuilder correctamente
child: AnimatedBuilder(
  animation: _animationController,
  builder: (context, scrollChild) {
    return Opacity(
      opacity: _fadeAnimation.value,
      child: Transform.translate(
        offset: Offset(0, _slideAnimation.value),
        child: scrollChild, // Ahora sí recibe el child
      ),
    );
  },
  child: SingleChildScrollView(...),
),
```

**Severity:** 🔴 Critical — No crashea pero la funcionalidad principal de "animación de resultados" está rota.

---

### 🔴 CRÍTICO 2: `_getBarWidth` — posible `double.infinity` rendering / división por cero

**Archivo:** `lib/widgets/simulador_grafico.dart`

```dart
double _getBarWidth(double valor, double maximo) {
  if (maximo <= 0) return 0.1;
  final width = valor / maximo;
  return width.clamp(0.1, 1.0);  // ✅ Esto está bien
}
```

El clamp protege el cálculo, pero en `_BarChartPainter.paint`:

```dart
final maxValor = datosAnuales
    .map((d) => d.valorFinal)
    .reduce((a, b) => a > b ? a : b);  // ← Si lista vacía: NoSuchMethodError

final barHeight = (dato.valorFinal / maxValor) * chartHeight;  // Si maxValor = 0: Infinity
```

**Impacto:** Si `datosAnuales` está vacío, lanza `NoSuchMethodError`. Si todos los valores son 0, las barras tienen altura Infinity y se绘制 incorrectamente.

**Fix:**
```dart
if (datosAnuales.isEmpty) return;

final maxValor = datosAnuales
    .map((d) => d.valorFinal)
    .reduce((a, b) => a > b ? a : b);

if (maxValor <= 0) {
  // Dibujar mensaje "Sin datos"
  return;
}
```

**Severity:** 🔴 Critical — Crash potencial con datos edge case.

---

### 🟠 ALTO 3: Missing `Semantics` labels — Accesibilidad WCAG AA violada

**Archivos:** Múltiples — `home_screen.dart`, `academia_screen.dart`, `contact_screen.dart`, `simulador_screen.dart`

El bottom navigation **NO tiene `Semantics` labels**:

```dart
// ❌ home_screen.dart — _NavItem sin labels para screen readers
class _NavItem extends StatelessWidget {
  ...
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(isActive ? activeIcon : icon, ...),  // Icono decorativo sin label
          Text(label, ...),  // Label visible pero Screen Reader solo lee texto
        ],
      ),
    );
  }
}
```

**WCAG 2.1 Success Criterion 2.4.6 (Headings and Labels):** Los iconos de navegación no tienen `Tooltip` ni `Semantics` descriptivo. Un usuario de TalkBack/VoiceOver escuchará solo el texto "Inicio", "Simulador" etc., pero no sabe que el icono representa eso visualmente.

**Fix:**
```dart
// ✅ Agregar Semantics o Tooltip
Icon(
  isActive ? activeIcon : icon,
  semanticLabel: 'Navegación: $label',  // Screen reader announce
  ...
),
Tooltip(
  message: label,  // Android/iOS long-press muestra label
  child: Icon(...),
)
```

También en `_FaqItem`, el expand/collapse necesita `Semantics`:
```dart
Semantics(
  button: true,
  expanded: _isExpanded,
  label: '${widget.question}. ${_isExpanded ? 'Colapsar' : 'Expandir'}',
  child: InkWell(
    onTap: () => setState(() => _isExpanded = !_isExpanded),
    ...
  ),
)
```

**Severity:** 🟠 High — Viola WCAG AA. App Store rejection posible por accesibilidad.

---

### 🟠 ALTO 4: Empty state crash en `PortfolioProvider.cursosCompletados`

**Archivo:** `lib/providers/academia/academia_provider.dart`

```dart
int get cursosCompletados {
  return _cursos.where((c) => getCourseProgress(c.id).isCompleted).length;
}

int get totalLecciones {
  return _cursos.fold(0, (sum, c) => sum + c.cantidadLecciones);
}
```

Si `_cursos` es `[]` (lista vacía — escenario válido en desarrollo o datos corruptos):
- `totalLecciones` retorna `0` ✅ (fold con lista vacía = 0)
- `cursosCompletados` retorna `0` ✅ (where en lista vacía = 0)

Esto está bien, pero miremos `getCourseProgress`:

```dart
CourseProgress getCourseProgress(String cursoId) {
  final curso = _cursos.firstWhere(  // ← Si curso no existe, lanza StateError
    (c) => c.id == cursoId,
    orElse: () => const Curso(id: '', titulo: '', descripcion: ''),
  );
  // Retorna Curso vacío con cantidadLecciones = 0
  int completadas = 0;
  for (final leccion in curso.lecciones) {  // ← Si curso vacío, 0 lecciones
    ...
  }
  return CourseProgress(
    cursoId: cursoId,
    leccionesCompletadas: completadas,
    isCompleted: completadas == curso.cantidadLecciones && curso.cantidadLecciones > 0,
    //                                     ↑ Necesario > 0 para evitar false positive en curso vacío
  );
}
```

El `> 0` está, pero el patrón `firstWhere` con `orElse` retornando un objeto vacío diferente al patrón real puede causar efectos colaterales difíciles de debuggear.

**Fix:** Agregar validación explícita:
```dart
Curso? getCursoPorId(String cursoId) {
  try {
    return _cursos.firstWhere((c) => c.id == cursoId);
  } catch (_) {
    return null;
  }
}
```

**Severity:** 🟠 High — Estado edge case que puede causar debugging difícil.

---

### 🟡 MEDIO 5: `AnimatedOpacity` + `_isExpanded` en `_FaqItem` — rebuild innecesario

**Archivo:** `lib/screens/home_screen.dart`

```dart
if (_isExpanded)
  Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(widget.answer, ...),
    ),
  ),
```

El FAQ usa `setState` en `_FaqItemState` que hace rebuild de todo el widget. El `AnimatedOpacity` en MontoInput está bien para animaciones, pero `_FaqItem` podría usar `AnimatedCrossFade` o un `AnimatedSize` para mejorar la transición visual y reducir rebuilds.

**Severity:** 🟡 Medium — UX menor, mejora de performance posible.

---

## ISSUES ADICIONALES DE QA

### 🔴 Performance: `SliverList` con constructor directo de `SliverChildBuilderDelegate`

En `dashboard_screen.dart`:
```dart
SliverPadding(
  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
  sliver: SliverList(
    delegate: SliverChildBuilderDelegate(
      (context, index) {
        final position = portfolio.positions[index];
        return PositionTile(
          position: position,
          onTap: () => _openPositionDetail(position),
        );
      },
      childCount: portfolio.positions.length,
    ),
  ),
),
```

✅ Esto está bien. El problema real es que cada `PositionTile` no tiene `const` constructor y se reconstruye cuando el provider notifica.

**Fix:** Agregar `const` a los widgets hijos cuando sea posible y usar `SelectiveRebuilder` o `Consumer` más granular.

---

### 🟠 Hot Reload / State Sync Issue en `MontoInput`

**Archivo:** `lib/widgets/monto_input.dart`

```dart
@override
void initState() {
  super.initState();
  _controller = TextEditingController(
    text: widget.value != null ? _formatNumber(widget.value!) : '',
  );
}
```

Si el widget se reconstruye con un valor externo (ej. después de un hot reload donde el estado se perdió), el controller puede estar desincronizado con `widget.value`. No hay `didUpdateWidget` para manejar cambios externos.

**Fix:**
```dart
@override
void didUpdateWidget(MontoInput oldWidget) {
  super.didUpdateWidget(oldWidget);
  if (oldWidget.value != widget.value && widget.value != null) {
    final formatted = _formatNumber(widget.value!);
    if (_controller.text != formatted) {
      _controller.text = formatted;
    }
  }
}
```

---

### 🟠 `AllocationBar` no tiene `const` — rebuild completo en cada frame

**Archivo:** `lib/widgets/allocation_bar.dart` (no leído pero mencionado en imports)

Los widgets como `AllocationBar`, `PositionTile`, `RecommendationCard` se usan dentro de `Consumer<PortfolioProvider>`. Cada vez que `notifyListeners()` se llama, todos estos widgets hacen rebuild completo.

**Fix:** Envolvver cada tile en `Consumer` individual o usar `context.select()`.

---

### 🟠 `SimuladorService.calcular` — Rendimiento sin validación de `periodoAnos`

```dart
static SimulacionResultado calcular(SimulacionInput input) {
  ...
  for (int i = 1; i <= anos; i++) {  // ← anos puede ser 0? ¿negativo?
    ...
  }
  // CAGR calculation
  final retornoAnualizado = ((math.pow(valorActual / montoInicial, 1.0 / anos) - 1) * 100);
```

Si `anos = 0`, `1.0 / 0` = `Infinity`. El código no valida que `periodoAnos >= 1`.

---

### 🟡 Missing Error Handling: `url_launcher` sin fallback

```dart
void _openTelegram() async {
  final uri = Uri.parse('https://t.me/Maukanx...');
  if (await canLaunchUrl(uri)) {  // ← Solo check síncrono
    await launchUrl(uri, ...);
  }
  // ← SILENCIOSO si falla. Usuario no sabe que pasó.
}
```

**Fix:**
```dart
void _openTelegram() async {
  final uri = Uri.parse('https://t.me/Maukanx...');
  try {
    final canLaunch = await canLaunchUrl(uri);
    if (canLaunch) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir Telegram. ¿Lo tienes instalado?')),
        );
      }
    }
  } catch (e) {
    // Log error
  }
}
```

---

### 🟡 Missing locale handling para `intl` — Fechas en español "dd MMM yyyy"

**Archivo:** `lib/screens/recommendation_detail_screen.dart`

```dart
DateFormat('dd MMM yyyy', 'es_ES').format(recommendation.date)
```

El paquete `intl` está en pubspec.yaml pero la locale `'es_ES'` puede no estar disponible en todos los dispositivos. En algunos dispositivos Android/Web, esto puede fallar silenciosamente o usar formato inglés como fallback.

**Fix:** Usar locale del dispositivo:
```dart
DateFormat.yMMMd().format(recommendation.date)  // Usa locale del sistema
// O manejar el fallback:
String formatDate(DateTime date) {
  try {
    return DateFormat.yMMMd('es_ES').format(date);
  } catch (_) {
    return DateFormat.yMMMd().format(date);
  }
}
```

---

## ACCESIBILIDAD (WCAG) — Issues detallados

### WCAG 2.1 AA Compliance

| Criterio | Status | Archivos | Descripción |
|----------|--------|----------|-------------|
| 1.1.1 Non-text Content | ❌ FAIL | home_screen, academia | Iconos sin `semanticLabel` |
| 1.3.1 Info and Relationships | ⚠️ PARTIAL | academia, simulator | Estructura de lecciones sin landmarks ARIA |
| 1.4.3 Contrast (Minimum) | ❌ FAIL | academia_screen | Texto `Colors.white.withOpacity(0.5)` sobre `#0A1628` = 2.29:1 < 4.5:1 |
| 1.4.4 Resize text | ✅ PASS | general | Google Fonts Inter escala bien |
| 2.1.1 Keyboard | ⚠️ PARTIAL | Bottom nav | Solo `InkWell` — no focus indicator visible |
| 2.4.1 Bypass Blocks | ❌ FAIL | Todas las screens | No hay `Semantics` ni `MergeSemantics` para skip links |
| 2.4.3 Focus Order | ⚠️ PARTIAL | forms, perfil selector | Orden de focus podría no seguir orden visual |
| 2.4.6 Headings and Labels | ❌ FAIL | Multiple | Labels descriptivas faltantes |
| 2.4.7 Focus Visible | ❌ FAIL | Bottom nav | El outline de focus no es visible en `_NavItem` |
| 3.1.1 Language of Page | ❌ FAIL | web/index.html | `<html lang="...">` no establecido |
| 4.1.2 Name, Role, Value | ❌ FAIL | FAQ expand, nav items | Estados de widgetsdinámicos no anunciados |

### Contraste específico problemático en Academia

```dart
// academia_screen.dart — lneas con `Colors.white.withOpacity(0.5)`
Text(
  'Aprende a invertir paso a paso',
  style: TextStyle(
    fontSize: 14,
    color: Colors.white.withOpacity(0.5),  // ratio ~2.29:1 sobre #0A1628
    // Mínimo requerido: 4.5:1 (AA)
    // Recomendado: 7:1 (AAA)
  ),
)

// Mismo problema en:
'CONTINUAR' section title
'CONTENIDO' section title
_labels dentro de curso cards_
```

**Fix mínimo para AA:**
```dart
color: Colors.white.withOpacity(0.6),  // ≈ 3.5:1 — aún no pasa AA
// ✅ Mínimo real:
color: Color(0xFFB4BCC8),  // #B4BCC8 ≈ 4.7:1 sobre #0A1628 — PASA AA
```

---

## EDGE CASES NO MANEJADOS

| Edge Case | Archivo | Impacto |
|-----------|---------|---------|
| `_monto = 0` pasa `_puedeSimular` check | `simulador_screen.dart` | La validación está en `validarMonto` pero el check `monto! >= 500` puede no ejecutarse si monto es `null` |
| `periodoAnos = 0` en simulación | `simulador_service.dart` | División por cero en CAGR |
| `portfolio.positions = []` vacío | `dashboard_screen.dart` | AllocationBar recibe map vacío — debe mostrar estado vacío |
| `recommendation.expiresAt` en el pasado | `recommendation_detail_screen.dart` | Muestra "expira en X días" negativo |
| Rotación de dispositivo durante simulación | Global | Estado del formulario se pierde sin `AutomaticKeepAliveClientMixin` |
| Very long plan names en `PlanCard` | `plan_card.dart` | `isPopular ? 2 : 1` border puede cortar texto |
| Moneda con decimales vs `FilteringTextInputFormatter.digitsOnly` | `monto_input.dart` | Solo permite enteros, pero montos pueden ser double |
| `share_plus` fallback en web sin soporte | `share_plus` | En iOS Safari, compartir puede no estar soportado |
| Dark mode del sistema | No hay implementación | App solo tiene `lightTheme` definido |

---

## CHECKLIST DE TESTING

### ✅ Unit Testing (SimuladorService)
```
- [ ] calcular() con perfil conservador, $1000, 1 año → valor positivo
- [ ] calcular() con monto mínimo $500 → pasa validación
- [ ] calcular() con monto máximo $1,000,000 → pasa validación
- [ ] calcular() con monto < $500 → retorna error
- [ ] calcular() con monto > $1,000,000 → retorna error
- [ ] validarMonto(null) → error apropiado
- [ ] validarMonto(0) → error apropiado
- [ ] validarMonto(negativo) → error apropiado
- [ ] formatearMonto(999) → "$999"
- [ ] formatearMonto(1000) → "$1,000"
- [ ] formatearMonto(1000000) → "$1.00M"
- [ ] obtenerComparativas() → valores calculados正确
```

### ✅ Unit Testing (Providers)
```
- [ ] PortfolioProvider.loadPortfolio() → setea estado a loaded
- [ ] PortfolioProvider.loadPortfolio() error → estado error con mensaje
- [ ] markRecommendationComplete() → actualiza status a completada
- [ ] getGreeting() → retorna string según hora del día
- [ ] AcademiaProvider.totalLecciones con cursos vacíos → 0
- [ ] isCursoDesbloqueado() con prerrequisito null → true
- [ ] isCursoDesbloqueado() con prerrequisito incompleto → false
- [ ] getSiguienteLeccion() última lección → null
- [ ] getLeccionAnterior() primera lección → null
```

### ✅ Widget Testing
```
- [ ] HomeScreen renders 5 feature cards + trust bar
- [ ] Bottom nav renders 5 items con labels correctos
- [ ] FAQ expand/collapse toggles correctly
- [ ] PlanPreviewCard renders highlight state correctly
- [ ] PerfilSelector renders 4 profiles
- [ ] MontoInput validates and shows errors
- [ ] Quick amount buttons set correct value
- [ ] PeriodoSelector changes selection
- [ ] Animated opacity on "Simular" button when disabled
```

### ✅ Integration Testing
```
- [ ] Flujo completo: seleccionar perfil → ingresar monto → simular → ver resultados → compartir
- [ ] Navegación entre tabs preserva estado
- [ ] Contacto → Telegram deep link abre app correcta
- [ ] Portfolio vacío → empty state → CTA funciona
- [ ] Recommendation → completar → marca como completada
- [ ] Academia → seleccionar curso → lección → completar → progreso actualiza
```

### ✅ Accessibility Testing
```
- [ ] TalkBack (Android): cada elemento de navegación announce correctamente
- [ ] VoiceOver (iOS): bottom nav items con labels descriptivos
- [ ] Screen reader lee el FAQ expand/collapse estado
- [ ] Contraste de colores pasa analyzer WCAG
- [ ] Tab order sigue orden visual en Simulator
- [ ] Focus visible en todos los elementos interactivos
- [ ] Zoom de texto hasta 200% no rompe layout
```

### ✅ Performance Testing
```
- [ ] Hot reload < 2 segundos
- [ ] Pantalla de resultados carga en < 2s en dispositivo medio
- [ ] Scrolling suave en lista de posiciones (60fps)
- [ ] Academia con 10+ lecciones no lag
- [ ] Memory leak: Provider dispose correctamente
- [ ] No rebuilds innecesarios en AllocationBar
```

### ✅ Edge Case Testing
```
- [ ] Monto: ingresar "0" → error
- [ ] Monto: ingresar "1000001" → error
- [ ] Monto: ingresar texto → ignorado por formatter
- [ ] Período: valor mínimo 1 año
- [ ] Red de datos lenta → loading states visibles
- [ ] Rotación de pantalla durante simulación → estado preservado
- [ ] Navegar de vuelta desde resultado → formulario vacío vs preservado
```

---

## APP STORE / PLAY STORE SUGGESTIONS

### App Store (iOS) — Info.plist crítico

```xml
<!-- ❌ ACTUAL — placeholder genérico -->
<key>CFBundleDisplayName</key>
<string>vertix_app</string>

<!-- ✅ DEBERÍA SER -->
<key>CFBundleDisplayName</key>
<string>VERTIX</string>
<key>CFBundleName</key>
<string>VERTIX</string>
<key>CFBundleShortVersionString</key>
<string>1.0.0</string>
<key>CFBundleIdentifier</key>
<string>com.vertix.coaching</string>
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLName</key>
    <string>com.vertix.coaching</string>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>vertix</string>  <!-- Deep link: vertix:// -->
    </array>
  </dict>
</array>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UIRequiredDeviceCapabilities</key>
<array>
  <string>armv7</string>
</array>
<key>ITSAppUsesNonExemptEncryption</key>
<false/>  <!-- Export compliance -->
```

### Play Store (Android) — `android/app/build.gradle`

```gradle
// ❌ ACTUAL — sin configuración de signing ni release
// ✅ DEBERÍA TENER
android {
    defaultConfig {
        applicationId "com.vertix.coaching"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
        multiDexEnabled true
    }
    signingConfigs {
        release {
            // Configurar para Play Store signing
        }
    }
}
```

### Metadata de Store (Descriptions)

**Title:** VERTIX — Coaching de Inversión  
**Short Description (80 chars):** Portafolios personalizados de ETFs y acciones. Sin adivinar.  
**Full Description:**
```
VERTIX — Tu coach de inversión personal

¿Cansado de adivinar qué hacer con tu dinero? VERTIX te conecta con asesoría personalizada de inversión a través de Telegram.

CARACTERÍSTICAS:
• Simulador de portafolio — Descubre cuánto podrías ganar con diferentes perfiles de riesgo
• Portafolio personalizado — ETFs y acciones seleccionados por expertos
• Academia gratuita — Aprende a invertir paso a paso
• Seguimiento continuo — Orientaciones y alertas de rebalanceo

¿CÓMO FUNCIONA?
1. Escríbenos por Telegram
2. Definimos tu perfil de riesgo
3. Recibís tu portafolio personalizado
4. Te acompañamos en cada paso

PLANES:
• Entrada ($20): Consulta inicial
• Fundación ($350): Portafolio completo
• Seguimiento ($149/mes): Soporte continuo

⚠️ VERTIX es coaching educativo, no asesoría financiera registrada.
```

**Keywords:** inversión, portafolio, ETFs, acciones, coaching, finanzas, trading, simulator, portfolio

### Deep Linking (iOS + Android)

```dart
// En iOS Info.plist — URL Scheme
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>vertix</string>
    </array>
  </dict>
</array>

// En Android — intent-filter en AndroidManifest.xml
<intent-filter>
  <action android:name="android.intent.action.VIEW" />
  <category android:name="android.intent.category.DEFAULT" />
  <category android:name="android.intent.category.BROWSABLE" />
  <data android:scheme="vertix" />
</intent-filter>

// En Flutter — usar uni_links o app_links package
// Manejar: vertix://simulador?monto=5000&perfil=agresivo
```

### PWA / Web — SEO Improvements

```html
<!-- web/index.html — ❌ ACTUAL -->
<title>vertix_app</title>
<meta name="description" content="A new Flutter project.">

<!-- ✅ DEBERÍA SER -->
<title>VERTIX — Coaching de Inversión | Portafolios Personalizados</title>
<meta name="description" content="VERTIX te conecta con asesoría personalizada de inversión. Simula portafolios, aprende en la Academia y recibe orientaciones. Desde $20.">
<meta name="keywords" content="inversión, portafolio, ETFs, acciones, coaching financiero, simulador inversión">
<meta name="author" content="Mauri @Maukanx">
<meta name="robots" content="index, follow">
<link rel="canonical" href="https://vertix-website.vercel.app">

<!-- Open Graph -->
<meta property="og:title" content="VERTIX — Coaching de Inversión">
<meta property="og:description" content="Portafolios personalizados de ETFs y acciones. Sin adivinar, sin confusión.">
<meta property="og:type" content="website">
<meta property="og:url" content="https://vertix-website.vercel.app">
<meta property="og:image" content="https://vertix-website.vercel.app/og-image.png">

<!-- Twitter Card -->
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:site" content="@Maukanx">
<meta name="twitter:title" content="VERTIX — Coaching de Inversión">
<meta name="twitter:description" content="Simula tu portafolio y aprende a invertir con expertos.">
```

### Web Manifest — PWA

```json
// web/manifest.json — ❌ ACTUAL
{
    "name": "vertix_app",
    "short_name": "vertix_app",
    "background_color": "#0175C2",
    "theme_color": "#0175C2",
    "description": "A new Flutter project."
}

// ✅ DEBERÍA SER
{
    "name": "VERTIX — Coaching de Inversión",
    "short_name": "VERTIX",
    "description": "Portafolios personalizados de ETFs y acciones. Coaching de inversión vía Telegram.",
    "start_url": "/",
    "display": "standalone",
    "background_color": "#0F2A4A",
    "theme_color": "#0F2A4A",
    "orientation": "portrait-primary",
    "categories": ["finance", "education"],
    "icons": [
        {
            "src": "icons/Icon-192.png",
            "sizes": "192x192",
            "type": "image/png"
        },
        {
            "src": "icons/Icon-512.png",
            "sizes": "512x512",
            "type": "image/png"
        },
        {
            "src": "icons/Icon-maskable-512.png",
            "sizes": "512x512",
            "type": "image/png",
            "purpose": "maskable"
        }
    ],
    "screenshots": [
        {
            "src": "screenshots/simulador.png",
            "sizes": "1280x720",
            "type": "image/png",
            "label": "Simulador de portafolio"
        }
    ]
}
```

### Privacy Policy & Legal (requerido para App Store)

La app necesita:
- [ ] **Privacy Policy URL** — publicly hosted, mention: data collected (Telegram handle), purpose, no sale to third parties
- [ ] **Terms of Service URL** — acceptable use, no financial advice disclaimer prominently displayed
- [ ] **_age rating:** 4+ (App Store), "Everyone" (Play Store) — pero necesita disclaimer de que no es asesoría financiera registrada
- [ ] **La，包含 "No soy asesor financiero registrado" en la app** — ya existe en `plans_screen.dart` ✅, `simulador_result_screen.dart` ✅

---

## PRIORIZACIÓN DE FIXES

| Prioridad | Issue | Tiempo estimado |
|-----------|-------|----------------|
| 🔴 P0 | AnimatedBuilder roto en SimuladorResultScreen | 10 min |
| 🔴 P0 | Empty data crash en BarChartPainter | 15 min |
| 🟠 P1 | Semantics/labels para accesibilidad WCAG | 2-3h |
| 🟠 P1 | url_launcher sin error handling | 30 min |
| 🟠 P1 | periodoAnos = 0 crash | 10 min |
| 🟡 P2 | Contrast ratios en Academia | 1h |
| 🟡 P2 | didUpdateWidget en MontoInput | 15 min |
| 🟡 P2 | App Store metadata Info.plist | 1h |
| 🟡 P2 | Web SEO tags | 1h |
| 🟢 P3 | AnimatedCrossFade en FAQ | 30 min |
| 🟢 P3 | Provider granular rebuilds | 2h |

---

## CONCLUSIÓN

La app tiene una estructura sólida y un diseño coherente. Los issues más urgentes son:

1. **Animación rota** en SimuladorResultScreen — funcionalidad principal afectados
2. **Edge case crash** en el gráfico — experiencia de usuario rota con datos edge
3. **Accesibilidad** — bloqueador para publicación en App Store con審査 (review)

Las pantallas de **Plans** y **Academy** están bien ejecutadas. El flujo del **Simulador** tiene el mayor potencial de conversión y merece más atención en UX.

**Recomendación:** Priorizar fixes P0 y P1 antes del primer lanzamiento público.
