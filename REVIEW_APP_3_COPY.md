# VERTIX — COPY & CONTENT REVIEW
**Fecha:** 2026-03-30
**Reviewer:** Copywriter & Content Strategist (15+ años fintech)
**Scope:** 5 tabs — Inicio, Simulador, Portfolio, Academia, Contacto

---

## RESUMEN EJECUTIVO

VERTIX tiene una base sólida: el proposition value "Tu portafolio, hecho por expertos" y "Sin adivinar, sin confusión" son líneas fuertes que comunican claridad y expertise. El tono general es accesible y directo, lo cual funciona bien para el target.

Sin embargo, encontré **inconsistencias de tono, errores gramaticales, CTAs genéricos, y varios espacios de microcopy que están sub-aprovechados**. El problema más grave no es técnico — es de **confianza**: un error gramatical en la pantalla del simulador (el hero section) puede hacer que un usuario dude de la seriedad del servicio.

---

## TOP 5 ISSUES DE COPY

### 🔴 ISSUE #1 — Simulador: Headline con error gramatical
**Ubicación:** `simulador_screen.dart` — hero headline

**Copy actual:**
```
"¿Cuánto podrías ganado si inviertes?"
```

**Problema:** "podrías ganado" es gramaticalmente incorrecto. Debería ser "podrías **haber ganado**" (condicional compuesto). Un usuario que busca un coach financiero profesional notará esto. Es la **primera impresión** de la sección más importante de la app.

**Copy alternativo:**
```
"¿Cuánto podrías haber ganado\nsi hubieras invertido antes?"
```
*(Forward-looking:)*
```
"¿Cuánto podría crecer tu dinero?"
```

---

### 🔴 ISSUE #2 — Inconsistencia de tratamiento (tú vs. vos)
**Ubicación:** Plans screen, Contact screen

**Copy actual:**
- Plans: `"Elegí el plan que mejor se adapte a vos"` (voseo)
- Contact: `"Empezá tu camino hacia la libertad financiera"` (voseo)
- Todo lo demás: `"tu"`, `"te"`, `"tu portafolio"` (tuteo)

**Problema:** Mezclar "tú" y "vos" rompe la voz unificada. Si el coach se comunica en tuteo (que es lo que predomina), voseo suena extraño y viceversa. Además, "vos" es más regional/argentino y limita el alcance geográfico de la app.

**Copy alternativo (estándar tuteo):**
```
"Elegí el plan que mejor se adapte a ti"
"Empezá tu camino → Comienza tu camino..."
```

---

### 🟡 ISSUE #3 — CTA del Simulador genérico y sin urgencia
**Ubicación:** `simulador_screen.dart` — botón principal

**Copy actual:**
```
"SIMULAR PORTAFOLIO"
```

**Problema:** "Simular portafolio" no le dice al usuario **qué va a obtener**. Es un botón funcional, no un botón persuasivo. No hay sensación de "momento" o de valor.

**Copy alternativo:**
```
"VER CUÁNTO PODRÍAS GANAR"
"MOSTRARME MI SIMULACIÓN"
"CALCULAR MI POTENCIAL"
```

---

### 🟡 ISSUE #4 — Empty state del Portfolio débil
**Ubicación:** `dashboard_screen.dart` — `_buildEmptyState()`

**Copy actual:**
```
"Bienvenido a tu Dashboard"
"Aún no tienes un portafolio configurado. Tu coach lo preparará pronto."
```

**Problema:** Decir "Tu coach lo preparará pronto" genera incertidumbre: ¿cuánto es "pronto"? El empty state debería ser una **conversión disfrazada**, no un holding pattern. Además, "Dashboard" en el título de un coach de inversión suena técnico y frío.

**Copy alternativo:**
```
"Tu portafolio está en camino"
"Tu coach está preparando tu estrategia personalizada.
 Mientras tanto, explora el simulador →"
```

---

### 🟡 ISSUE #5 — Trust bar incompleto
**Ubicación:** `home_screen.dart` — `_TrustItem` (línea 4)

**Copy actual:**
```
_TrustItem(number: '24h', label: 'respuesta'),
```

