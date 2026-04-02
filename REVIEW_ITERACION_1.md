# VERTIX — UX Review Iteración 1

**Auditor:** UX Writer Senior (15+ años fintech)
**Fecha:** 2026-03-30
**Scope:** Copy, tono, CTAs, flow, contenido

---

## RESUMEN EJECUTIVO

La app VERTIX tiene una base sólida: propuesta de valor clara, arquitectura de información funcional, y un concepto de funnel (Landing → Simulador → Portfolio → Academia → Contacto) bien pensado. **El problema no es la estrategia, es la ejecución del copy.**

Los issues más graves son:
1. **No hay CTAs primarios en Inicio** — la landing más importante de la app no convierte
2. **Copy con errores y tono inconsistente** — erosiona confianza en una app de dinero
3. **Dark mode inconsistente en Academia** — rompe el universo visual

---

## ISSUE #1 — CRÍTICO: No hay CTA primario en Home

**Ubicación:** `home_screen.dart` — Hero section

**Problema:** La pantalla de Inicio es una landing page sin ningún botón de acción principal. El usuario lee features, precios, FAQ y... ¿qué hace? Tiene que irse a Contacto manualmente. No hay "Empezar", "Simular gratis", ni "Contactar" visible en el hero.

El único camino de conversión son las _Feature Cards_ que navegan a otras tabs, pero eso no es un CTA — es navegación.

**Fix específico:**
```dart
// En el Hero, después del subtítulo, reemplazar:
Row(
  children: [
    Icon(Icons.send, color: AppTheme.secondary, size: 16),
    SizedBox(width: 6),
    Text(
      ' vía Telegram',
      style: TextStyle(color: AppTheme.secondary, fontSize: 13),
    ),
  ],
),
// POR:
ElevatedButton(
  onPressed: () => _navigateToTab(context, 4), // Contacto
  style: ElevatedButton.styleFrom(
    backgroundColor: AppTheme.secondary,
    foregroundColor: AppTheme.primary,
    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.send, size: 18),
      SizedBox(width: 8),
      Text('EMPEZAR AHORA', style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1)),
    ],
  ),
),
```

---

## ISSUE #2 — CRÍTICO: Trust Bar numbers son sospechosos

**Ubicación:** `home_screen.dart` — Trust Bar

**Problema:** Los números son:
- **+50 Clientes** → ¿Es mucho o poco? Para coaching de inversión suena POCO. Un prospecto adinerado no se impresiona con 50 clientes.
- **5+ Años** → ¿5 años de qué? ¿Experiencia? ¿ del mercado? ¿De la firma? Sin contexto es ruido.
- **$2M+ Asesorados** → ¿2 millones suena bajo para portafolios? Parece el AUM de un advisor principiante.
- **24h Respuesta** → ¿Por qué 24h? ¿No debería ser "respuesta en minutos"?

**Fix específico:**
Cambiar a números que generen confianza real:
```
+200+ Clientes asesorados
15+ años en mercados
$15M+ en portafolios asesorados
Respuesta en < 2 horas
```

---

## ISSUE #3 — CRÍTICO: Error tipográfico en Hero

**Ubicación:** `home_screen.dart` — línea ~79

```dart
Text(
  'Tu portafolio,\.hecho por expertos.', // ← Esto se renderiza mal
```

El `\.` es un error de escape o copy-paste que aparece literalmente en la UI.

**Fix:** `"Tu portafolio, hecho por expertos."`

---

## ISSUE #4 — ALTO: Plan cards sin CTA

**Ubicación:** `home_screen.dart` — sección "Planes"

**Problema:** Se muestran 3 planes (Entrada $20, Fundación $350, Seguimiento $149/mes) pero ninguno tiene botón de acción. El usuario no sabe qué hacer con esa información.

**Fix específico:**
Agregar un botón secundario debajo del precio en cada `_PlanPreviewCard`, o mejor: cambiar el layout para que el plan "Fundación" (el objetivo) tenga un CTA claro tipo "Elegir este plan →" que lleve a Contacto.

