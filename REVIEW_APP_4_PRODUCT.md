# VERTIX — Product Review: PM con 12+ años en Fintech/Mobile

**Fecha:** 2026-03-30  
**Reviewer:** Product Manager Senior  
**Alcance:** 5 tabs (Inicio, Simulador, Portfolio, Academia, Contacto) + mock data  
**Archivo:** `REVIEW_APP_4_PRODUCT.md`

---

## RESUMEN EJECUTIVO

VERTIX resuelve un problema real: Latinoamericanos que quieren invertir en ETFs/acciones pero no saben por dónde empezar, sin los \$1,500+/año de un asesor tradicional. La propuesta "Coaching de Inversión vía Telegram" es diferenciada y inteligente — el canal ya existe, la fricción es mínima, el modelo de \$20 consulta → \$350 portafolio → \$149/mes seguimiento es逻辑 coherente.

**El concepto es sólido. La ejecución técnica también.** Pero la app en su estado actual es un simulador educativo con un dashboard de vanity metrics. Faltan los features que convierten un interés en un cliente pago y los que mantienen a ese cliente renovado mes a mes.

**Veredicto:** MVP incompleto para producción. ROI positivo si se priorizan las features correctas en las próximas 2-3 iteraciones.

---

## 1. EVALUACIÓN ESTRATÉGICA

### 1.1 Propuesta de Valor

| Atributo | Evaluación | Comentario |
|----------|------------|------------|
| **Clarity** | ✅ Fuerte | "Tu portafolio, hecho por expertos" es directo y memorable |
| **Diferenciación** | ✅ Fuerte | Telegram-first + coaching humano vs. apps puramente automatizadas |
| **Credibilidad** | ⚠️ Débil | Trust Bar muestra números sin contexto ni fuente. Mock data visible |
| **Fricción de entrada** | ✅ Baja | Usuario toca Telegram y conversa. Zero fricción inicial |
| **Propuesta de precio** | ✅ Clara | 4 planes bien diferenciados, rango \$20 - \$350/mes |
| **Opciones de pago** | ❌ Ausente | No hay forma de pagar dentro de la app |

**Puntuación global VP:** 7/10 — Concepto y pricing son winners. Credibilidad y monetización son gaps críticos.

---

### 1.2 User Journeys — Mapeo de Flujos

#### Journey 1: Usuario Interesado (Top of Funnel)
```
Llega a la app → Ve Hero → Toca "Hablar por Telegram" → Conversa con coach → Paga consulta $20
```
**Estado actual:** ⚠️ Broken — El CTA del Hero no tiene `onPressed` (bug UX). El usuario toca y no pasa nada. Conversión real: 0%.

#### Journey 2: Usuario que Simula (Middle of Funnel)
```
Home → Simulador → Ingresa perfil + monto → Ve resultados → Contacta coach
```
**Estado actual:** ✅ Funciona bien. El simulador tiene buen UX, pero el paso final a conversión depende del link a Telegram (que funciona correctamente).

#### Journey 3: Cliente Existente (Post-conversión)
```
Login → Ve Portfolio → Sigue orientaciones → Completa recomendaciones → Renueva plan
```
**Estado actual:** ❌ No existe. Portfolio es mock data. No hay autenticación, no hay datos reales, no hay forma de renovar.

#### Journey 4: Usuario Edu-Primero
```
Home → Academia → Hace cursos → Aprende → Se convierte en lead → Contacta coach
```
**Estado actual:** ⚠️ Parcial. Contenido existe, progreso se guarda en local. Pero no hay quiz de validación, no hay certificate, no hay CTA hacia conversión.

---

### 1.3 Análisis Competitivo Simplificado

| Competidor | Fortaleza VERTIX | Debilidad vs Competidor |
|------------|------------------|------------------------|
| **Finimize** | Más personalizado, humano | Contenido editorial más rico |
| **Acorns** | Enfoque coaching, no automatizado | App móvil más pulida |
| **Wealthfront** | Simplicidad Latam | Analytics avanzados, tax-loss harvesting |
| **Asesores tradicionales** | Precio 10x menor | Perfil profesional Registered |

**Ventaja competitiva real:** El modelo híbrido humano + app + Telegram. No existe competencia directa que haga esto bien en Latam. **Esto es lo que hay que defender.**