**Problema:** "24h respuesta" es ambiguo. ¿24 horas de qué? ¿Respuesta en 24 horas o disponibilidad 24 horas? Además, la barra de confianza usa "asesorado" como sustantivo (incorrecto: asesorado es participio, debería ser "asesorados" como adjetivo, o mejor: "personas asesoradas").

**Copy alternativo:**
```
_TrustItem(number: '24/7', label: 'soporte'),
// o
_TrustItem(number: '<24h', label: 'tiempo de respuesta'),
```

---

## COPY ALTERNATIVO POR ISSUE

### Issue #1 — Headline Simulador
```dart
// ANTES
'¿Cuánto podrías ganado\nsi inviertes?'

// DESPUÉS (opción dramática/retroalimentación)
'¿Cuánto podrías haber ganado\nsi hubieras invertido hace {years}?'

// DESPUÉS (opción aspiracional/futuro)
'Proyecta el crecimiento de tu dinero'
```

### Issue #2 — Consistencia tú/vos
```dart
// ANTES (plans_screen.dart)
'Elegí el plan que mejor se adapte a vos'

// DESPUÉS
'Elegí el plan que mejor se adapte a ti'
'Comenzá' → 'Comienza'
```

### Issue #3 — CTA Simulador
```dart
// ANTES
'SIMULAR PORTAFOLIO'

// DESPUÉS
'VER MI SIMULACIÓN'
'CALCULAR MI POTENCIAL DE GANANCIA'
```

### Issue #4 — Empty State Portfolio
```dart
// ANTES
'Bienvenido a tu Dashboard'
'Aún no tienes un portafolio configurado. Tu coach lo preparará pronto.'

// DESPUÉS
'Tu estrategia está siendo construida'
'Ya casi tienes tu portafolio personalizado listo.
 Mientras tanto, explora el simulador →'
```

### Issue #5 — Trust Bar
```dart
// ANTES
_TrustItem(number: '24h', label: 'respuesta'),
_TrustItem(number: '5+', label: 'años'),

// DESPUÉS
_TrustItem(number: '<24h', label: 'respuesta garantizada'),
_TrustItem(number: '5+', label: 'años de experiencia'),
```

---

## TONALIDAD — RECOMENDACIONES

### Tono actual vs. Recomendado

| Dimensión | Actual | Recomendado |
|-----------|--------|-------------|
| **Voz** | Profesional con calidez | Experto que habla como amigo (no doctor) |
| **Tratamiento** | Mezclado (tú/vos) | Unificado: **tú** |
| **CTAs** | Funcionales | Orientados a **beneficio/acción** |
| **Títulos de sección** | Descriptivos | **Provocadores + descriptivos** |
| **Error messages** | Técnicos | **Humanos + accionables** |

### Principios de Tono para VERTIX

1. **Habla como un mentor, no como un banco.** "Tu portafolio" > "Su Cartera de Inversión". Tú, nunca "usted" (demasiado formal).

2. **Los números hablan solos.** Usa datos reales en la trust bar: "5 años", "$2M asesorados" está bien, pero "¿Cuántos portfolios hemos construido?" sería mejor copy que una stat genérica.

3. **Los CTAs deben responder "¿Y qué gano yo?"** No "Simular", sino "Ver cuánto podrías haber ganado".

4. **Error states = oportunidad de retener.** "No pudimos cargar tu portafolio" → "Algo salió mal con tu conexión. Revisa tu internet y reintenta."

5. **El disclaimer legal no debe romper la magia.** Los disclaimers son necesarios pero no tienen que ser fríos. "⚠️ Los resultados son simulaciones históricas y no garantizan rendimientos futuros" → "📊 Esto es educación financiera, no bola de cristal."

---

## NUEVAS FUNCIONALIDADES DE CONTENIDO SUGERIDAS

### 1. **Onboarding de 3 slides** (antes del primer uso del simulador)
Cada vez que un usuario toca el Simulador por primera vez:
- Slide 1: "Esto no es magia. Es matemática." (explicación simple de cómo funciona)
- Slide 2: "Tus datos son tuyos." (privacidad)
- Slide 3: "¿Listo para ver tu potencial?" → CTA al simulador

