# REVIEW ITERACIÓN 3 — UX / COPY
**Archivos revisados:** `lib/screens/home_screen.dart`, `plans_screen.dart`, `profiles_screen.dart`, `contact_screen.dart`, `simulador_screen.dart`, `simulador_result_screen.dart`
**Fecha:** 2026-03-30
**Reviewer:** UX Writer Senior (15+ años fintech)

---

## RESUMEN EJECUTIVO

Iteración 2 resolvió los issues más críticos (Trust Bar, CTA Hero, FAQ framing, simulador determinístico). Pero persisten **9 issues de copy/UX** que erosionan conversión, credibilidad y consistencia de marca. Ninguno es bloqueante para запуска, pero el conjunto proyecta una imagen de app sin terminar.

---

## ISSUE 1 — CTA Hero: Botón sin `onPressed`

**Ubicación:** `home_screen.dart` — Hero section (~línea 83)
**Código actual:**
```dart
Container(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  decoration: BoxDecoration(
    color: AppTheme.secondary,
    borderRadius: BorderRadius.circular(8),
  ),
  child: const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.send, color: AppTheme.primary, size: 16),
      SizedBox(width: 6),
      Text(
        'Hablar por Telegram',
        style: TextStyle(color: AppTheme.primary, fontSize: 13, fontWeight: FontWeight.w600),
      ),
    ],
  ),
),
```

**Problema:** El botón de Telegram en el Hero **no tiene `onPressed`**. Es un container clickeable sin callback. El usuario toca el botón y no pasa nada. Conversión: 0%.

**Recomendación:**
```dart
InkWell(
  onTap: () => _contactViaTelegram(context),
  borderRadius: BorderRadius.circular(8),
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    decoration: BoxDecoration(
      color: AppTheme.secondary,
      borderRadius: BorderRadius.circular(8),
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.send, color: AppTheme.primary, size: 16),
        SizedBox(width: 6),
        Text(
          'Hablar por Telegram',
          style: TextStyle(color: AppTheme.primary, fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ],
    ),
  ),
),
```

**Razón:** El Hero CTA es la mejor posición de conversión en toda la landing. Sin callback, el botón es decoración.

---

## ISSUE 2 — Trust Bar: "\$2M+ Asesorados" sigue siendo ambiguo

**Ubicación:** `home_screen.dart` — Trust Bar (~línea 101)
**Código actual:**
```dart
_TrustItem(number: '\$2M+', label: 'asesorados'),
```

**Problema:** La iteración 2 cambió "Asesorados" a minúscula, pero el problema sigue intacto: "$2M+ asesorados" es semanticamente confuso. Si el número es dinero (AUM), el label "asesorados" sugiere personas. Si son personas, ¿cómo 50+ personas manejan $2M+?

**Recomendación (opción A — AUM):**
```dart
_TrustItem(number: '\$2M+', label: 'AUM'),
```

**Recomendación (opción B — si son portafolios):**
```dart
_TrustItem(number: '\$2M+', label: 'asesorados'),
// Cambiar el de 50+ a:
_TrustItem(number: '50+', label: 'clientes'),
```

**Razón:** No se puede tener $2M+ de dinero Y 50+ personas bajo el mismo label "asesorados". Son métricas incompatibles. Hay que decidir si la Trust Bar mide personas (clientes/asesorados) o capital (AUM/asesorado) y ser consistente.

---

## ISSUE 3 — Feature Card "Mi Portfolio": "orientaciones" es ruido

**Ubicación:** `home_screen.dart` — Feature Cards (~línea 119)
**Código actual:**
```dart
_FeatureCard(
  icon: Icons.dashboard,
  title: 'Mi Portfolio',
  subtitle: 'Seguimiento de tu portafolio y orientaciones',
  ...
),
```

**Problema:** "Orientaciones" es una palabra vacía. ¿Qué orientación? ¿De qué tipo? No dice nada que el usuario no sepa ya. Además, "orientaciones" suena a burocracia ("recién orientación").

**Recomendación:**
```dart
_FeatureCard(
  icon: Icons.dashboard,
  title: 'Mi Portfolio',
  subtitle: 'Seguimiento de portafolio y alertas de rebalanceo',
  ...
),
```

**Razón:** "Alertas de rebalanceo" es específico, accionable y representa valor real. Es el tipo de feature que diferencia Vertix de una hoja de cálculo.

---

## ISSUE 4 — Feature Card "Academia": "gratuitas" necesita validación

**Ubicación:** `home_screen.dart` — Feature Cards (~línea 127)
**Código actual:**
```dart
_FeatureCard(
  icon: Icons.school,
  title: 'Academia',
  subtitle: 'Aprende a invertir paso a paso con lecciones gratuitas',
  ...
),
```