---

## 2. TOP 5 FEATURES FALTANTES PARA MVP

### 🔴 #1 — Onboarding con Quiz de Perfil de Riesgo

**Qué es:** Un flow de 5-7 preguntas que determina el perfil del usuario (Conservador/Equilibrado/Ag东西ivo/Defensivo) y guarda esa información.

**Por qué es crítico:** Es el mecanismo de captura de lead cualificado más importante. Sin él, no hay forma de:
- Personalizar la experiencia desde el día 1
- Mostrar contenido relevante en Academia
- Dirigir el simulador con un perfil sugerido
- Tener datos para follow-up de ventas

**Qué hacer:**
1. Pantalla de bienvenida tras primer launch
2. Pregunta 1: "勾 ¿Para qué estás invirtiendo?" (jubilación,买房, educación, generar ingresos)
3. Pregunta 2: "¿Cuánto tiempo planeas mantener la inversión?" (<1 año, 1-3, 3-7, 7+)
4. Pregunta 3: "¿Qué harías si tu portafolio cae 20% en una semana?" (Vendo todo / Mantengo / Compro más)
5. Pregunta 4: "Monto que planeas invertir" (rango, no número exacto)
6. Pregunta 5: "¿Cuánto conoces de inversión?" (Principiante / Intermedio / Avanzado)

**Prioridad:** 🔴 CRÍTICA — Sin esto, no hay personalización posible. Es la base de todo.

---

### 🔴 #2 — Telegram Bot con Workflow de Onboarding

**Qué es:** Un bot de Telegram que maneja la conversación inicial, envía alertas, y hace seguimiento del cliente.

**Por qué es crítico:** El modelo de negocio es "coaching via Telegram". La app es el hub, Telegram es el canal de comunicación. Actualmente solo hay un link profundo a Telegram — no hay bot, no hay flujos automatizados, no hay sequence de onboarding.

**Qué hacer:**
1. **Deep link desde la app** → abre Telegram con mensaje prellenado
2. **Bot de Telegram** que:
   - Envía bienvenida + checklist de onboarding al nuevo contacto
   - Pide screenshot de portafolio actual (si tiene)
   - Confirma perfil de riesgo
   - Agenda primera llamada/sesión
3. **Alertas automáticas**: Rebalanceo necesario, caída >X%, milestone alcanzado

**Prioridad:** 🔴 CRÍTICA — Es el core del modelo de negocio. Sin bot, el coach es 100% manual y no escala.

---

### 🔴 #3 — Sistema de Pagos (Stripe)

**Qué es:** Integración con Stripe para cobrar los planes dentro de la app o via Telegram.

**Por qué es crítico:** El funnel de conversión actual requiere que el usuario salga de Telegram y vaya a un medio de pago externo. Cada paso adicional de fricción mata conversiones. Además, los planes recurrentes (\$149/mes) necesitan billing automático.

**Qué hacer:**
- Stripe Checkout para el plan \$350 (one-time)
- Stripe Subscription para el plan \$149/mes
- Links de pago compartidos via Telegram
- Webhooks para actualizar estado del cliente en la app

**Prioridad:** 🔴 CRÍTICA — Sin esto no hay negocio. MVP puede usar Stripe Links compartidos por Telegram; versión posterior integra directamente.

---

### 🟡 #4 — Notificaciones Push (Alertas de Rebalanceo)

**Qué es:** Push notifications que avisan al usuario cuando su portafolio necesita atención.

**Por qué es importante:** La propuesta de valor incluye "alertas de rebalanceo". Sin notificaciones push, el usuario solo ve la app cuando la abre. No hay engagement pasivo, no hay recordatorio de valor.

**Qué hacer:**
1. Notificación semanal: "Tu portafolio está 5% desbalanceado. Ver aquí"
2. Notificación de milestone: "Felicidades, ganaste \$500 este mes"
3. Notificación de contenido nuevo: "Nueva lección en Academia sobre..."
4. Notificación de renovación: "Tu plan se renueva en 3 días"

**Prioridad:** 🟡 ALTA — Engagement y retención. Sin esto, la app es de uso activo solo cuando el usuario recuerda abrirla.

---

### 🟡 #5 — Sistema de Recomendaciones Accionables