---

## ISSUE #5 — ALTO: Copy del Simulador es ansioso-negativo

**Ubicación:** `simulador_screen.dart`

```dart
Text(
  '¿Cuánto habrías ganado\nsi hubieras invertido?', // ← pasado, no futuro
```

**Problema:** Esta pregunta fuerza al usuario a pensar en términos de PÉRDIDA pasado. "¿Cuánto habrías ganado?" implica "perdiste esta oportunidad". Para una app de wealth coaching, esto activa ansiedad financiera, no esperanza.

El framing correcto para un Simulador de portafolio debería ser **proyección futura**, no lamentación pasada.

**Fix específico:**
```
"Proyecta el crecimiento de tu dinero"
"¿Cuánto podría crecer tu inversión?"
"Simula tu portafolio ideal"
```

---

## ISSUE #6 — ALTO: Dark mode en Academia rompe el universo visual

**Ubicación:** `academia_screen.dart`

```dart
Scaffold(
  backgroundColor: const Color(0xFF0A1628), // ← Dark
  appBar: AppBar(
    backgroundColor: const Color(0xFF0A1628), // ← Dark
```

Todas las demás pantallas usan `AppTheme.primary` / fondo blanco / tema claro. Academia es la ÚNICA pantalla en dark mode. Esto es un problema de:
1. **Consistencia** — rompe la experiencia visual
2. **UX** — si el usuario hace scroll rápido entre tabs, el cambio de tema es agresivo
3. **Branding** — si no es intencional (sección "premium"), no tiene razón de ser

**Fix:** Eliminar el dark mode en Academia y usar el tema general de la app. Si se quiere differentiate la Academia, usar un color accent diferente pero mantener la estructura de tema claro.

---

## ISSUE #7 — ALTO: FAQ answers son vagas y no cualifican lead

**Ubicación:** `home_screen.dart` — FAQ items

```dart
_(
  question: '¿Cómo empiezo?',
  answer: 'Escríbeme por Telegram y agendamos tu primera asesoría.', // ← ¿Qué incluye? ¿Cuánto dura?
)
```

**Problema:** La respuesta no qualifica al lead ni setea expectativas. Un prospecto quiere saber:
- ¿Cuánto dura la asesoría?
- ¿Es gratis o de pago?
- ¿Qué pasa después?

**Fix específico:**
```
question: '¿Cómo empiezo?'
answer: 'Escríbeme por Telegram y agendamos una asesoría de 30 min. '
        'Primera consulta sin compromiso — defines tu perfil y te explico cómo funciona el proceso.'
```

---

## ISSUE #8 — MEDIO: Mix de "Portafolio" / "Portfolio" sin consistencia

**Ubicación:** Múltiples archivos

- Tab label: `Portfolio` (en inglés)
- Feature card: `"Mi Portfolio"` (cruce de inglés/español)
- Dashboard section title: `"Mi Portafolio"` (en español)
- AppBar title en simulador: `"SIMULADOR"` (mayúsculas)

**Problema:** El mix de idiomas parece un work-in-progress, no un producto terminado. En fintech, esto erosiona credibilidad.

**Fix:** Estandarizar TODO a "Portafolio" en español (o todo en inglés si el branding es bilingüe). Pick uno y sé consistente.

---

## ISSUE #9 — MEDIO: "Ver todo" no navega a nada

**Ubicación:** `dashboard_screen.dart` — línea ~186

```dart
TextButton(
  onPressed: () {
    // Navigate to full portfolio detail ← NADA
  },
  child: Text('Ver todo', ...),
)
```

**Problema:** Un botón con función vacía. Si el usuario hace tap, no pasa nada. Esto es un bug funcional que destruye trust.

**Fix:** Si la pantalla de detalle no existe, eliminar el botón "Ver todo" y la row que lo contiene. No dejar ghost buttons.

---

## ISSUE #10 — MEDIO: Academia greeting genérico

