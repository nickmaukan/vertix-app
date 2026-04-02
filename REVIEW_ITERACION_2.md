# REVIEW ITERACIÓN 2 — UX / COPY
**Archivo revisado:** `lib/screens/home_screen.dart`
**Fecha:** 2026-03-30
**Reviewer:** UX Writer Senior (15+ años fintech)

---

## RESUMEN EJECUTIVO

La iteración 1 resolvió los issues críticos de typografía y theme. Pero persisten **8 issues de copy/UX** que afectan conversión y claridad. Ninguno es bloqueante pero juntos erosionan confianza y claridad del producto.

---

## ISSUE 1 — Trust Bar: "invertidos" es ambiguo

**Ubicación:** Trust Bar (línea ~70)
**Código actual:**
```dart
_TrustItem(number: '50+', label: 'invertidos'),
```

**Problema:** La palabra "invertidos" no es clara. ¿Significa 50+ inversores? ¿Años invertidos? ¿Inversiones procesadas?

**Recomendación:**
```dart
_TrustItem(number: '50+', label: 'Inversores'),
```

**Razón:** En fintech, "invertidos" como sustantivo suena como "dinero invertido", no como personas. Si el sentido es inversores, cambiar a "Inversores". Si es cantidad de portfolios asesorados, considerar "Portfolios".

---

## ISSUE 2 — Trust Bar: "\$2M+ Asesorados" es misleadng

**Ubicación:** Trust Bar
**Código actual:**
```dart
_TrustItem(number: '\$2M+', label: 'Asesorados'),
```

**Problema:** "Asesorados" sugiere personas asesoradas, pero el número muestra valor en dollars. ¿Es $2M asesorados? ¿$2M en activos? ¿$2M invertido? La ambigüedad resta confianza.

**Recomendación:**
```dart
_TrustItem(number: '\$2M+', label: 'Asesorados'),
// O si es Assets Under Management:
_TrustItem(number: '\$2M+', label: 'AUM'),
// O si es capital invertido:
_TrustItem(number: '\$2M+', label: 'Invertido'),
```

**Razón:** En fintech, AUM (Assets Under Management) es el metric estándar. Pero si el servicio es coaching y no gestión, sería "Asesorado" (personas) con otro número.

---

## ISSUE 3 — Feature Card Simulador: No refleja "Simulación de retorno"

**Ubicación:** Feature cards (~línea 90)
**Código actual:**
```dart
_FeatureCard(
  icon: Icons.show_chart_rounded,
  title: 'Simulador',
  subtitle: 'Descubre cuánto habrías ganado con diferentes perfiles de riesgo',
```

**Problema:** La iteración 1 supuestamente renombró a "Simulación de retorno" pero el título sigue siendo "Simulador". Además, "habrías ganado" es condicional pasado que suena a gambling más que a análisis financiero.

**Recomendación:**
```dart
_FeatureCard(
  icon: Icons.show_chart_rounded,
  title: 'Simulación de Retorno',
  subtitle: 'Proyecta el retorno de tu inversión según tu perfil de riesgo',
```

**Razón:** "Proyecta" y "retorno de inversión" son términos de inversión, no de casino. Más profesional y preciso.

---

## ISSUE 4 — Mi Portfolio: "recomendaciones" es vago

**Ubicación:** Feature cards (~línea 100)
**Código actual:**
```dart
subtitle: 'Seguimiento de tu portafolio y recomendaciones',
```

**Problema:** "Recomendaciones" sin contexto es ruido. ¿Qué tipo de recomendaciones? ¿Comprar/vender? ¿Rebalanceo? ¿Alertas?

**Recomendación:**
```dart
subtitle: 'Seguimiento de portafolio y alertas de rebalanceo',
```

**Razón:** "Alertas de rebalanceo" es específico, accionable y diferencia el producto. Es el tipo de valor que justifica el precio.

---

## ISSUE 5 — Plan "Entrada" no comunica valor

**Ubicación:** _PlanPreviewCard "Entrada"
**Código actual:**
```dart
_PlanPreviewCard(
  name: 'Entrada',
  price: '\$20',
  description: 'Consulta inicial para conocer tu perfil',
),
```

**Problema:** "Entrada" es término de pricing B2B/SaaS que no comunica valor al usuario. \$20 para una "consulta inicial" puede verse caro (¿20 min?) o barato (¿vale la pena?). No hay diferenciación clara vs competencia.

**Recomendación:**
```dart
_PlanPreviewCard(
  name: 'Sesión Exploratoria',
  price: '\$20',
  description: '30 min para conocer tu perfil y objetivos',
),
```

**Razón:** "Sesión Exploratoria" comunica duración y propósito. "30 min" hace tangible el valor. Un usuario sabe exactamente qué obtiene por \$20.

---

## ISSUE 6 — Plan Fundación: Falta claridad si es one-time o recurring

**Ubicación:** _PlanPreviewCard "Fundación"
**Código actual:**
```dart
description: 'Portafolio completo personalizado',
```

**Problema:** ¿\$350 es una vez o mensualmente? Esta ambigüedad genera confusión en el momento de la decisión.

