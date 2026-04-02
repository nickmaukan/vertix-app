# SPEC.md — VERTIX Dashboard Personal

**Versión:** 1.0  
**Módulo:** Dashboard Personal  
**Fecha:** 2026-03-30  
**Autor:** PM Senior VERTIX  
**Status:** Draft

---

## TABLA DE CONTENIDOS

1. [Concept & Vision](#1-concept--vision)
2. [User Stories](#2-user-stories)
3. [Pantallas Completas](#3-pantallas-completas)
4. [Data Models (Dart)](#4-data-models-dart)
5. [Componentes UI](#5-componentes-ui)
6. [Calculations](#6-calculations)
7. [Edge Cases](#7-edge-cases)
8. [MVP Scope](#8-mvp-scope)

---

## 1. CONCEPT & VISION

### 1.1 Propuesta de Valor

El Dashboard Personal de VERTIX es el **centro de comando financiero personal** del cliente. No es un "otro app de inversiones" — es el lugar donde el cliente ve el resultado tangible de seguir las recomendaciones de su coach.

**为何 (Por qué existe):**

Un cliente de VERTIX no tiene tiempo de convertirse en inversionista profesional. Pagó por tener un coach que le dice qué hacer. El Dashboard le muestra:
- Que su dinero está trabajando según el plan
- Que su coach está activo y dando seguimiento
- Cuánto ha ganado (o perdido) por seguir las recomendaciones
- Qué viene después en su journey de inversión

**核心区别 (Diferenciador clave):** La mayoría de las apps de inversión muestran números fríos. VERTIX muestra el **contexto** — por qué tienes lo que tienes, qué recomienda tu coach, y cómo vas respecto al plan.

### 1.2 Cómo Se Diferencia de Interactive Brokers

| Aspecto | Interactive Brokers | VERTIX Dashboard |
|---------|---------------------|------------------|
| ** audience** | Inversionistas activos que saben lo que hacen | Personas que necesitan guía y estructura |
| ** Curva de aprendizaje** | Empinada — todo en inglés, terminología financiera | Cero fricción — lenguaje simple, en español, guiado por coach |
| ** Contexto** | Números sin historia | "Compraste VTI porque tu perfil es Equilibrado y el mercado está en X" |
| ** Coach** | No existe | Relación personal con un coach que conoce tu situación |
| ** Accountability** | Tú mismo | Tu coach te lembra, te explica, te motiva |
| ** Simplicidad** | Overwhelming para novatos | Una vista clara: "¿Cómo estoy? ¿Qué hago?" |
| ** Benchmark** | No te dice si vas bien o mal | Compara contra tu perfil objetivo y te lo explica |

### 1.3 Información: CRÍTICA vs NICE TO HAVE

#### 🔴 CRÍTICO (Must Have — MVP)
Son los elementos sin los cuales el Dashboard no tiene razón de ser:

1. **Valor total del portafolio** — El número #1 que el cliente quiere ver
2. **Retorno porcentual total** — ¿Gané o perdí? ¿Cuánto?
3. **Retorno en dinero real ($)** — "Gané $500" es más tangible que "+5%"
4. **Lista de posiciones actuales** — Qué tengo exactamente
5. **Próxima recomendación activa** — Qué me dijo mi coach que haga
6. **Última actualización de datos** — Para saber si los números son frescos

#### 🟡 IMPORTANTE (Post-MVP, alta prioridad)
Elementos que agregan mucho valor pero no bloquean el launch:

1. **Retorno por período (diario, semanal, mensual, YTD, anual)**
2. **Benchmark comparison** — SPY, portfolio objetivo
3. **Distribución por categoría** — Gráfico de qué tipo de activos tienes
4. **Historial de recomendaciones** — Qué me ha recomendado mi coach
5. **Calendario de próximas revisiones**
6. **Alertas configurables** — Cuando X pasa, me avisa por Telegram
7. **Performance vs perfil objetivo** — ¿Estoy más o menos agresivo de lo planeado?

#### 🟢 NICE TO HAVE (V2+)
Cool pero no esenciales:

1. **Comparación con otros clientes VERTIX** (anonimizada)
2. **Reportes exportables en PDF**
3. **Predicción de retornos futuros (Monte Carlo)**
4. **Noticias relevantes para mi portafolio**
5. **Tax loss harvesting alerts**
6. **Re-balanceo automático sugerido**
7. **Gráfico de allocation por sector**
8. **Multi-moneda (USD, COP, MXN, etc.)**

### 1.4 Vocabulario y Tone of Voice

**Cómo hablamos de dinero:**
- ✅ "Ganaste $150 esta semana"
- ❌ "Tu return on investment fue de 3.2% annualized"
- ✅ "Tu portafolio está +8% este año"
- ❌ "Estás outperforming el benchmark por 120 bps"

**Nunca:**
- Hablar de pérdidas como "pérdidas" en tono alarmista — usar "ajustes" o "correcciones"
- Mostrar números rojos en rojo sin contexto (explicar por qué)
- Usar jerga financiera sin traducirla

---

## 2. USER STORIES

### US-001: Ver resumen de portafolio al abrir
**Como:** Cliente que abre el Dashboard después de no verlo en varios días  
**Quiero:** Ver inmediatamente el valor total, el retorno, y si mi coach ha dado nuevas recomendaciones  
**Para:** Tener contexto rápido sin tener que navegar mucho  

**Criterios de aceptación:**
- [ ] El Dashboard carga en menos de 2 segundos
- [ ] Muestra valor total con formato de moneda local
- [ ] Muestra retorno % y $ con colores contextuales (verde/rojo)
- [ ] Badge visible si hay nueva recomendación del coach
- [ ] "Última actualización: hace X minutos" visible

---

### US-002: Ver detalle de cada posición
**Como:** Cliente que quiere entender qué tiene exactamente  
**Quiero:** Ver cada posición con: nombre del activo, cantidad de shares, precio actual, valor total, retorno % y $  
**Para:** Entender qué Contribution a mi portafolio y cuáles están ganando o perdiendo  

**Criterios de aceptación:**
- [ ] Lista scrollable de posiciones ordenables por: valor, retorno %, alfabético
- [ ] Cada posición muestra ticker, nombre completo, clase de activo
- [ ] Tap en posición expande detalles (fecha de compra promedio, peso en portfolio)
- [ ] Indicador visual de qué posiciones son recomendaciones recientes del coach

---

### US-003: Ver retornos por período
**Como:** Cliente que quiere saber cómo le ha ido en diferentes ventanas de tiempo  
**Quiero:** Ver retornos diario, semanal, mensual, YTD, 1 año, desde inicio  
**Para:** Entender si estoy consistentemente ganando o si fue suerte de un mes  

**Criterios de aceptación:**
- [ ] Selector de período visible (tabs o dropdown)
- [ ] Retorno % y $ para cada período
- [ ] Comparación con benchmark del período seleccionado
- [ ] Sparkline (mini gráfico de línea) mostrando la tendencia
- [ ] Tooltip en mobile que explique qué significa cada período

---

### US-004: Ver historial de recomendaciones del coach
**Como:** Cliente que quiere recordar qué le dijo su coach o verificar recomendaciones pasadas  
**Quiero:** Ver lista cronológica de todas las recomendaciones con: fecha, tipo (comprar/vender/rebalancear), activo, cantidad, rationale, status (completada/pendiente/rechazada)  
**Para:** Tener traceability y confianza en que mi coach me está dando seguimiento  

**Criterios de aceptación:**
- [ ] Lista invertida (más reciente primero)
- [ ] Filtros: todas, pendientes, completadas, rechazadas
- [ ] Cada recomendación muestra el rationale en lenguaje simple
- [ ] Estado visual claro (badge de color por status)
- [ ] Si es pendiente, muestra botón "Ya la hice" para marcar completada

---

### US-005: Agregar inversiones hechas fuera de VERTIX
**Como:** Cliente que ejecutó una recomendación de su coach en otra plataforma (ej:买了 en Interactive Brokers desde su teléfono)  
**Quiero:** Registrar manualmente que ya hice la recomendación para mantener mi portafolio actualizado  
**Para:** Que el Dashboard refleje mi situación real y el coach pueda dar mejores recomendaciones  

**Criterios de aceptación:**
- [ ] Formulario simple: ticker, cantidad, precio de compra, fecha
- [ ] Validación de ticker existente
- [ ] Confirmación antes de guardar
- [ ] Notificación al coach de que el cliente registró una operación manual
- [ ] Posibilidad de editar/eliminar si me equivoqué

---

### US-006: Ver próxima revisión programada
**Como:** Cliente que quiere saber cuándo es su próxima revisión con el coach  
**Quiero:** Ver fecha, hora y tema de la próxima revisión programada  
**Para:** Estar preparado y saber qué esperar  

**Criterios de aceptación:**
- [ ] Prominente en Dashboard si hay revisión en los próximos 7 días
- [ ] Muestra countdown: "Tu revisión es en 3 días"
- [ ] Incluye topic/objetivo de la revisión si está definido
- [ ] Link para agregar a calendario (Google Calendar, iCal)
- [ ] Si no hay revisión programada, muestra "Tu coach programará una revisión pronto"

---

### US-007: Recibir alertas de desempeño por Telegram
**Como:** Cliente que no entra todos los días al Dashboard  
**Quiero:** Recibir por Telegram cuando mi portafolio cae o sube más de X%, o cuando hay nueva recomendación del coach  
**Para:** Estar informado sin tener que entrar manualmente  

**Criterios de aceptación:**
- [ ] Configuración de umbrales: drop >5%, gain >10%, etc.
- [ ] Toggle por tipo de alerta: desempeños, nuevas recomendaciones, recordatorios de revisión
- [ ] Frecuencia: instantáneo, diario resumido, weekly
- [ ] Preview del mensaje antes de activar
- [ ] Historial de alertas enviadas en el Dashboard

---

### US-008: Compartir resultados
**Como:** Cliente proud de sus retornos que quiere presumir (o dar contexto a su pareja/familia)  
**Quiero:** Generar un reporte en imagen/PDF con retornos y portafolio que pueda compartir  
**Para:** Mostrar resultados sin revelar todas las posiciones si prefiero  

**Criterios de aceptación:**
- [ ] Selector de qué incluir: solo retornos, portafolio completo, solo lo que elegí
- [ ] Opción de ocultar valores absolutos ($) y mostrar solo %
- [ ] Formato imagen (PNG) optimizado para WhatsApp/Telegram
- [ ] Formato PDF para archive
- [ ] Marca de agua sutil "Asesorado por VERTIX" (opcional toggleable)
- [ ] Sin datos sensibles (números de cuenta, etc.)

---

### US-009: Entender por qué mi portafolio cambió
**Como:** Cliente que ve que su portafolio bajó y quiere entender por qué  
**Quiero:** Ver breakdown de qué contribuyó al cambio (mercado, trades, dividendos)  
**Para:** No entrar en pánico si el mercado cayó, o identificar si hice algo mal  

**Criterios de aceptación:**
- [ ] Breakdown visual: cuánto fue por movimiento de mercado vs cuánto por trades
- [ ] Top contributors (qué posiciones ayudaron o restaron)
- [ ] Explicación en texto simple: "El mercado cayó 2% esta semana, pero tu portafolio solo cayó 1.5% gracias a tu posición en bonos"
- [ ] Comparación con expectativa del perfil

---

### US-010: Ver distribución y balance del portafolio
**Como:** Cliente que quiere verificar si su portafolio está balanceado según su perfil  
**Quiero:** Ver gráfico de distribución por: clase de activo (acciones, bonos, efectivo), sector, geográfica  
**Para:** Saber si necesito rebalancear y qué tan lejos estoy del objetivo  

**Criterios de aceptación:**
- [ ] Gráfico donut con % por clase de activo
- [ ] Comparación con allocation objetivo de su perfil
- [ ] Indicador de drift: "Tu portafolio está 5% más agresivo de lo recomendado"
- [ ] Recomendación de rebalanceo si drift > umbral

---

### US-011: Calcular cuánto gané/perdí en una posición específica
**Como:** Cliente que quiere saber el detalle de una posición en particular  
**Quiero:** Ver para cada posición: inversión inicial, valor actual, retorno %, dividends recibidos, costo promedio  
**Para:** Entender qué está funcionando y qué no  

**Criterios de aceptación:**
- [ ] Tap en cualquier posición para ver detalle completo
- [ ] Show: fecha(s) de compra, costo promedio ponderado, valor actual, gain/loss $ y %, dividends
- [ ] Opción de ver historial de precios del activo
- [ ] Comparación con benchmark del mismo sector

---

### US-012: Solicitar help directamente desde el Dashboard
**Como:** Cliente confundido o con problema que no encuentra la respuesta  
**Quiero:** Contactar a soporte o a mi coach directamente desde el Dashboard  
**Para:** Resolver mi duda sin salir de la app  

**Criterios de aceptación:**
- [ ] Botón flotante o de footer "Ayuda"
- [ ] Opciones: chat con coach, chat con soporte VERTIX, FAQ
- [ ] Si es horario de mercado, opción de "Llámame ahora" (si hay equipo de soporte)
- [ ] Historial de conversaciones con soporte en el mismo menú

---

### US-013: Onboarding al Dashboard para nuevos clientes
**Como:** Cliente que recién terminó su onboarding con el coach y entra por primera vez al Dashboard  
**Quiero:** Ver un mini-tour que me explique qué estoy viendo y qué significa cada cosa  
**Para:** No sentirme abrumado y entender el valor inmediato  

**Criterios de aceptación:**
- [ ] Onboarding de 3 slides: "Este es tu portafolio", "Así te va vs tu objetivo", "Tu coach te recomienda"
- [ ] Skip option clara
- [ ] Nunca más mostrar después de done
- [ ] Celebratory tone: "Bienvenido a tu centro de comando financiero"

---

### US-014: Simular "qué pasaría si" no sigo la recomendación
**Como:** Cliente escéptico que quiere entender el impacto de no seguir una recomendación  
**Quiero:** Ver una simulación: "Si hubieras seguido la última recomendación de comprar $VTI, ahora tendrías X más"  
**Para:** Entender el costo de no actuar  

**Criterios de aceptación:**
- [ ] Solo disponible para recomendaciones pendientes (no seguidas)
- [ ] Muestra: diferencia en $, diferencia en %
- [ ] Disclaimer claro: "Esto es una simulación, no es consejo financiero"
- [ ] Botón "OK, lo haré ahora" que marca la recomendación como ejecutada

---

## 3. PANTALLAS COMPLETAS

---

### 3.1 DASHBOARD HOME (Resumen)

#### Objetivo
Ser la primera pantalla que ve el cliente y la que responde: **"¿Cómo estoy?"** en menos de 10 segundos.

#### Layout (Mobile-first)

```
┌─────────────────────────────────────────┐
│  [←]  Mi Dashboard           [🔔] [⚙️] │  ← Header
├─────────────────────────────────────────┤
│  ┌─────────────────────────────────┐    │
│  │  Hola, [Nombre]                 │    │  ← Saludo personalizado
│  │  Perfil: Equilibrado           │    │  ← Badge del perfil
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  VALOR TOTAL                    │    │  ← Card principal
│  │  $12,450.00                     │    │
│  │  ↑ +$850 (+7.3%) este año      │    │  ← Retorno con color
│  │  ▓▓▓▓▓▓▓▓░░░ vs objetivo        │    │  ← Progress bar
│  └─────────────────────────────────┘    │
│                                         │
│  ┌──────────┐  ┌──────────┐             │
│  │  HOY     │  │  ESTE    │             │  ← Quick stats
│  │  +0.5%   │  │  MES     │             │
│  │  +$12    │  │  +2.1%   │             │
│  └──────────┘  └──────────┘             │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  📋  Nueva recomendación         │    │  ← Alert banner
│  │  Tu coach recomienda comprar   │    │
│  │  VTI. Ver →                    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  TUS POSICIONES                   [Ver] │  ← Section header
│  ┌─────────────────────────────────┐    │
│  │ VTI    ████████████░░  $8,000   │    │
│  │ VXUS   ██████░░░░░░░░  $2,500   │    │
│  │ BND    ████░░░░░░░░░░  $1,500   │    │
│  │ CASH   ██░░░░░░░░░░░░    $450   │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  📅  Revisión en 3 días         │    │  ← Upcoming event
│  │  Revisión mensual de portafolio │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│  [🏠 Home] [📋 Recom] [📅 Agenda] [❓]  │  ← Bottom nav
└─────────────────────────────────────────┘
```

#### Elementos Detallados

| Elemento | Tipo | Descripción | Estado |
|----------|------|-------------|--------|
| Header | Bar | Logo + Título "Mi Dashboard" + iconos | Default |
| Saludo | Card | "Hola, [Nombre]" + badge perfil | Default |
| Card Total | Card | Valor total + retorno + progress vs objetivo | Positive/Neutral/Negative |
| Quick Stats | Grid | Retorno HOY y ESTE MES en 2 cards | Color-coded |
| Alert Banner | Banner | Visible solo si hay recomendación nueva | Default/Hidden |
| Posiciones | List | Top 4 posiciones con mini bar chart | Expandable |
| Upcoming Event | Card | Countdown + descripción de próxima revisión | Default/Hidden |
| Bottom Nav | Nav | 4 tabs: Home, Recomendaciones, Agenda, Ayuda | Active/Inactive |

#### Estados

| Estado | Descripción | Visual |
|--------|-------------|--------|
| **Loading** | Obteniendo datos del servidor | Skeleton con shimmer effect |
| **Default/Neutral** | Portfolio sin cambios significativos | Números negros |
| **Positive** | Ganancias en el período seleccionado | Número en verde con ↑ |
| **Negative** | Pérdidas en el período seleccionado | Número en rojo con ↓ |
| **Stale Data** | Datos con más de 4 horas | Badge "Datos no actualizados" |
| **Error** | No se pudieron cargar datos | Mensaje de error + retry button |
| **Empty** | Cliente nuevo sin posiciones | Onboarding prompt |

---

### 3.2 DETALLE DE PORTAFOLIO

#### Objetivo
Permitir al cliente profundizar en cada posición y entender qué tiene y por qué.

#### Layout

```
┌─────────────────────────────────────────┐
│  [←]  Detalle de Portafolio      [🔍]   │
├─────────────────────────────────────────┤
│  [Todos] [Acciones] [ETFs] [Bonos] [💰]  │  ← Filter tabs
├─────────────────────────────────────────┤
│  [Ordenar: Valor ▼]  [Filtros]          │
├─────────────────────────────────────────┤
│  ┌─────────────────────────────────┐    │
│  │ VTI    Vanguard Total Market   │    │
│  │        50 shares @ $402.50     │    │  ← Position card
│  │        Valor: $20,125          │    │
│  │        Retorno: +$1,625 (+8.8%)│    │
│  │        Peso: 40%  ▓▓▓▓▓▓▓▓░░  │    │
│  │        [Ver más ↓]             │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ VXUS   Vanguard Intl Stock    │    │
│  │        30 shares @ $63.20     │    │
│  │        Valor: $1,896          │    │
│  │        Retorno: -$104 (-5.2%) │    │
│  │        Peso: 19%  ▓▓▓▓░░░░░░  │    │
│  │        [Ver más ↓]             │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ... (más posiciones, lazy loaded)      │
│                                         │
├─────────────────────────────────────────┤
│  [🏠 Home] [📋 Recom] [📅 Agenda] [❓]  │
└─────────────────────────────────────────┘
```

#### Expanded Position Detail (on tap)

```
┌─────────────────────────────────────────┐
│  VTI — Vanguard Total Stock ETF         │
├─────────────────────────────────────────┤
│  Precio actual: $405.20    ↑ +$2.70     │
│  Tus 50 shares valen: $20,260           │
│                                         │
│  ─────────────────────────────────────  │
│  TU INVERSIÓN                          │
│  Inversión total: $18,635               │
│  Ganancia/Pérdida: +$1,625 (+8.8%)     │
│  Costo promedio: $372.70/share         │
│  ─────────────────────────────────────  │
│                                         │
│  DIVIDENDOS                             │
│  Recibidos: $85.20 (YTD)               │
│  Yield: 1.5%                           │
│  ─────────────────────────────────────  │
│                                         │
│  HISTORIAL DE RECOMENDACIONES           │
│  📋 Comprar 10 shares — "VTI está en   │
│     mínimos de 30 días, buen momento"  │
│     Mar 15, 2026 — Completada ✓         │
│  ─────────────────────────────────────  │
│                                         │
│  [  + Agregar a esta posición  ]       │  ← CTA para agregar
│  [  📊 Comparar con benchmark ]         │
│  [  📰 Noticias de VTI ]               │
│                                         │
│  [Cerrar]                               │
└─────────────────────────────────────────┘
```

#### Estados de Posición

| Estado | Condición | Visual |
|--------|-----------|--------|
| **Positive** | Return > 0% | Verde, ↑ icon |
| **Negative** | Return < 0% | Rojo, ↓ icon |
| **Neutral** | Return = 0% | Gris, — icon |
| **New** | Comprada < 30 días | Badge "Nuevo" azul |
| **Recommendation** | Fue sugerida por coach | Badge "Recomendación" |
| **Underperform** | Return < -10% | Badge "Atención" naranja |

---

### 3.3 HISTORIAL DE RECOMENDACIONES

#### Objetivo
Mostrar todas las recomendaciones del coach con su status y rationale.

#### Layout

```
┌─────────────────────────────────────────┐
│  [←]  Recomendaciones de tu Coach      │
├─────────────────────────────────────────┤
│  [Todas] [Pendientes] [Completadas]     │  ← Filter tabs
│              [Rechazadas]               │
├─────────────────────────────────────────┤
│  ┌─────────────────────────────────┐    │
│  │ 📋 COMPRAR — Completada ✓      │    │
│  │ 10 shares de VTI               │    │
│  │ ~$4,000                        │    │
│  │                                 │    │
│  │ "VTI está en precios atractivos │    │
│  │  tras la corrección de marzo.   │    │
│  │  Tu perfil Equilibrado permite  │    │
│  │  aumentar exposición a EE.UU."  │    │
│  │                                 │    │
│  │ 📅 Mar 15, 2026 — hace 5 días   │    │
│  │ 👨‍💼 Coach: Carlos M.             │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ⚖️ REBALANCEAR — Pendiente      │    │  ← Status badge
│  │ Mover 5% de VXUS a BND         │    │
│  │ ~$625                          │    │
│  │                                 │    │
│  │ "Tu portafolio drifted hacia    │    │
│  │  más riesgo. Vamos a traerlo   │    │
│  │  de vuelta a tu perfil."        │    │
│  │                                 │    │
│  │ 📅 Mar 22, 2026 — hace 2 días   │    │
│  │ 👨‍💼 Coach: Carlos M.             │    │
│  │                                 │    │
│  │ [Ya la hice]  [Ver detalles]   │    │  ← Actions
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ❌ VENDER — Rechazada          │    │
│  │ 20 shares de AAPL              │    │
│  │ ~$3,800                        │    │
│  │                                 │    │
│  │ "AAPL tuvo rally fuerte, hora  │    │
│  │  de tomar ganancias parciales" │    │
│  │                                 │    │
│  │ 📅 Mar 10, 2026 — hace 10 días  │    │
│  │ Motivo rechazo: "Prefiero      │    │
│  │ mantener para largo plazo"    │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│  [🏠 Home] [📋 Recom] [📅 Agenda] [❓]  │
└─────────────────────────────────────────┘
```

#### Estados de Recomendación

| Estado | Badge Color | Significado |
|--------|-------------|-------------|
| **Pendiente** | Naranja | El cliente debe actuar |
| **Completada** | Verde | El cliente confirmó que la hizo |
| **Rechazada** | Gris | El cliente decidió no seguirla |
| **Expirada** | Rojo | Pasó el tiempo sugerido sin acción |
| **En revisión** | Azul | El coach la está evaluando |

#### Detalle de Recomendación (Expanded)

```
┌─────────────────────────────────────────┐
│  RECOMENDACIÓN #0234                    │
│  Rebalancear portafolio                 │
├─────────────────────────────────────────┤
│  TIPO: Rebalancear                      │
│  STATUS: Pendiente                      │
│  FECHA: Mar 22, 2026                    │
│  COACH: Carlos Mendoza (@carlosm)      │
│                                         │
│  ─────────────────────────────────────  │
│  QUÉ HACER:                            │
│  Vender $625 de VXUS                   │
│  Comprar $625 de BND                   │
│                                         │
│  POR QUÉ:                              │
│  "Tu portafolio está 8% más agresivo  │
│  de lo que recomienda tu perfil. Para  │
│  mantener el balance correcto, vamos   │
│  a mover un poco a bonos."             │
│                                         │
│  IMPACTO ESTIMADO:                     │
│  Reduce tu risk score de 7.2 a 6.5    │
│  (más cerca de tu objetivo de 6.0)      │
│                                         │
│  ─────────────────────────────────────  │
│  📅 Completar antes de: Mar 29, 2026   │
│  (7 días)                               │
│                                         │
│  [Ya la hice ✓]                        │
│  [Necesito más tiempo]                  │
│  [No quiero hacerlo]                    │
│  [Tengo duda — hablar con coach]       │
│                                         │
│  [Cerrar]                               │
└─────────────────────────────────────────┘
```

---

### 3.4 CALENDARIO DE REVISIONES

#### Objetivo
Mostrar el calendario de próximas revisiones y eventos importantes del portafolio.

#### Layout

```
┌─────────────────────────────────────────┐
│  [←]  Calendario                       │
├─────────────────────────────────────────┤
│       ◀  Marzo 2026  ▶                 │  ← Month navigator
├─────────────────────────────────────────┤
│  Lu   Ma   Mi   Ju   Vi   Sa   Do     │
│   1    2    3    4    5    6    7      │
│   8    9   10   11   12   13   14      │
│  15   16   17   18   19   20   21      │
│ [●]  23   24   25   26   27   28      │  ← ● = event
│  29   30   31    1    2    3    4      │
│                                         │
├─────────────────────────────────────────┤
│  PRÓXIMOS EVENTOS                      │
│  ┌─────────────────────────────────┐    │
│  │ 📅 Mar 29 — Revisión Mensual   │    │
│  │    10:00 AM (tu hora)           │    │
│  │    Revisión de portafolio +     │    │
│  │    próximos movimientos         │    │
│  │    [Agregar a Google Calendar]  │    │
│  │    [Agregar a iCal]             │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 📅 Abr 15 — Revisión Trimestral │    │
│  │    10:00 AM (tu hora)           │    │
│  │    Análisis Q1 + rebalanceo    │    │
│  │    [Agregar a calendario]       │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ⏰ Recordatorio: exDividend     │    │
│  │    Mar 25 — VTI va ex-dividendo  │    │
│  │    Si quieres el dividendo,    │    │
│  │    compra antes del 24.        │    │
│  └─────────────────────────────────┘    │
│                                         │
│  HISTÓRICO                              │
│  ┌─────────────────────────────────┐    │
│  │ ✓ Feb 28 — Revisión Mensual    │    │
│  │   "Todo en orden. Continuar    │    │
│  │   con el plan."                 │    │
│  └─────────────────────────────────┘    │
│  ┌─────────────────────────────────┐    │
│  │ ✓ Jan 31 — Revisión Mensual    │    │
│  │   "Portafolio grew 4%. Bien!"  │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│  [🏠 Home] [📋 Recom] [📅 Agenda] [❓] │
└─────────────────────────────────────────┘
```

#### Estados del Calendario

| Estado | Descripción |
|--------|-------------|
| **Con eventos** | Muestra dots en los días con eventos |
| **Mes actual** | Resalta el día de hoy |
| **Eventos cerca** | Badge en header "Tienes evento en 3 días" |
| **Sin eventos** | Mensaje: "No hay eventos programados. Tu coach programme una revisión pronto." |

---

### 3.5 CONFIGURACIÓN DE ALERTAS

#### Objetivo
Permitir al cliente personalizar qué notificaciones recibe y cómo.

#### Layout

```
┌─────────────────────────────────────────┐
│  [←]  Alertas y Notificaciones          │
├─────────────────────────────────────────┤
│                                         │
│  DESEMPEÑO                              │
│  ┌─────────────────────────────────┐    │
│  │ 📉 Caída significativa          │    │
│  │    Cuando mi portafolio cae     │    │
│  │    más de: [5%    ▼]            │    │
│  │    [✓] Notificar por Telegram   │    │
│  │    [ ] Notificar por email      │    │
│  └─────────────────────────────────┘    │
│  ┌─────────────────────────────────┐    │
│  │ 📈 Ganancia significativa        │    │
│  │    Cuando mi portafolio sube    │    │
│  │    más de: [10%   ▼]            │    │
│  │    [✓] Notificar por Telegram   │    │
│  │    [ ] Notificar por email      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  RECOMENDACIONES                        │
│  ┌─────────────────────────────────┐    │
│  │ 📋 Nueva recomendación          │    │
│  │    Cuando tu coach recomienda  │    │
│  │    algo nuevo                   │    │
│  │    [✓] Notificar por Telegram   │    │
│  │    [ ] Notificar por email      │    │
│  └─────────────────────────────────┘    │
│  ┌─────────────────────────────────┐    │
│  │ ⏰ Recordatorio de acción        │    │
│  │    Cuando una recomendación     │    │
│  │    pendiente tiene 2 días       │    │
│  │    [✓] Notificar por Telegram   │    │
│  │    [ ] Notificar por email      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  REVISIONES                             │
│  ┌─────────────────────────────────┐    │
│  │ 📅 Recordatorio de revisión     │    │
│  │    [1 día antes ▼]              │    │
│  │    [✓] Notificar por Telegram   │    │
│  │    [ ] Notificar por email      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  RESUMEN SEMANAL                        │
│  ┌─────────────────────────────────┐    │
│  │ 📊 Resumen de la semana          │    │
│  │    [Cada domingo 6PM ▼]         │    │
│  │    [✓] Notificar por Telegram   │    │
│  │    [ ] Notificar por email      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  HISTORIAL DE ALERTAS                   │
│  Ver últimas 20 notificaciones          │
│  [Ver historial →]                      │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  ZONA SILENCIOSA                        │
│  ┌─────────────────────────────────┐    │
│  │ 🤫 No molestar                  │    │
│  │    [Activar ▼]                  │    │
│  │    No enviar notificaciones     │    │
│  │    entre: [10PM] y [8AM]        │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│  [🏠 Home] [📋 Recom] [📅 Agenda] [❓] │
└─────────────────────────────────────────┘
```

#### Opciones de Threshold

| Tipo | Opciones disponibles |
|------|---------------------|
| Caída/Ganancia | 1%, 2%, 3%, 5%, 7%, 10%, 15%, 20% |
| Recordatorio de revisión | 1 día, 2 días, 1 semana |
| Resumen semanal | Cada domingo, Cada lunes, Nunca |

---

### 3.6 PANTALLA ADICIONAL: SHAREABLE REPORT

#### Objetivo
Generar un reporte visual compartible que oculte datos sensibles si el usuario prefiere.

#### Layout

```
┌─────────────────────────────────────────┐
│  [←]  Compartir Resultados             │
├─────────────────────────────────────────┤
│                                         │
│  QUÉ INCLUIR                            │
│  ┌─────────────────────────────────┐    │
│  │ [✓] Retornos (período)          │    │
│  │ [✓] Valor total                 │    │
│  │ [ ] Detalle de posiciones       │    │
│  │ [ ] Nombres de activos          │    │
│  │ [ ] Montos en dollars ($)       │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  OPCIONES DE PRIVACIDAD                 │
│  ┌─────────────────────────────────┐    │
│  │ Modo: [Completo ▼]              │    │
│  │  • Completo: Todo visible       │    │
│  │  • Solo %: Solo porcentajes     │    │
│  │  • Anónimo: Solo comparación    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  FORMATO DE EXPORTACIÓN                 │
│  ┌────────────┐  ┌────────────┐         │
│  │   📱 PNG   │  │   📄 PDF   │         │
│  │  (Mobile)  │  │  (Archivo) │         │
│  └────────────┘  └────────────┘
│  ─────────────────────────────────────  │
│                                         │
│  PREVIEW                                │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │   MI RESUMEN VERTIX             │    │
│  │   Perfil: Equilibrado           │    │
│  │                                 │    │
│  │   Retorno YTD: +12.4%          │    │
│  │   vs Benchmark: +2.1%          │    │
│  │                                 │    │
│  │   [logo VERTIX]                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  [Compartir por Telegram]              │
│  [Compartir por WhatsApp]               │
│  [Descargar]                            │
│                                         │
└─────────────────────────────────────────┘
```

---

## 4. DATA MODELS (Dart)

### 4.1 Core Models

```dart
// ============================================
// PROFILE & ENUMS
// ============================================

enum ProfileType {
  conservador,   // Baja riesgo, mayor concentración en bonos
  equilibrado,   // 50/50 acciones/bonos
  agresivo,     // Alta exposición a acciones
  defensivo,    // Enfoque en preservación de capital
}

enum RecommendationType {
  comprar,
  vender,
  mantener,
  rebalancear,
  diversificar,
  esperar,
}

enum RecommendationStatus {
  pendiente,       // Cliente debe actuar
  completada,      // Cliente confirmó acción
  rechazada,       // Cliente decidió no seguir
  expirada,        // Pasó tiempo sin acción
  enRevision,      // Coach la está evaluando
}

enum AssetClass {
  accion,
  etf,
  bono,
  fijo,
  efectivo,
  cripto,
  otro,
}

enum NotificationChannel {
  telegram,
  email,
  inApp,
}

enum NotificationFrequency {
  instantaneo,
  diario,
  semanal,
  nunca,
}

enum PerformancePeriod {
  hoy,
  semana,
  mes,
  tresMeses,
  ytd,           // Year to Date
  unAnio,
  todo,
}

// ============================================
// CLIENTE
// ============================================

class Client {
  final String id;
  final String nombre;
  final String? email;
  final String telegramUserId;
  final ProfileType perfil;
  final String coachId;
  final DateTime fechaAlta;
  final ClientSettings settings;
  final DateTime lastLogin;

  // Calculado
  String get nombreSaludo {
    // "Hola, Juan" basado en hora del día
    // 6-12: "Buenos días, Juan"
    // 12-18: "Buenas tardes, Juan"
    // 18-6: "Buenas noches, Juan"
  }
}

class ClientSettings {
  final String moneda;           // "USD", "COP", "MXN"
  final String zonaHoraria;       // "America/Bogota"
  final NotificationPreferences notifications;
  final PrivacyPreferences privacy;
}

class NotificationPreferences {
  final Map<AlertType, NotificationChannel> canales;
  final Map<AlertType, NotificationFrequency> frecuencias;
  final Map<AlertType, double> umbrales; // Para umbrales de % (ej: {AlertType.caida: 5.0})
  final HorarioSilencioso? zonaSilenciosa;
}

class HorarioSilencioso {
  final String horaInicio;  // "22:00"
  final String horaFin;     // "08:00"
  final List<int> diasSemana; // [1,2,3,4,5] = Lunes a Viernes
}

class PrivacyPreferences {
  final bool mostrarMontoTotal;
  final bool mostrarDetallePosiciones;
  final bool compartirConCoach;
}

// ============================================
// PORTFOLIO & POSICIONES
// ============================================

class Portfolio {
  final String id;
  final String clienteId;
  final List<Position> posiciones;
  final double valorTotalActual;
  final double valorTotalInicial;   // Inversión total depositada
  final double retornoPorcentaje;   // % total
  final double retornoDinero;       // $ ganados/perdidos
  final Map<PerformancePeriod, PerformanceReturn> retornosPorPeriodo;
  final PortfolioAllocation allocation;
  final DateTime lastUpdated;
  final DateTime? fechaUltimoTrade;

  // Calculados
  double get daysSinceLastUpdate => DateTime.now().difference(lastUpdated).inHours / 24;
  
  bool get isStale => daysSinceLastUpdate > 4; // >4 horas = stale
  
  PerformanceReturn? get retornoHoy => retornosPorPeriodo[PerformancePeriod.hoy];
  PerformanceReturn? get retornoMes => retornosPorPeriodo[PerformancePeriod.mes];
  PerformanceReturn? get retornoYTD => retornosPorPeriodo[PerformancePeriod.ytd];
}

class Position {
  final String id;
  final String ticker;
  final String nombreCompleto;
  final AssetClass claseActivo;
  final int cantidadShares;
  final double precioPromedio;      // Costo promedio por share
  final double precioActual;
  final double valorTotal;           // cantidad * precioActual
  final double valorInicial;         // cantidad * precioPromedio
  final double retornoPorcentaje;    // (precioActual - precioPromedio) / precioPromedio * 100
  final double retornoDinero;        // (precioActual - precioPromedio) * cantidad
  final double pesoPortfolio;       // % del portfolio total
  final double dividendsRecibidos;
  final DateTime fechaPrimeraCompra;
  final bool fueRecomendacionCoach;
  final String? recomendacionId;    // Link a la recomendación si aplica

  // Calculados
  bool get esPosicionNueva => DateTime.now().difference(fechaPrimeraCompra).inDays < 30;
  bool get estaEnPerdida => retornoDinero < 0;
  
  double get yieldDividendo => dividendsRecibidos / valorTotal * 100;
}

class PerformanceReturn {
  final PerformancePeriod periodo;
  final double porcentaje;
  final double dinero;              // $ ganados/perdidos en ese período
  final double? benchmarkPorcentaje; // % del benchmark en el mismo período
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final List<DailyReturn>? historialDiario; // Para graficar

  // Calculado
  double get vsBenchmark => porcentaje - (benchmarkPorcentaje ?? porcentaje);
  bool get outperforming => vsBenchmark > 0;
}

class DailyReturn {
  final DateTime fecha;
  final double valorPortfolio;
  final double porcentajeCambio;
}

class PortfolioAllocation {
  final Map<AssetClass, double> porClaseActivo;    // {accion: 60%, bono: 30%, efectivo: 10%}
  final Map<String, double> porSector;              // {tecnologia: 25%, salud: 15%, ...}
  final Map<String, double> porGeografia;          // {eeuu: 50%, internacional: 40%, emergente: 10%}
  final Map<AssetClass, double> allocationObjetivo; // Qué debería tener según su perfil
  final Map<AssetClass, double> drift;              // Diferencia actual vs objetivo

  // Calculado
  double get driftTotal => drift.values.map((d) => d.abs()).reduce((a, b) => a + b) / 2;
  bool get necesitaRebalanceo => driftTotal > 5.0; // >5% drift = rebalancear
}

// ============================================
// RECOMENDACIONES
// ============================================

class Recommendation {
  final String id;
  final String coachId;
  final String clienteId;
  final RecommendationType tipo;
  final RecommendationStatus estado;
  final String ticker;
  final String nombreActivo;
  final int? cantidadSugerida;        // Shares a comprar/vender
  final double? montoSugerido;        // $ amount (alternativo a cantidad)
  final String rationale;             // Por qué el coach recomienda esto (en lenguaje simple)
  final String rationaleTecnico;      // Datos/razones técnicas (para coach)
  final DateTime fechaCreacion;
  final DateTime? fechaCompletada;
  final DateTime? fechaExpiracion;    // Cuándo expira si no se actúa
  final String? motivoRechazo;        // Si fue rechazada, por qué
  final ImpactoEstimado? impactoEstimado;
  final List<ActualizacionCoach> actualizaciones; // Threads del coach
}

class ImpactoEstimado {
  final double? riesgoEstimado;       // Cambio en risk score
  final double? retornoEstimado;       // Impacto en retorno esperado
  final String? explicacion;
}

class ActualizacionCoach {
  final String id;
  final String coachId;
  final String mensaje;
  final DateTime fecha;
  final bool esEdit;                  // Si es edición de la recomendación original
}

// ============================================
// REVISIONES
// ============================================

class Revision {
  final String id;
  final String clienteId;
  final String coachId;
  final DateTime fechaProgramada;
  final DateTime? fechaCompletada;
  final TipoRevision tipo;
  final String? tema;
  final String? notas;
  final String? resumen;               // Resumen post-revisión
  final List<AccionPostRevision> acciones;
}

enum TipoRevision {
  mensual,
  trimestral,
  anual,
  extraordinaria,
  onboarding,
}

class AccionPostRevision {
  final String descripcion;
  final bool completada;
  final DateTime? fechaCompletada;
}

// ============================================
// ALERTAS & NOTIFICACIONES
// ============================================

enum AlertType {
  cadaSignificativa,
  gananciaSignificativa,
  nuevaRecomendacion,
  recordatorioAccion,
  recordatorioRevision,
  resumenSemanal,
  exDividend,
  rebalanceoNecesario,
}

class AlertConfig {
  final AlertType tipo;
  final bool enabled;
  final NotificationChannel canal;
  final NotificationFrequency frecuencia;
  final double? umbral;               // Para % (ej: 5.0 = 5%)
}

class Alert {
  final String id;
  final AlertType tipo;
  final String titulo;
  final String mensaje;
  final DateTime fechaEnvio;
  final bool leida;
  final Map<String, dynamic>? metadata; // Datos adicionales (ej: {monto: 500, porcentaje: 5.2})
}

// ============================================
// BENCHMARKS
// ============================================

class Benchmark {
  final String id;
  final String nombre;
  final String ticker;
  final List<BenchmarkDataPoint> historial;

  double getReturnForPeriod(PerformancePeriod periodo, DateTime asOfDate) {
    // Calcula el retorno del benchmark en el período dado
  }
}

class BenchmarkDataPoint {
  final DateTime fecha;
  final double valor;
}

// ============================================
// TRADES MANUALES (cliente ejecuta fuera)
// ============================================

class TradeManual {
  final String id;
  final String clienteId;
  final String? recomendacionId;      // Link si fue respuesta a recomendación
  final String ticker;
  final int cantidad;
  final double precio;
  final DateTime fecha;
  final String plataforma;            // "Interactive Brokers", "TD Ameritrade", etc.
  final bool notificadoCoach;

  double get montoTotal => cantidad * precio;
}

// ============================================
// MARKET DATA
// ============================================

class MarketData {
  final String ticker;
  final double precioActual;
  final double cambioDia;
  final double cambioPorcentajeDia;
  final double? alto52Semanas;
  final double? bajo52Semanas;
  final double? dividendYield;
  final DateTime precioFecha;
  final bool esAcciones;              // vs esETF/bond/etc
}

// ============================================
// USER STORIES INTEGRATION
// ============================================

// US-014: Simulación "qué pasaría si"
class WhatIfSimulacion {
  final String recomendacionId;
  final double montoSimulado;
  final double? gananciaPerdidaAdicional; // $ que habría ganado si seguía
  final double? retornoAdicional;          // % adicional
  final String mensajeExplicativo;
}
```

---

## 5. COMPONENTES UI

### 5.1 Component Inventory

#### COMP-001: PortfolioValueCard
**Descripción:** Card principal que muestra el valor total del portafolio y retorno.

| Estado | Background | Texto Valor | Texto Retorno | Icono |
|--------|------------|-------------|---------------|-------|
| **Loading** | Skeleton gris | — | — | — |
| **Positive** | Verde claro (#E8F5E9) | Negro | Verde con ↑ | ↑ |
| **Negative** | Rojo claro (#FFEBEE) | Negro | Rojo con ↓ | ↓ |
| **Neutral** | Gris claro (#F5F5F5) | Negro | Gris | — |
| **Stale** | Igual + badge "Datos no actualizados" | — | — | ⚠️ |

**Props:**
```dart
class PortfolioValueCardProps {
  final double valorTotal;
  final double retornoPorcentaje;
  final double retornoDinero;
  final DateTime lastUpdated;
  final bool isPositive;
  final bool isLoading;
}
```

---

#### COMP-002: QuickStatCard
**Descripción:** Mini card para mostrar métricas rápidas (HOY, ESTE MES).

| Estado | Color | Contenido |
|--------|-------|-----------|
| **Positive** | Borde verde | Label + % + $ |
| **Negative** | Borde rojo | Label + % + $ |
| **Neutral** | Borde gris | Label + % + $ |

**Props:**
```dart
class QuickStatCardProps {
  final String label;           // "HOY", "ESTE MES", "YTD"
  final double porcentaje;
  final double dinero;
  final bool isPositive;
}
```

---

#### COMP-003: PositionListTile
**Descripción:** Tile para mostrar una posición en la lista del portafolio.

| Estado | Visual |
|--------|--------|
| **Default** | Ticker + nombre + valor + retorno % |
| **Expanded** | + Detalle: fecha compra, costo promedio, dividends, history |
| **New** | Badge "Nuevo" azul |
| **Underperform** | Badge "Atención" naranja |
| **Recommendation** | Badge "Recomendación" verde |

**Props:**
```dart
class PositionListTileProps {
  final Position position;
  final VoidCallback onTap;
  final VoidCallback? onAddTap;  // Para agregar a la posición
}
```

---

#### COMP-004: AllocationBar
**Descripción:** Barra horizontal que muestra el peso de una posición vs otras.

| Estado | Visual |
|--------|--------|
| **Default** | Barra segmentada con colores por clase de activo |
| **With Objective** | + Línea punteada mostrando el objetivo |

**Props:**
```dart
class AllocationBarProps {
  final Map<String, double> segments;  // {nombre: porcentaje}
  final Map<String, double>? objetivo;   // Para comparar vs objetivo
  final int maxBars;                    // Cuántas mostrar antes de "Otros"
}
```

---

#### COMP-005: RecommendationCard
**Descripción:** Card para mostrar una recomendación del coach.

| Estado | Badge | Color Badge | Acciones |
|--------|-------|-------------|----------|
| **Pendiente** | PENDIENTE | Naranja | [Ya la hice] [Ver detalles] |
| **Completada** | COMPLETADA ✓ | Verde | [Ver] |
| **Rechazada** | RECHAZADA | Gris | [Ver] |
| **Expirada** | EXPIRADA | Rojo | [Descartar] |
| **En Revision** | EN REVISIÓN | Azul | [Ver] |

**Props:**
```dart
class RecommendationCardProps {
  final Recommendation recomendacion;
  final VoidCallback onTap;
  final VoidCallback? onCompleteTap;
  final VoidCallback? onRejectTap;
  final Function(String)? onReasonTap;
}
```

---

#### COMP-006: AlertBanner
**Descripción:** Banner superior para alertas importantes.

| Variante | Color | Icono |
|----------|-------|-------|
| **Info** | Azul claro | ℹ️ |
| **Warning** | Amarillo claro | ⚠️ |
| **Success** | Verde claro | ✅ |
| **Urgent** | Rojo claro | 🔴 |

**Props:**
```dart
class AlertBannerProps {
  final String titulo;
  final String mensaje;
  final AlertVariant variante;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;
}
```

---

#### COMP-007: PerformanceChart
**Descripción:** Gráfico de línea para mostrar performance en el tiempo.

| Estado | Visual |
|--------|--------|
| **Loading** | Skeleton |
| **Default** | Línea + área debajo + benchmark punteado |
| **Empty** | Mensaje "No hay datos para mostrar" |

**Props:**
```dart
class PerformanceChartProps {
  final List<DailyReturn> data;
  final double? benchmarkReturn;
  final PerformancePeriod periodo;
  final bool showBenchmark;
  final bool interactive;  // Permitir drag para ver valores
}
```

---

#### COMP-008: CalendarWidget
**Descripción:** Calendario mensual con indicadores de eventos.

| Estado | Visual |
|--------|--------|
| **Default** | Días con dots en los que hay eventos |
| **With Event** | Dot de color bajo la fecha |
| **Today** | Highlight del día actual |
| **Selected** | Ring de selección |
| **Event Day Selected** | Muestra detalle del evento debajo |

**Props:**
```dart
class CalendarWidgetProps {
  final DateTime mesActual;
  final Map<DateTime, List<RevisionEvent>> eventos;
  final DateTime? selectedDate;
  final Function(DateTime) onDateSelected;
  final VoidCallback onPrevMonth;
  final VoidCallback onNextMonth;
}
```

---

#### COMP-009: ToggleSwitch
**Descripción:** Toggle para activar/desactivar notificaciones.

| Estado | Visual |
|--------|--------|
| **On** | Track verde, thumb a la derecha |
| **Off** | Track gris, thumb a la izquierda |
| **Disabled** | Gris con opacidad 50% |

**Props:**
```dart
class ToggleSwitchProps {
  final bool value;
  final Function(bool) onChanged;
  final bool disabled;
}
```

---

#### COMP-010: DropdownSelector
**Descripción:** Selector de opciones en dropdown (para thresholds, frecuencias).

| Estado | Visual |
|--------|--------|
| **Closed** | Muestra valor seleccionado + chevron |
| **Open** | Lista de opciones con check en selección |
| **Disabled** | Gris, no clickeable |

**Props:**
```dart
class DropdownSelectorProps<T> {
  final T value;
  final List<DropdownOption<T>> options;
  final Function(T) onChanged;
  final bool disabled;
}
```

---

#### COMP-011: EmptyState
**Descripción:** Estado vacío cuando no hay datos.

| Contexto | Visual |
|----------|--------|
| **Sin posiciones** | Ilustración + "Aún no tienes inversiones" + CTA |
| **Sin recomendaciones** | Ilustración + "Tu coach aún no ha dado recomendaciones" |
| **Sin eventos** | Ilustración + "No hay eventos programados" |

**Props:**
```dart
class EmptyStateProps {
  final EmptyStateType tipo;
  final String titulo;
  final String mensaje;
  final String? ctaLabel;
  final VoidCallback? onCtaTap;
}
```

---

#### COMP-012: LoadingSkeleton
**Descripción:** Skeleton para estados de carga.

| Variante | Uso |
|----------|-----|
| **Text** | Líneas de texto simuladas |
| **Card** | Card rectangular con shimmer |
| **Chart** | Área de gráfico con shimmer |
| **List** | Lista de tiles simulados |

---

#### COMP-013: ErrorState
**Descripción:** Estado de error con retry.

| Elemento | Contenido |
|----------|-----------|
| **Icon** | ⚠️ o 🔄 |
| **Titulo** | "No se pudo cargar" |
| **Mensaje** | Explicación breve del error |
| **Botón** | "Reintentar" |

**Props:**
```dart
class ErrorStateProps {
  final String titulo;
  final String mensaje;
  final VoidCallback onRetry;
}
```

---

#### COMP-014: ShareableReportPreview
**Descripción:** Preview del reporte compartible.

| Elemento | Contenido |
|----------|-----------|
| **Container** | Mock del reporte con diseño real |
| **Watermark** | "Asesorado por VERTIX" (si está activado) |
| **Privacy indicators** | Muestra qué está oculto |

---

#### COMP-015: BenchmarkComparison
**Descripción:** Widget que muestra performance vs benchmark.

| Elemento | Contenido |
|----------|-----------|
| **Tu retorno** | % con color |
| **Benchmark** | % del benchmark |
| **Diferencia** | +X% o -X% |
| **Visual** | Barras o indicador |

---

## 6. CALCULATIONS

### 6.1 Retorno Simple (TWR — Time-Weighted Return)

El retorno se calcula usando **Time-Weighted Return** para evitar distorsiones por flujos de dinero:

```
Retorno % = ((Valor Final - Valor Inicial - Flujos) / Valor Inicial) × 100
```

**Donde:**
- `Valor Final` = Valor actual del portfolio
- `Valor Inicial` = Valor al inicio del período
- `Flujos` = Depósitos o retiros netos durante el período

### 6.2 Retorno por Período

| Período | Definición | Cálculo |
|---------|------------|---------|
| **HOY** | Desde el cierre de ayer hasta ahora | `(valorActual - valorCierreAnterior) / valorCierreAnterior` |
| **SEMANA** | Últimos 7 días calendario | `((1+r1) × (1+r2) × ... × (1+rn)) - 1` |
| **MES** | Últimos 30 días | Mismo método geométrico |
| **YTD** | Desde 1 de enero hasta hoy | Método geométrico |
| **1 AÑO** | Últimos 365 días | Método geométrico |
| **TOTAL** | Desde primera inversión hasta hoy | Método geométrico con flujos |

### 6.3 Costo Promedio Ponderado (TWAP)

Para cada posición:
```
Costo Promedio = (Cantidad1 × Precio1 + Cantidad2 × Precio2 + ...) / TotalCantidad
```

### 6.4 Qué pasa si el cliente hace trades fuera del portafolio

**Scenario:** El cliente compra acciones por su cuenta (fuera de VERTIX) y NO lo registra.

**Impacto:**
1. El valor del portafolio en VERTIX no reflejará esa inversión
2. El retorno % seguirá calculándose sobre el valor tracked
3. El coach no tendrá visibilidad de esa posición

**Mitigación:**
- **UI:** Prompts regulares para registrar trades externos
- **Tracking:** Si el cliente tiene linked account (futuro), se detecta automáticamente
- **Disclaimer:** Mostrar siempre "Este portafolio refleja solo inversiones trackeadas"

**Si el cliente SÍ lo registra (TradeManual):**
1. Se crea un `TradeManual` con `notificadoCoach = false`
2. Se agrega a la posición existente o se crea nueva
3. Se recalcula costo promedio con el nuevo purchase
4. Se envía notificación al coach para que actualice recomendaciones
5. El retorno recalcula con nueva información

### 6.5 Benchmark Comparison

**Benchmarks por perfil:**

| Perfil | Benchmark | Composición |
|--------|-----------|------------|
| Conservador | AGG (Bloomberg US Aggregate Bond) | 80% AGG + 20% SPY |
| Equilibrado | 60/40 (SPY 60% + AGG 40%) | 60% SPY + 40% AGG |
| Agresivo | SPY (S&P 500) | 90% SPY + 10% BND |
| Defensivo | BLV (Long Treasury) | 60% BLV + 40% SPY |

**Cálculo de outperformance:**
```
Outperformance = Tu Retorno % - Benchmark Retorno %
```

**Display:**
- Si `> 0`: "Has outperformed el benchmark por X%"
- Si `< 0`: "El benchmark te ha superado por X%"
- Si `≈ 0` (±0.5%): "En línea con el benchmark"

**Nota importante:** El benchmark comparison es informativo, no prescriptivo. Un portafolio defensivo no debería compararse con SPY directamente.

### 6.6 Drift y Rebalanceo

**Drift** = Diferencia entre la allocation actual y la objetivo:

```
Drift (clase) = Allocation Actual % - Allocation Objetivo %
```

**Rebalanceo recomendado cuando:**
- Drift total > 5% para perfiles conservadores
- Drift total > 7% para perfiles agresivos
- Cualquier posición individual > 10% fuera de objetivo

**Fórmula de drift total:**
```
Drift Total = Σ |Drift_i| / 2
```
(Dividimos entre 2 porque los drifts opuestos se cancelan)

---

## 7. EDGE CASES

### EC-001: Cliente sin inversiones todavía

**Situación:** Cliente nuevo que completó onboarding pero aún no ha hecho su primera inversión.

**UI a mostrar:**
```
┌─────────────────────────────────────────┐
│  ¡Bienvenido a tu Dashboard!          │
│                                         │
│  Tu coach [Nombre] está preparando     │
│  tu plan de inversión personalizado.    │
│                                         │
│  📋 PRÓXIMOS PASOS:                    │
│                                         │
│  1. ✅ Completaste tu perfil de riesgo │
│  2. 🔄 Tu coach está creando tu plan   │
│  3. ⏳ Tu primera inversión está por   │
│      llegar...                          │
│                                         │
│  Tu coach te contactará por            │
│  Telegram pronto.                       │
│                                         │
│  [Ver estado de mi onboarding →]        │
└─────────────────────────────────────────┘
```

**Comportamiento:**
- No mostrar PortfolioValueCard (no hay datos)
- Mostrar EstimatedWaitTime si está disponible
- Si pasan 3+ días sin inversión, mostrar alerta al coach

---

### EC-002: Datos no actualizados

**Causas posibles:**
1. Mercado cerrado (fin de semana, holidays) — precios son del último cierre
2. API de market data down
3. Error de sincronización
4. Cliente sin conexión a internet

**UI a mostrar:**

```
┌─────────────────────────────────────────┐
│  ⚠️ Datos no actualizados              │
│                                         │
│  Última actualización: hace 6 horas     │
│  (Los mercados están cerrados)         │
│                                         │
│  Los precios que ves son del cierre    │
│  del [último día hábil].                │
│                                         │
│  [Recargar ahora]  [Entendido]         │
└─────────────────────────────────────────┘
```

**Lógica:**
- Si `lastUpdated > 4 horas` AND mercado abierto → Mostrar warning
- Si `lastUpdated > 4 horas` AND mercado cerrado → No mostrar warning
- Si `lastUpdated > 24 horas` SIN IMPORTAR qué → Mostrar error state con retry
- Si API falla → Error state con mensaje específico

---

### EC-003: Portafolio con pérdidas significativas

**Situación:** El portafolio del cliente está -15% o más desde que empezó.

**Cómo mostrarlo:**

**NO HACER:**
- ❌ Mostrar números rojos sin contexto (causa pánico)
- ❌ Ocultar el número negativo
- ❌ Usar lenguaje alarmista

**HACER:**
- ✅ Mostrar el número con contexto explicativo
- ✅ Explicar por qué (caída del mercado, no error del cliente)
- ✅ Mostrar que el plan sigue vigente
- ✅ Resaltar que "estar invertido es lo correcto" para el largo plazo

**UI:**

```
┌─────────────────────────────────────────┐
│  TU PORTAFOLIO                          │
│                                         │
│  Valor actual: $8,500                   │
│  Tu inversión:   $10,000               │
│                                         │
│  📉 -$1,500 (-15%)                     │
│                                         │
│  ───────────────────────────────────    │
│                                         │
│  💡 ENTENDIENDO TU BAJADA              │
│                                         │
│  En los últimos 6 meses, el mercado    │
│  ha caído un 18% debido a [razones].   │
│  Tu portafolio cayó menos: 15%.        │
│                                         │
│  Eso significa que estás mejor que     │
│  el promedio — ¡tu diversificación     │
│  está funcionando!                     │
│                                         │
│  📅 REVISIÓN PROGRAMADA:               │
│  Hablamos de esto en tu revisión del  │
│  29 de marzo.                           │
│                                         │
│  [Leer: Por qué las caídas son         │
│   oportunidades a largo plazo →]       │
└─────────────────────────────────────────┘
```

---

### EC-004: Posición individual con pérdida grande

**Situación:** Una posición específica está -30% o más.

**UI:**

```
┌─────────────────────────────────────────┐
│  VXUS  -28.5%                          │
│                                         │
│  ⚠️ Esta posición está por debajo     │
│  de tu punto de equilibrio.            │
│                                         │
│  POSIBLES RAZONES:                    │
│  • El mercado internacional cayó       │
│  • El sector está en ciclo de baja     │
│  • Divisas afectaron el retorno        │
│                                         │
│  TU COACH DICE:                        │
│  "Mantener. VXUS es parte del plan    │
│  de largo plazo. No vendas en pánico." │
│                                         │
│  ¿TIENES DUDA?                        │
│  [Hablar con tu coach ahora]           │
└─────────────────────────────────────────┘
```

---

### EC-005: Divergencia grande vs perfil objetivo

**Situación:** El portafolio driftó significativamente y el coach aún no ha recomendado rebalanceo.

**Trigger:** Si `driftTotal > 10%` y no hay recomendación de rebalanceo pendiente.

**UI (como alert al coach, no necesariamente visible al cliente inicialmente):**
- Coach recibe alerta interna
- Se genera recomendación de rebalanceo automáticamente
- Si pasan 5+ días, se le sugiere al cliente vía mensaje

---

### EC-006: Recomendación rechazada múltiples veces

**Situación:** Cliente ha rechazado 3+ recomendaciones del mismo tipo.

**UI:**
- Mostrar en perfil del cliente (para el coach)
- No penalizar al cliente ni insistir aggressively
- Preguntar gentilmente: "¿Hay algo que te preocupe de las recomendaciones?"

---

### EC-007: Cliente lleva mucho sin entrar al Dashboard

**Situación:** Cliente no abre el Dashboard en 30+ días.

**Trigger:** `daysSinceLastLogin > 30`

**Acciones:**
1. Coach recibe alerta
2. Coach contacta al cliente por Telegram
3. Al cliente se le muestra: "Han pasado X días desde tu última visita"

---

### EC-008: Valor extremadamente pequeño

**Situación:** Cliente tiene menos de $100 en el portafolio.

**UI:**
- Advertir que con montos pequeños, los retornos absolutos serán mínimos
- No mostrar retornos % en ventanas muy cortas (ruido)
- Sugerir que primero acumule más capital

---

### EC-009: Cliente con múltiples monedas

**Situación futura (V2):** Cliente tiene inversiones en USD, COP, MXN.

**Manejo MVP:**
- Mostrar todo en la moneda de preferencia del cliente (setting)
- Si tiene posiciones en otra moneda, mostrar conversión
-明示ar: "Incluye posiciones en USD. Conversión aplicada."

---

### EC-010: Trade executed incorrectly

**Situación:** Cliente dice que ejecutó una recomendación pero los números no cuadran.

**UI:**
```
┌─────────────────────────────────────────┐
│  ⚠️ Hay un problema con tu trade       │
│                                         │
│  Registraste: 10 shares de VTI @ $400  │
│                                         │
│  Nuestros datos muestran:              │
│  El precio de VTI ese día era $385    │
│                                         │
│  OPCIONES:                             │
│  1. [Corregir mi registro]            │
│  2. [Ver detalles del precio]          │
│  3. [Reportar problema a soporte]     │
└─────────────────────────────────────────┘
```

---

## 8. MVP SCOPE

### 8.1 Scope MVP (v1.0) — Launch mínimo viable

** 🎯 OBJETIVO:** Cliente puede ver su portafolio, retornos, y recomendaciones del coach. El coach puede dar seguimiento básico.

#### Incluido en MVP:

**Dashboard Home:**
- ✅ Valor total del portafolio
- ✅ Retorno % y $ (solo TOTAL y YTD)
- ✅ Top 5 posiciones con retorno
- ✅ Indicador de nueva recomendación (badge)
- ✅ Última actualización timestamp
- ✅ Loading states y error states

**Detalle de Portafolio:**
- ✅ Lista completa de posiciones
- ✅ Detalle expandido (ticker, cantidad, precio, retorno)
- ✅ Filtro por clase de activo
- ✅ Ordenar por valor/retorno/alfabético

**Retornos:**
- ✅ Retorno TOTAL (desde inicio)
- ✅ Retorno YTD
- ✅ Retorno del benchmark (hardcoded al inicio)
- ✅ Visualización de gain/loss con colores

**Recomendaciones:**
- ✅ Lista de recomendaciones del coach
- ✅ Status: Pendiente / Completada / Rechazada
- ✅ Ver detalle de cada recomendación
- ✅ Botón "Ya la hice" para marcar completada
- ✅ Rationale visible

**Alertas (básicas):**
- ✅ Toggle on/off por tipo (Telegram)
- ✅ Alerta de nueva recomendación
- ✅ Umbral configurable (hardcoded options: 5%, 10%, 15%)

**Configuración:**
- ✅ Moneda preferida (USD default)
- ✅ Zona horaria

#### NO Incluido en MVP (V2+):

- ❌ Retornos por período granulares (diario, semanal, mensual)
- ❌ Benchmark comparison dinámico
- ❌ Distribución por sector/geografía
- ❌ Calendario de revisiones
- ❌ Trade manual entry
- ❌ Reportes compartibles (PNG/PDF)
- ❌ Simulación "qué pasaría si"
- ❌ Onboarding flow
- ❌ Historial de alertas
- ❌ Zona silenciosa
- ❌ Resumen semanal automático
- ❌ Tax lot details
- ❌ News integration
- ❌ Multi-cuenta (vincular broker)

---

### 8.2 Priorización V2

| Feature | Prioridad | Complejidad | Notas |
|---------|-----------|-------------|-------|
| Trade manual entry | P1 | Media | Muy necesario para mantener data limpia |
| Calendario revisiones | P1 | Baja | Ya tenemos el modelo, solo UI |
| Retornos por período | P1 | Baja | Ya tenemos el modelo, agregar UI |
| Benchmark dinámico | P2 | Media | Requiere fetching de datos benchmark |
| Distribución sector/geografía | P2 | Media | Requiere data enrichment |
| Reportes compartibles | P2 | Media | Componente de exportación |
| Resumen semanal | P3 | Baja | Automation de notificación |
| Simulación qué pasaría si | P3 | Alta | Requiere lógica de projections |
| Onboarding flow | P3 | Media | Para nuevos clientes |
| Multi-cuenta/linking | P4 | Muy Alta | Integración con brokers (IB, etc.) |

---

### 8.3 Métricas de Éxito MVP

| Métrica | Target | Cómo se mide |
|---------|--------|--------------|
| **DAU/MAU ratio** | > 40% | Clientes activos / total clientes |
| **Avg sessions per week** | > 3 | Tracking analytics |
| **Time to first portfolio view** | < 30 seg | Onboarding completion → Dashboard |
| **Recommendation completion rate** | > 60% | Completadas / Pendientes |
| **NPS del módulo** | > 40 | Survey en-app (opcional) |
| **Support tickets related** | < 10% | Tickets / sesiones |
| **Crash-free sessions** | > 99% | Crashlytics |

---

### 8.4 Timeline tentativo

| Fase | Duración | Entregable |
|------|----------|------------|
| **Design** | 2 semanas | Mockups y specs completos |
| **Dev Backend** | 3 semanas | APIs, models, business logic |
| **Dev Frontend** | 3 semanas | UI screens, components |
| **QA & Bug fixes** | 2 semanas | Testing, polish |
| **Beta con 10 clientes** | 1 semana | Feedback real |
| **Launch** | — | Deploy to prod |

**Total estimado: 10-12 semanas**

---

## APÉNDICE

### A. Glosario de Términos

| Término | Definición |
|---------|------------|
| **TWR** | Time-Weighted Return — Método estándar para calcular retornos ignoring flujos de dinero |
| **YTD** | Year to Date — Desde el 1 de enero hasta hoy |
| **Benchmark** | Índice de referencia para comparar performance |
| **Drift** | Desviación de la allocation actual vs la objetivo |
| **Rebalanceo** | Acto de vender/comprar para volver a laallocation objetivo
| **Position** | Una tenencia individual dentro del portafolio (ej: 50 shares de VTI) |
| **Share** | Una acción o unidad de un ETF |
| **Dividend** | Distribución de ganancias de una empresa a shareholders |
| **Yield** | Dividend yield — Dividendo anual / Precio de la acción |
| **Ex-dividend** | Fecha a partir de la cual un comprador NO tiene derecho al próximo dividendo |

### B. Referencias de Diseño

| Referencia | Uso |
|------------|-----|
| **Personal Capital** | Inspiración para dashboard summary card |
| **Robinhood** | Diseño de position list, colores minimalistas |
| **Bloomberg** | Precisión de datos, información densa pero organizada |
| **Wealthfront** | Lenguaje simple, explicaciones contextuales |

### C. Tech Stack Sugerido

| Capa | Tecnología |
|------|------------|
| **Mobile (Flutter)** | Flutter 3.x, Provider/Bloc para state management |
| **Backend API** | Node.js + Express, o Go para high performance |
| **Database** | PostgreSQL (clientes, portfolios), TimescaleDB (time-series para precios) |
| **Market Data** | Polygon.io o Alpha Vantage para market data API |
| **Notifications** | Telegram Bot API, SendGrid para email |
| **Analytics** | Mixpanel o Amplitude |

### D. Integraciones Futuras

| Integración | Beneficio | Complejidad |
|-------------|-----------|-------------|
| **Interactive Brokers** | Auto-import trades, posiciones reales | Alta |
| **Alpaca** | Trading integrado | Media |
| **Plaid** | Read-only bank/broker connections | Media |
| **Yahoo Finance** | Market data free tier | Baja |

---

## CHANGELOG

| Versión | Fecha | Cambios |
|---------|-------|---------|
| 1.0 | 2026-03-30 | Initial draft — PM Senior VERTIX |

---

*Documento creado siguiendo estándares de PM de fintech: Robinhood, Bloomberg, Personal Capital, Wealthfront.*