**Qué es:** Un motor de recomendaciones que, basándose en el perfil + portafolio del usuario, genera orientaciones específicas y accionables.

**Por qué es importante:** Actualmente las recommendations son mock data estática. Un cliente real necesita:
- "Vende 10% de VTI y compra BND para rebalancear"
- "Tu VXUS lleva 30 días sobreponderado vs tu target de 20%"

**Qué hacer:**
1. Definir reglas de rebalanceo por perfil
2. Detectar drift de allocation >5% = alerta
3. Generar recomendación con acción específica + rationale
4. El usuario marca como "completada" → feedback loop

**Prioridad:** 🟡 ALTA — Diferenciación real vs. una hoja de cálculo. Esto es lo que justifica \$149/mes.

---

## 3. TOP 5 FEATURES PARA MEJORAR ENGAGEMENT

### 💡 #1 — Gamificación de Academia (Streaks + Badges)

**Qué es:** Sistema de streaks diarios por completar lecciones + badges por logros.

**Por qué:** Academia tiene contenido pero ningún mecanismo de retención. Con streaks, el usuario tiene una razón para volver mañana. Los badges dan sentido de progreso visible.

**Ejemplos:**
- 🔥 "7 días seguidos" — streak badge
- 📚 "Primer curso completo" — badge
- 🎓 "Expert en ETFs" — badge tras quiz con 80%+
- 🏆 "InVERSISTA" — badge tras primera inversión documentada

**Impacto estimado:** +30-40% DAU en Academia.

---

### 💡 #2 — Testimoniales / Social Proof Section

**Qué es:** Sección en Home con testimonios de clientes reales (anonimizados si es necesario).

**Por qué:** La Trust Bar muestra números genéricos. Los testimonios muestran historias reales. Para un servicio de coaching donde el "coach" es el diferenciador, conocer a ese coach importa.

**Qué hacer:**
- 3-4 testimonios de clientes reales
- Incluir: nombre (o alias), país, tipo de portafolio, resultado
- Foto avatar estilo moderno
- Rating con estrellas

**Impacto estimado:** +15-20% conversión en CTA de Telegram.

---

### 💡 #3 — Widget de Portafolio en iOS/Android

**Qué es:** Home screen widget que muestra el valor actual del portafolio y % de retorno.

**Por qué:** Mantiene la app presente en el daily workflow del usuario. Cada vez que desbloquea el teléfono, ve su portafolio. Recordatorio constante de valor recibido.

**Formato sugerido:**
- Widget pequeño (2x1): "Portfolio: \$24,500 (+5.3%)"
- Widget grande (4x2): +gráfico de línea 7 días

---

### 💡 #4 — Newsletter / Weekly Digest via Telegram

**Qué es:** Resumen semanal enviado por Telegram con:
- Performance del portafolio en la semana
- 1 insight de mercado (educativo, no advice)
- 1 lección recomendada de Academia
- Tips práctico del coach

**Por qué:** Mantiene la conversación abierta con el coach, demuestra valor semana a semana, y reduce churn en el plan de \$149/mes.

---

### 💡 #5 — Quiz de Validación Post-Curso

**Qué es:** Mini quiz de 5 preguntas al final de cada curso en Academia.

**Por qué:** Convierte consumo pasivo de contenido en aprendizaje activo. Mejora retención de conceptos. El resultado del quiz puede ser un lead signal ("sacud 80%+ en perfil agresivo = candidato para plan Performance").

---

## 4. MONETIZATION OPPORTUNITIES (Más allá de planes actuales)

### 📈 Oportunidad #1 — Referral Program
- "Recomienda un amigo → mes gratis de Seguimiento"
- Tracking con código único por cliente
- Comisión 10% del primer pago del referido

### 📈 Oportunidad #2 — Premium Content Marketplace
- Cursos avanzados de pago en Academia (\$20-50 c/u)
- Tema: "Cómo crear tu propia cartera de dividendos"
- Tema: "Impuestos sobre inversiones en Latam"
- Librería de contenido que escala sin costo marginal

### 📈 Oportunidad #3 — Portfolio Analysis para No-Clientes
- "Sube tu portafolio actual → te digo qué está mal" (lead gen)
- Precio: \$20 (similar a consulta inicial)
- Convierte indecisos en leads cualificados