**Recomendación:**
```dart
description: 'Portafolio completo personalizado (pago único)',
// O si es recurring:
description: 'Portafolio completo + revisions mensuales',
```

**Razón:** En fintech, la estructura de pricing impacta directamente la conversión. Si es one-time, destacarlo genera urgencia. Si incluye mantenimiento, detallarlo.

---

## ISSUE 7 — FAQ "¿Cuánto dinero necesito?" framing negativo

**Ubicación:** FAQ item (~línea 150)
**Código actual:**
```dart
_AuthItem(
  question: '¿Cuánto dinero necesito?',
  answer: 'El mínimo recomendado es \$3,000 para comenzar.',
),
```

**Problema:** El framing "mínimo recomendado" pone el foco en门槛 (threshold) y no en el valor. Además, si alguien tiene menos de \$3,000, ¿no puede usar el servicio?

**Recomendación:**
```dart
_AuthItem(
  question: '¿Cuánto capital necesito para comenzar?',
  answer: 'Recomendamos partir de \$3,000 para diversificar adecuadamente. Sesiones menores disponibles para planificación.',
),
```

**Razón:** "Partir de" es menos definitivo que "mínimo". Además, ofrecer opción para personas con menor capital (la sesión de \$20) aumenta el funnel.

---

## ISSUE 8 — Falta CTA claro en Hero

**Ubicación:** Hero section
**Código actual:** No hay CTA button en el hero. Solo hay un share icon en el app bar y "vía Telegram" como texto.

**Problema:** Un usuario nuevo que llega a la landing no sabe qué hacer next. ¿Click? ¿Escribir? ¿Registrarse? No hay ninguna acción clara que capturar.

**Recomendación:**
Agregar un CTA button después de "vía Telegram":
```dart
ElevatedButton(
  onPressed: () => _contactViaTelegram(),
  style: ElevatedButton.styleFrom(
    backgroundColor: AppTheme.secondary,
    foregroundColor: Colors.white,
  ),
  child: const Text('Comenzar ahora'),
),
```

**Razón:** Cada landing necesita un primary CTA above the fold. El share icon es secondary. El hero actual desperdicia la mejor posición de la página.

---

## ISSUE 9 — Contracción "Escríbeme" inconsistente con tono premium

**Ubicación:** FAQ answer
**Código actual:**
```dart
answer: 'Escríbeme por Telegram y agendamos tu primera asesoría.',
```

**Problema:** "Escríbeme" es 1ª persona informal. Si el brand busca posicionarse como "experts" y "coaching premium", el copy debe ser consistente. "Escríbeme" suena a friend asking friend, no a professional service.

**Recomendación:**
```dart
answer: 'Escríbenos por Telegram y agenda tu primera asesoría sin costo.',
```

**Razón:** "Escríbenos" (plural) refuerza que hay un equipo. "sin costo" si aplica (verificar si la primer asesoría es gratuita). "agenda" es más action-oriented que "agendamos".

---

## ISSUE 10 — Share URL tiene trailing slash innecesario

**Ubicación:** Share action
**Código actual:**
```dart
'VERTIX - Coaching de Inversión vía Telegram\nhttps://vertix-website.vercel.app',
```

**Problema:** URL con trailing slash puede generar redirect innecesario. Además, el copy dice "vía Telegram" pero no dice cómo empezar.

**Recomendación:**
```dart
'VERTIX - Coaching de Inversión\nhttps://vertix-website.vercel.app\nEscríbenos: @TuUsuarioTelegram',
```

**Razón:** Incluir el handle de Telegram hace el share actionable. El usuario que recibe el mensaje puede clickear directamente.

---

## PRIORIZACIÓN

| Priority | Issue | Impact | Effort |
|----------|-------|--------|--------|
| 🔴 Alta | #8 Falta CTA en Hero | Conversión | Low |
| 🔴 Alta | #3 Simulador título | Branding | Low |
| 🟡 Media | #5 Plan Entrada | Claridad | Low |
| 🟡 Media | #7 FAQ framing mínimo | UX | Low |
| 🟡 Media | #4 Portfolio recomendaciones | Claridad | Low |
| 🟢 Baja | #1, #2 Trust bar labels | Credibilidad | Low |
| 🟢 Baja | #6 Plan Fundación pricing | Confusión | Low |
| 🟢 Baja | #9 Escríbeme tono | Brand | Low |
| 🟢 Baja | #10 Share URL | Polish | Low |

---

## RECOMENDACIÓN GENERAL

La app tiene buena estructura visual pero el copy necesita un **review semántico completo**. Cada sección debería responder a la pregunta implícita del usuario:

1. **Hero** → ¿Qué es esto? → ✅ Claro
2. **Trust Bar** → ¿Puedo confiar? → ⚠️ Números ambiguous
3. **Features** → ¿Qué gano? → ⚠️ Descripciones vagas
4. **Pricing** → ¿Cuánto cuesta? → ⚠️ Sin claridad de modelo
5. **FAQ** → ¿Tengo dudas? → ⚠️ Framing reactivo

**Next step sugerido:** Iteración 3 debería incluir un audit completo de todas las screens con un checklist de copy consistente: tono, voz, jerga financiera correcta, y claridad de CTAs.