**Problema:** El claim "lecciones gratuitas" es fuerte. Si la Academia tiene contenido de pago o contenido mixto, esto genera una expectativa que defraudará al usuario y provocará churn. Hay que verificar si el contenido es 100% free o no.

**Recomendación:**
Si es 100% free:
```dart
subtitle: 'Aprende a invertir paso a paso — contenido gratuito',
```

Si tiene contenido mixto:
```dart
subtitle: 'Aprende a invertir paso a paso con lecciones introductorias',
```

**Razón:** La expectativa de "gratis" es sticky. Si el usuario entra pensando que todo es free y luego encuentra paywalls, la conversión se resiente.

---

## ISSUE 5 — Plans: Disclaimers inconsistentes

**Ubicación:** `plans_screen.dart` (~línea 108) y `profiles_screen.dart` (~línea 71)
**Código actual (plans):**
```dart
'Coaching educativo. No soy asesor financiero registrado.',
```
**Código actual (profiles):**
```dart
'Los retornos son estimaciones basadas en исторические datos...'
```

**Problema 1:** "No soy asesor financiero registrado" en primera persona ("soy") es apropiado para el contexto de coaching personal pero sería mejor "No somos asesores financieros registrados" si hay más de una persona detrás del servicio.

**Problema 2:** La disclaimer de Profiles tiene texto en cirílico: "исторические" (pronunciado "istoricheskie", del ruso "исторический" = histórico). Esto es un bug de codificación que hace que la disclaimer pierda toda credibilidad. Parece que el texto fue pegado de una fuente con encoding incorrecto.

**Recomendación (profiles):**
```dart
'Los retornos son estimaciones basadas en datos históricos. No garantizan rendimientos futuros. Invertir implica riesgo de pérdida.',
```

**Razón:** Un disclaimer legal con caracteres incorrectos le dice al usuario "esta app no fue revisada por nadie". Es la impresión opuesta a credibilidad.

---

## ISSUE 6 — Contact Screen: Email placeholder

**Ubicación:** `contact_screen.dart` (~línea 127)
**Código actual:**
```dart
void _openEmail() async {
  final uri = Uri.parse('mailto:vertix@example.com?subject=Consulta%20VERTIX');
```

**Problema:** `vertix@example.com` es un email placeholder. Si el usuario toca "Email" esperando resolver una duda y el compose se abre con un email inventado, la experiencia es失望ante (y potencialmente envía un email a una bandeja que no existe).

**Recomendación — opción A (si hay email real):**
```dart
final uri = Uri.parse('mailto:contacto@vertix.app?subject=Consulta%20VERTIX');
```

**Opción B (si no hay email y el canal es solo Telegram):**
Eliminar el botón de Email de Contact y dejar solo Telegram. Un canal sin respuesta es peor que ningún canal.

**Razón:** Canales de contacto muertos destruyen confianza. Si el email no existe, no debe aparecer.

---

## ISSUE 7 — Simulador Result: "Simulación de perdido" — framing incorrecto

**Ubicación:** `simulador_result_screen.dart` (~línea 127)
**Código actual:**
```dart
Text(
  esPositivo
      ? 'Simulación de retorno'
      : 'Simulación de perdido',
  ...
),
```

**Problema:** "Simulación de perdido" no es español. Lo correcto sería "Simulación de pérdida" (con tilde y en singular). Además, el concepto mismo de "pérdida" en un simulador de inversión es吓人了 (alarmante) para un usuario no sofisticado. ¿El simulador predice cuándo voy a perder plata?

**Recomendación:**
```dart
Text(
  esPositivo
      ? 'Ganancia proyectada'
      : 'Pérdida proyectada',
  ...
),
```

**Razón:** "Proyectada" enfatiza que es una simulación, no un hecho. Y "Ganancia proyectada" / "Pérdida proyectada" es más neutro que "Simulación de retorno".

---

## ISSUE 8 — Simulador: Framing retroactivo

**Ubicación:** `simulador_screen.dart` — Preview Card (~línea 206) y `simulador_result_screen.dart`
**Código actual:**
```dart
'Si hubieras invertido ${SimuladorService.formatearMonto(monto)} hace $periodo ${periodo == 1 ? 'año' : 'años'} en el perfil ${perfil.nombre}...',
```

**Problema:** "Si hubieras invertido... hace X años" es un framing retrospectivo que suena a reproche ("deberías haber invertido antes"). Para un funnel de adquisición, esto es contraproducente: le dice al usuario que se perdió algo, en lugar de proyectar lo que puede ganar.