### 📈 Oportunidad #4 — Community / Group Coaching
- Grupo privado de Telegram para clientes Seguimiento
- Monthly live session (Zoom/Google Meet)
- Precio: incluido en Seguimiento o \$30/mes adicional

### 📈 Oportunidad #5 — White-Label para Asesores Financieros
- La plataforma VERTIX como SaaS para otros coaches
- Dashboard blanco para que altri coaches usen el sistema
- Precio: \$99/mes por asesor

---

## 5. ROADMAP DE PRIORIDADES

### 🚀 Fase 1 — MVP Funcional (Semanas 1-4)

**Objetivo:** Convertir interés en cliente pagado. Cerrar el loop de adquisición.

| Feature | Esfuerzo | Prioridad |
|---------|----------|-----------|
| Fix bug CTA Hero (`onPressed`) | 5 min | 🔴 Crítica |
| Onboarding Quiz perfil riesgo | 1 semana | 🔴 Crítica |
| Telegram Bot básico (welcome + capture) | 1 semana | 🔴 Crítica |
| Sistema de pagos (Stripe Links via Telegram) | 3 días | 🔴 Crítica |
| Portfolio con datos mock reemplazables | 1 semana | 🔴 Crítica |

**Entregable:** Un funnel completo: interesado → cliente pagado con portafolio asignado.

---

### 🚀 Fase 2 — Retención y Engagement (Semanas 5-8)

**Objetivo:** Que el cliente pague mes a mes. Demostrar valor continuamente.

| Feature | Esfuerzo | Prioridad |
|---------|----------|-----------|
| Push Notifications (rebalanceo, milestones) | 1 semana | 🟡 Alta |
| Motor de Recomendaciones accionables | 1 semana | 🟡 Alta |
| Testimoniales en Home | 2 días | 🟡 Alta |
| Newsletter Weekly Digest via Telegram | 3 días | 🟡 Alta |
| Gamificación Academia (streaks + badges) | 1 semana | 🟢 Media |

**Entregable:** Cliente que renueva mes a mes porque la app/Telegram le aporta valor semanal.

---

### 🚀 Fase 3 — Scaling (Semanas 9-16)

**Objetivo:** Crear efectos de red y nuevas líneas de ingreso.

| Feature | Esfuerzo | Prioridad |
|---------|----------|-----------|
| Referral Program | 1 semana | 🟡 Alta |
| Quiz post-curso en Academia | 3 días | 🟢 Media |
| Premium Content Marketplace | 2 semanas | 🟢 Media |
| Widget iOS/Android | 1 semana | 🟢 Media |
| Community Group Coaching | 1 semana | 🟢 Media |
| White-label SaaS (evaluar) | 4+ semanas | 🔵 Futuro |

---

## 6. MÉTRICAS A SEGUIR

### 📊 Top-Level (North Star)

| Métrica | Definición | Meta Mes 1 | Meta Mes 3 |
|---------|-----------|------------|------------|
| **Clientes Activos** | Planes pagados activos | 3 | 15 |
| **MRR** | Monthly Recurring Revenue | \$447 (3x \$149) | \$2,235 (15x \$149) |
| **CAC** | Costo de adquisición por cliente (Telegram org) | Trackear | < \$50 |
| **LTV** | Lifetime Value (avg 6 meses × \$149) | - | \$894 |
| **LTV:CAC** | Ratio | - | > 3:1 |

---

### 📊 Funnel de Adquisición

| Métrica | Definición | Meta |
|---------|-----------|------|
| **App Installs** | Descargas únicas | Track |
| **Onboarding Completion Rate** | % que termina el quiz | > 60% |
| **Telegram Opens** | CTR desde app → Telegram | > 30% |
| **Consulta → Pago Tasa** | % que paga la consulta $20 | > 20% |
| **Plan Foundation Tasa** | % que upgrada a $350 | > 40% de consultados |
| **Churn Mensual** | % que cancela Seguimiento | < 10% |

---

### 📊 Engagement

| Métrica | Definición | Meta |
|---------|-----------|------|
| **DAU/MAU** | Daily Active Users / Monthly | > 0.25 |
| **Academia Completion Rate** | % que completa al menos 1 curso | > 30% |
| **Avg. Lecciones por Usuario** | Track | > 3 |
| **Simulaciones por Usuario** | Track | > 1.5 |
| **Recommendations Completed** | % de orientaciones completadas | > 50% |