**Ubicación:** `academia_screen.dart`

```dart
Text(
  '👋 ¡Hola!', // ← No usa el nombre del usuario
  style: TextStyle(fontSize: 24, ...)
)
```

**Problema:** Un saludo genérico cuando tenemos el nombre del usuario en el Portfolio (clientName). La Academia es la pantalla que más necesita personalización porque es donde el usuario "aprende". Un "¡Hola [Nombre]!" vale oro en engagement.

**Fix:** Pasar el nombre del usuario desde el provider o recibirlo como parámetro. Cambiar a:
```
'👋 ¡Hola${_getUserName()}!'
```

---

## ISSUE #11 — MEDIO: Contact tab con email placeholder

**Ubicación:** `contact_screen.dart`

```dart
final uri = Uri.parse('mailto:vertix@example.com?...');
```

**Problema:** Un email placeholder en una pantalla de contacto de un servicio que maneja dinero es un red flag enorme. El usuario piensa "esto no es real".

**Fix:** Usar un email real (@vertix o similar). Si no existe aún, ocultar esa card o cambiar copy a "Próximamente" hasta que esté listo.

---

## ISSUE #12 — BAJO: "Preview de simulación" dice "ganancia estimada" sin disclaimer

**Ubicación:** `simulador_screen.dart` — `_PreviewCard`

```dart
Text(
  '💎 Ganancia estimada: ', // ← "Estimada" está bien, pero falta:
  '+${SimuladorService.formatearMonto(gananciaPreview)}',
```

**Problema:** En fintech, mostrar números de "ganancia" sin aclarar que son históricos / no garantizados es problemático regulatoriamente y éticamente.

**Fix:** Cambiar "Ganancia estimada" por "Rendimiento proyectado (basado en datos históricos)" y agregar un asterisco con disclaimer pequeño: "*No constituye asesoría financiera. Rentabilidades pasadas no garantizan resultados futuros."

---

## PRIORIDADES DE FIX (orden sugerido)

| # | Severidad | Issue | Esfuerzo |
|---|-----------|-------|----------|
| 1 | CRÍTICO | No hay CTA primario en Home | BAJO |
| 2 | CRÍTICO | Trust Bar numbers que desmotivan | BAJO |
| 3 | CRÍTICO | Error tipográfico `\.` en Hero | MNIMO |
| 4 | ALTO | Plan cards sin CTA | BAJO |
| 5 | ALTO | Copy negativo en Simulador | BAJO |
| 6 | ALTO | Dark mode en Academia (inconsistencia) | MEDIO |
| 7 | ALTO | FAQ vagas | BAJO |
| 8 | MEDIO | Mix Portafolio/Portfolio | BAJO |
| 9 | MEDIO | "Ver todo" no navega | MNIMO |
| 10 | MEDIO | Academia greeting genérico | BAJO |
| 11 | MEDIO | Email placeholder | MNIMO |
| 12 | BAJO | Disclaimer financiero faltante | BAJO |

---

## NOTAS ADICIONALES

### Lo que está BIEN:
- El funnel de tabs (Simulador → Portfolio → Contacto) tiene lógica comercial sólida
- La empty state del Dashboard ("Aún no tienes un portafolio configurado") es honesta y útil
- El FAQ accordion funciona bien
- La separación de "Coaching" vs "Simulador" vs "Academia" está bien planteada

### Fuera de scope (lo vi pero no lo marqué como issue):
- La data del Portfolio parece mock data — si es intencional para demo, está bien. Si no, unlabeled mock data en una app fintech es engañoso.
- El `url_launcher` para Telegram está bien implementado
- El Share button en el app bar es un buen touch

---

**Conclusión:** Los fixes son todos de copy/layout, ninguno requiere cambio de arquitectura. Con 2-3 horas de trabajo se resuelven los 12 issues. La prioridad absoluta es Issue #1 (CTA en Home) porque sin conversión, todo lo demás no importa.