**Recomendación:**
```dart
'Proyección: ${SimuladorService.formatearMonto(monto)} invertidos hoy en perfil ${perfil.nombre} durante $periodo ${periodo == 1 ? 'año' : 'años'}',
```

**En resultado:**
```dart
'📈 Monto invertido: ${SimuladorService.formatearMonto(monto)}'
'📅 Período: $periodo ${periodo == 1 ? 'año' : 'años'}'
'🏦 Perfil: ${perfil.nombre}'
```

**Razón:** Fintech serio no te dice "cuánto habrías ganado". Te dice "cuánto podrías ganar". El cambio de "si hubieras" a "podrías" cambia la emoción de la pantalla de Ergebnis de shame a empowerment.

---

## ISSUE 9 — Contact Screen: Mezcla de registros (voseo/tuteo/informal)

**Ubicación:** `contact_screen.dart` y en general a través de toda la app
**Código actual:**
- Hero: "Hablar por Telegram" (tuteo, neutral)
- FAQ: "Escríbeme por Telegram y agendamos" (voseo + 1ra persona plural)
- Contact: "Escríbeme por Telegram" (voseo/informal)
- Plans: "Elegí el plan que mejor se adapte a vos" (voseo)
- Profiles: "Encontrá el perfil que va con vos" (voseo)

**Problema:** La app mezcla voseo (Argentina/Uruguay) y tuteo (estándar latino). Dado que el público objetivo parece ser latino en general, el voseo puede alienar a usuarios de México, Colombia, España, etc. Además, "Escríbeme" (voseo) contrasta con "Elegí" (voseo argentino) en la misma pantalla.

**Recomendación general:** Adoptar tuteo universal en toda la app. Es el denominador común más amplio para Latam:
- "Escríbeme" → "Escríbeme" ✅ (funciona en ambas)
- "Escríbeme por Telegram" (tuteo)
- "agendamos" → "agendamos" ✅ (plural, neutro)
- "Encontrá" → "Encuentra"
- "Elegí" → "Elige"

**Recomendación específica (contact_screen.dart):**
```dart
// "Escríbeme" está bien (funciona en tuteo y voseo)
// Pero cambiar:
'Elegí un plan' → 'Elige un plan'
// Y en la copy compartir:
'Compartir con amigos' → 'Compartir con amigos' ✅
```

**Razón:** En una app fintech, consistencia de voz > preferencia regional. Tuteo es más neutral pan-regional.

---

## PRIORIZACIÓN

| Priority | Issue | Impact | Effort | Status |
|----------|-------|--------|--------|--------|
| 🔴 Alta | #1 CTA Hero sin `onPressed` | Conversión = 0% | 5 min | Bug |
| 🔴 Alta | #5 Disclaimer cirílico | Credibilidad zero | 2 min | Bug |
| 🔴 Alta | #6 Email placeholder | Confianza | 2 min | Bug |
| 🟡 Media | #2 Trust Bar semántica | Confusión | 5 min | Copy |
| 🟡 Media | #7 "Simulación de perdido" | Linguística | 5 min | Copy |
| 🟡 Media | #9 Mezcla voseo/tuteo | Marca | 15 min | Copy |
| 🟢 Baja | #3 "orientaciones" | Clarity | 5 min | Copy |
| 🟢 Baja | #4 "gratuitas" necesita verificar | Expectativas | 5 min | Copy |
| 🟢 Baja | #8 Framing retroactivo | Emoción | 10 min | Copy |

---

## RECOMENDACIÓN GENERAL

Los bugs (#1, #5, #6) son de prioridad inmediata. Son errores de calidad que comunican "esta app no está terminada". El resto son copy issues que afectan marca y conversión a mediano plazo.

La app tiene una estructura sólida y un concepto claro. Con estos fixes, estaría lista para un soft launch con confianza.

**Próximo paso sugerido:** Iteración 4 — revisar los flows de onboarding (¿qué pasa después de que el usuario toca Telegram?) y validar que el claim "lecciones gratuitas" en Academia sea real.

---

## CHECKLIST DE CONSISTENCIA (para próximas iteraciones)

- [ ] ¿Todos los CTAs tienen `onPressed`?
- [ ] ¿Todos los emails/teléfonos son reales?
- [ ] ¿El tono es consistente (tuteo vs voseo)?
- [ ] ¿No hay caracteres no latinos en el copy?
- [ ] ¿Los claims ("gratuito", "sin compromiso") son verificables?
- [ ] ¿Las métricas en Trust Bar son consistentes entre sí (personas vs dinero)?