---

### 📊 Producto-Specific (App Health)

| Métrica | Definición | Meta |
|---------|-----------|------|
| **App Crash Rate** | % de sesiones con crash | < 0.5% |
| **Screen Load Time** | Tiempo de carga promedio | < 2s |
| **Error Rate** | % de requests que fallan | < 2% |
| **Quiz Completion** | % que termina onboarding quiz | > 60% |

---

## 7. RIESGOS IDENTIFICADOS

### ⚠️ Riesgo #1 — Dependencia Total de Telegram
El modelo es "coaching via Telegram". Si Telegram cambia su API, política de bots, o tiene una caída, el servicio se detiene.  
**Mitigación:** Mantener email como canal secundario. No dependencia 100%.

### ⚠️ Riesgo #2 — Regulatory (Asesor vs. Educator)
El disclaimer "No soy asesor financiero registrado" es correcto y necesario. Pero si el coaching cruza la línea hacia "te digo qué comprar", puede tener implicaciones regulatorias.  
**Mitigación:** Mantener el framing educativo. No dar recomendaciones específicas de compra/venta de títulos.

### ⚠️ Riesgo #3 — Coach es el bottleneck
Si Mauri es el único coach, el modelo no escala. 20 clientes = ~10h/semana solo de Telegram.  
**Mitigación:** Automatizar lo que se pueda (bot de bienvenida, alertas de rebalanceo). Documentar el proceso para eventual hiring.

### ⚠️ Riesgo #4 — Mock Data pasa a Producción
La app tiene Portfolio mock visible. Si un cliente real ve "Cliente Demo" o datos falsos, pierde toda confianza.  
**Mitigación:** Never dejar mock data en builds de producción. Usar feature flags para modo demo.

---

## 8. RECOMENDACIONES INMEDIATAS (esta semana)

1. **FIX #1** — El CTA del Hero no tiene `onPressed`. 5 minutos de fix. Conversión actual = 0%.
2. **FIX #2** — Trust Bar: "\$2M+ Asesorados" es semanticamente confuso. Cambiar a "\$2M+ AUM" o aclarar qué significa.
3. **FIX #3** — El email en Contact (`vertix@example.com`) es placeholder. Si no hay email real, quitar el botón.
4. **ADD #4** — Onboarding quiz mínimo (5 preguntas) para capturar lead data desde el día 1.
5. **ADD #5** — Empezar a usar Telegram Bot con welcome message + collection de datos básicos.

---

## 9. QUÉ ESTÁ BIEN (no tocar)

- ✅ **Arquitectura Flutter** — Bien separada, providers, models, screens, widgets. Mantener.
- ✅ **Simulador** — UX clara, perfiles coherentes, preview card útil. Solo mejorar el framing de "si hubieras" → "podrías".
- ✅ **Navegación** — Bottom nav simple, 5 tabs bien nombradas.
- ✅ **Theme system** — Paleta de colores consistente, app theme separado.
- ✅ **Academia content** — El contenido es genuinamente bueno y bien escrito. Estructura de cursos/lecciones está bien diseñada.
- ✅ **Pricing** — 4 planes bien diferenciados, rango correcto para el mercado Latino.
- ✅ **Modelo de negocio** — \$20 lead → \$350 closure → \$149/mes retain es逻辑 correcto.

---

## 10. CONCLUSIÓN

VERTIX tiene los ingredientes de un negocio rentable en Latam:
- Problema real (gente quiere invertir pero no sabe)
- Solución accesible (coach + app a 10x menos que competencia)
- Canal correcto (Telegram — ya están ahí)
- Pricing que valida (la gente paga \$350 por un portafolio personalizado)

Lo que falta no es un concepto mejor — es ejecución del modelo de negocio dentro de la app. Onboarding, Telegram bot, pagos, y recomendaciones accionables son los 4 pilares que necesitan estar en producción antes de decir "estamos vivos".

**Con estos 4 features, VERTIX puede ser un negocio de \$5K-10K MRR en 6 meses con un solo coach.**

---

*Documento preparado por: PM Senior | 2026-03-30*  
*Versión: 1.0*  
*Próxima revisión sugerida: Post-lanzamiento v1*