### 2. **Empty states dinámicos** para Portfolio
- Si no hay posiciones: CTA al simulador + "Crea tu primera simulación"
- Si ya simuló pero no tiene coach: "Tu portafolio se construye aquí →"

### 3. **Microcopy de celebración**
Cuando el usuario completa una lección en Academia:
- Snackbar actual: "+15 XP" ✅
- **Falta:** feedback de "Lección X de Y completada" con opción de continuar inmediatamente

### 4. **"Tip del día" en Home**
Un widget recurrente en Home que rota tips del coach:
- "La regla 80/20 también aplica a inversiones: el 80% de tu retorno viene del 20% de tus decisiones."
- Esto posiciona al coach como referente y da contenido recurrente sin esfuerzo.

### 5. **Notifications copy más humano**
Las notificaciones push (si existen) deben evitar:
```
❌ "Tu portafolio se actualizó"
✅ "📈 Tu portafolio subió 2.3% esta semana. Aquí está el resumen."
```

### 6. **Retry copy para errores de red**
```dart
// ANTES
'No pudimos cargar tu portafolio. Intenta de nuevo en unos minutos.'

// DESPUÉS
'Tu conexión está ocupada. Intenta en unos segundos
 y mientras tanto, explora el simulador →'
```

### 7. **Comparativas en resultados del Simulador (más copy)**
Agregar contexto a las comparativas:
```
"vs Inflación USD" → "vs Inflación USD (+3.2% anual)"
"vs Cuenta ahorro" → "vs Cuenta bancaria promedio (+4.1% anual)"
```

### 8. **Plan cards con "Best for"标签**
No solo features — decir para quién es cada plan:
```
Fundación: $350 → "Para quien empieza y quiere hacerlo bien"
Seguimiento: $149/mes → "Para quien ya invierte y quiere optimización"
Performance: 0%+15% → "Para quienes ya tienen +$50K y quieren gestión activa"
```

---

## OBSERVACIONES ADICIONALES

### Lo que está BIEN ✅
- **"Sin adivinar, sin confusión"** — excelso tagline, dice exactamente qué resuelve
- **Tip de Mauri** en lecciones — branding personal fuerte, diferencia la app de cualquier curso genérico
- **Disclaimer del simulador** presente y visible — compliance correcto
- **FAQ del Home** con respuestas concretas y accionables
- **Snackbars** con contexto (guardado en favoritos, XP gained) — buen microcopy
- **El pricing en Plans** tiene la disclaimer correcta al final

### Issues menores (no críticos pero importantes)
1. En Contact, "Escríbeme por Telegram" → consistency con el resto ("Escríbeme por Telegram" está bien pero en Plans dice "Elegí un plan" mixeando vos/tú)
2. El label "Mi Portfolio" en Dashboard podría ser más cálido: "Mi Estrategia" o "Mi Cartera"
3. "Orientaciones" como nombre de sección en Portfolio está bien pero podría ser más accionable: "Próximos Pasos" o "Acciones Recomendadas"
4. En la lección, cuando navega a la siguiente con "SIGUIENTE LECCIÓN", sería bueno un preview de qué viene: "Siguiente: [Nombre de siguiente lección]"

---

## CHECKLIST DE IMPLEMENTACIÓN PRIORITARIA

| Prioridad | Issue | Archivo | Cambio |
|-----------|-------|---------|--------|
| 🔴 ALTA | Error gramatical headline sim. | `simulador_screen.dart` | Fix "podrías ganado" → "podrías haber ganado" |
| 🔴 ALTA | Consistencia tú/vos | `plans_screen.dart`, `contact_screen.dart` | Unificar a tuteo |
| 🟡 MEDIA | CTA genérico sim. | `simulador_screen.dart` | Copy orientado a beneficio |
| 🟡 MEDIA | Empty state Portfolio | `dashboard_screen.dart` | Conversión en vez de holding |
| 🟡 MEDIA | Trust bar 24h | `home_screen.dart` | Clarificar "<24h respuesta" |
| 🟢 BAJA | Plan cards "Best for" | `plans_screen.dart` | Agregar línea target user |
| 🟢 BAJA | "Siguiente lección" preview | `leccion_screen.dart` | Mostrar nombre de próxima lección |
