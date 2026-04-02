# VERTIX — Módulo Simulador de Portafolio
## Especificación de Producto v1.0

---

> **Producto Manager:** Spec creada con 15+ años de experiencia en fintech, banking digital y productos de inversión para Latam.
> **Fecha:** 2026-03-30
> **Audiencia de lectura:** Developer backend/frontend, designer, stakeholder técnico
> **Meta:** Que cualquier developer competente pueda implementar este módulo sin ambigüedades.

---

# 1. CONCEPT & VISION

## 1.1 ¿Qué es?

**VERTIX Simulador de Portafolio** es un módulo interactivo dentro de la app de coaching de inversión vía Telegram que permite a los usuarios visualizar cómo habría evolucionado su dinero si lo hubieran invertido en el pasado siguiendo uno de los 4 perfiles de inversión predefinidos.

Es una herramienta de **educación financiera gamificada** — no es asesoría legal ni financiera, es un simulador que convierte datos históricos枯燥 en insights accionables.

## 1.2 ¿Para quién es?

| Segmento | Perfil | Motivación |
|----------|--------|------------|
| **Millennials Latam (25-40)** | Intermedio | "No sé si estoy invirtiendo bien. Quiero comparar." |
| **Profesionistas junior** | Principiante | "Nunca he invertido. Quiero ver qué habría pasado." |
| **Ahorradores tradicionales** | Conservador | "Prefiero no arriesgar. ¿Cuánto pierdo por no invertir?" |
| **Expats/Diáspora** | Intermedio-Alto | "Tengo USD dormidos. Quiero saber opciones." |

**Idioma:** Español neutro (evitar voseo, preferir "tú" / "usted" según contexto)
**Moneda de visualización:** USD principalmente, con conversión opcional a moneda local (MXN, COP, ARS, PEN)
**Contexto cultural:** Latam — usuarios familiarizados con apps de fintech (Nubank, Ualá, Mercado Pago) pero no necesariamente con Wall Street.

## 1.3 ¿Qué problema resuelve?

| Problema | Solución en VERTIX |
|----------|-------------------|
| "No sé si mi dinero está trabajando para mí" | Simulación vs. "dinero bajo el colchón" |
| "Invertir es para ricos / intimidante" | Onboarding simple, montos accesibles desde $100 USD |
| "No entiendo qué es un ETF" | Perfiles pre-configurados sin jerga |
| "Quiero empezar pero tengo miedo" | Visualizar riesgo/retorno sin dinero real |
| "Me da pereza investigar" | Un click = simulación completa |

## 1.4 ¿Cómo se siente usar VERTIX?

### Feel & Tone

| Dimensión | Descripción |
|-----------|-------------|
| **Profesional pero accesible** | No parece "banco old school", tampoco "cripto bro" |
| **Visual** | Gráficos claros, minimalismo funcional, data pesada digerible |
| **Confianza** | Números verificables, fuentes claras, sin exageraciones |
| **Motivacional** | "Mira cuánto habrías ganado" — refuerzo positivo, no miedo |
| **Rápido** | 3 inputs → resultado en < 2 segundos |

### Copy Guidelines

- ✅ "Tu inversión hubiera crecido **+47%** en 5 años"
- ✅ "Con $1,000 hace 3 años, hoy tendrías..."
- ❌ "Tasa interna de retorno compuesto..."
- ❌ "Tu portfolio habría experimentado una volatilidad de..."

## 1.5 Diferenciador vs. Competencia

| Competencia | VERTIX Diferenciador |
|-------------|---------------------|
| **Investing.com** | Más simple, en español, perfiles pre-configurados |
| **Yale Budget Calculator** | Gamificado, benchmarks vs. perfiles VERTIX |
| **Finrazol** | Integración Telegram nativa, sin descargarlo |
| **SimuladorBroker** | Mobile-first, UX optimizado para chat |
| **Bimo** | Visualización histórica, no solo projections |

**Diferenciador principal:** VERTIX vive donde ya está el usuario (Telegram), no requiere bajar otra app. La simulación es el primer touchpoint para convertir usuarios en clientes del coaching.

---

# 2. USER STORIES Y FLUJOS

## 2.1 User Stories — Core Flows

---

### US-01: El curioso principiante

```
Given:   Un usuario que abrió VERTIX por primera vez y nunca ha invertido
When:    Toca el botón "Simular" sin saber qué esperar
Then:    Ve una pantalla de onboarding de 2 slides que explican:
         1. Qué es un perfil de inversión
         2. Qué significa "simular"
         Y un CTA: "Empezar simulación"
```

---

### US-02: Simulación rápida con默认值

```
Given:   Un usuario que quiere ver "qué habría pasado" sin pensar mucho
When:    Selecciona el perfil "Equilibrado", deja el monto en $1,000 (default)
         y el período en "1 año" (default)
Then:    Ve inmediatamente el resultado con:
         - Monto final simulado
         - % de retorno
         - Gráfico de evolución
         - Comparativa vs. inflación USD
```

---

### US-03: Comparativa entre perfiles

```
Given:   Un usuario que quiere comparar 2 perfiles antes de decidir
When:    Selecciona $5,000, 3 años, y toca "Comparar perfiles"
Then:    Ve una pantalla lado a lado con:
         - Perfil Conservador: +X% / $Z final
         - Perfil Equilibrado: +Y% / $W final
         - Highlight en el "ganador" del período seleccionado
         - Una línea explicativa: "El perfil Equilibrado ganó X% más
           pero con Y% más volatilidad"
```

---

### US-04: El escéptico — dinero bajo el colchón

```
Given:   Un usuario que cree que "invertir es perder dinero"
When:    Corre la simulación y ve "$1,000 hace 5 años = $1,850 hoy"
Then:    Ve también la comparativa:
         "Si lo hubieras guardado en dólares sin invertir:
          $1,000 (la inflación de USD en 5 años fue ~X%)"
         Mostrando que SI invertir tuvo retorno real positivo.
```

---

### US-05: El usuario de largo plazo — Jubilación

```
Given:   Un usuario de 35 años que quiere ver cuánto tendría a los 65
When:    Selecciona:
         - Perfil: Agresivo
         - Monto inicial: $10,000
         - Aporte mensual: $500
         - Período: 30 años (por defecto sugiere hasta edad 65)
Then:    Ve una proyección con:
         - Monto final proyectado (no histórico — diferente flujo)
         - Desglose: aportes propios vs. ganancias por inversión
         - Warning claro: "Esto es una proyección, no una promesa.
           Los retornos pasados no garantizan resultados futuros."
```

---

### US-06: El detallista — Quiere ver los números

```
Given:   Un usuario que no se conforma con el gráfico
When:    Toca "Ver desglose completo"
Then:    Ve una tabla con:
         - Año por año: valor inicial, aportes, retornos, valor final
         - Peor año (drawdown máximo)
         - Mejor año
         - Volatilidad anualizada
         - Sharpe Ratio (para usuarios avanzados — toggle)
```

---

### US-07: Compartir resultado

```
Given:   Un usuario que quiere presumir (o advice a un amigo)
When:    Toca el botón "Compartir"
Then:    Se genera una imagen con:
         - Logo VERTIX (discreto)
         - Perfil usado, monto, período
         - Monto final y % de retorno
         - Disclaimer pequeño: "Simulación, no asesoría"
         - Link o username de VERTIX
         Se puede compartir como imagen (PNG) por WhatsApp/Telegram.
```

---

### US-08: El usuario repeat — Guardar simulación

```
Given:   Un usuario que ya simuló antes y quiere comparar con nueva
When:    Hace una nueva simulación
Then:    Ve un mensaje: "Tu última simulación guardada fue hace X días:
         [resumen]. ¿Quieres compararla con esta?"
         Si acepta → pantalla de comparativa histórica.
```

---

### US-09: El usuario que se arrepiente (loss aversion)

```
Given:   Un usuario que simuló 5 años y ve que perdió -12% (perfil Agresivo,
         período 2020-2025 incluyendo COVID crash)
When:    Ve el resultado negativo
Then:    El diseño debe:
         - NO alarmar ni hacer shame
         - Mostrar contexto: "En 2020 hubo una corrección del -34% en 33 días.
           Los perfiles agresivos se recuperaron en X meses."
         - Sugerir: "Quizás un perfil Equilibrado habría sido menos volátil"
         - Evitar: colores rojos aggressive, mensajes de pérdida punitivos
```

---

### US-10: El usuario móvil — Flujo corto

```
Given:   Un usuario en Telegram que abrió VERTIX desde un enlace
When:    Llega directo al simulador sin login
Then:    Puede hacer UNA simulación completa sin registro.
         Si quiere guardar/comparar/ver más → prompt de registro.
         Registro = número de Telegram (SSO OAuth Telegram).
```

---

## 2.2 Flujo de Navegación Macro

```
[ENTRY POINT — Telegram Bot]
       │
       ▼
[MENU PRINCIPAL]
├── "Simular portafolio"  ──────────────────┐
├── "Mis simulaciones"                      │
├── "Aprender"                              │
└── "Hablar con coach"                      │
                                            │
       ▼                                    │
[ONBOARDING (1ra vez)]                     │
  └── 2 slides explicativos                │
       CTA: "Empezar"                       │
                                            │
       ▼                                    │
[PANTALLA SIMULADOR] ◄─────────────────────┘
  ├── Seleccionar Perfil
  ├── Ingresar Monto Inicial
  ├── Seleccionar Período
  ├── [Simular] ──► Loading ──► [RESULTADO]
  └── [Comparar perfiles]
                        │
                        ▼
              [PANTALLA RESULTADO]
                ├── Gráfico evolución
                ├── Número final grande
                ├── % retorno
                ├── vs. Inflación
                ├── CTA: Compartir
                ├── CTA: Ver detalle
                └── CTA: Nueva simulación
                              │
                              ▼
                    [PANTALLA DETALLE]
                      └── Tabla año por año
```

---

# 3. DISEÑO DETALLADO DE PANTALLAS

## 3.1 Pantalla: Onboarding (primera vez)

### Nombre técnico: `OnboardingScreen`

### Layout (wireframe):

```
┌─────────────────────────────────────┐
│                                     │
│         [SKIP >>]                   │
│                                     │
│     ┌───────────────────────┐       │
│     │                       │       │
│     │   [ILUSTRACIÓN 1]     │       │
│     │   📈 Gráfico upward   │       │
│     │                       │       │
│     └───────────────────────┘       │
│                                     │
│     ¿Qué hubiera pasado si         │
│     hubieras invertido hace          │
│     3 años?                         │
│                                     │
│     Simula cómo habría crecido     │
│     tu dinero con cualquiera de     │
│     nuestros 4 perfiles             │
│     de inversión.                   │
│                                     │
│                                     │
│     ● ○ ○ ○ ○  (progress dots)      │
│                                     │
│     [     Continuar    ]            │
│                                     │
└─────────────────────────────────────┘
```

### Elementos UI:

| Elemento | Tipo | Descripción |
|----------|------|-------------|
| Skip button | TextButton | Top-right, gris, "Saltar" |
| Illustration | Image/SVG | Ilustración fintech (vectorial) |
| Title | H1 | "¿Qué hubiera pasado si hubieras invertido?" |
| Body | Body1 | Explicación en 2 líneas |
| Progress dots | Row of dots | 3-5 dots, dot activo = filled |
| Continue button | PrimaryButton | Full-width, alto 56px |

### Estados:

| Estado | Comportamiento |
|--------|----------------|
| **Slide 1** | Perfiles explicados |
| **Slide 2** | Cómo funciona la simulación |
| **Slide N** | CTA final → Ir a simulador |
| **Loading** | Swipe animado entre slides |

### Animaciones/Transiciones:

- Swipe horizontal para navegar entre slides (300ms ease-out)
- Dots: scale 1.0 → 1.2 con 200ms para el activo
- Continue button: appear from bottom (translateY 20 → 0, 250ms)

---

## 3.2 Pantalla: Selector de Perfil

### Nombre técnico: `ProfileSelector`

### Layout:

```
┌─────────────────────────────────────┐
│  ← Back                    ?        │
│                                     │
│  ¿Cuál es tu perfil?               │
│  Conoce cómo invertimos para ti    │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🛡️ CONSERVADOR              │   │
│  │ Rendimiento estable          │   │
│  │ Bajo riesgo                   │   │
│  │ ─────────────────────         │   │
│  │ 60% Bonos / 30% ETFs / 10% Cash│  │
│  │ [Seleccionar]                 │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ ⚖️ EQUILIBRADO              │   │
│  │ Equilibrio riesgo-rendimiento│  │
│  │ ─────────────────────         │   │
│  │ 50% ETFs USA / 30% Bonos /   │   │
│  │ 20% Acciones internacionales  │   │
│  │ [Seleccionar]                 │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🚀 AGRESIVO                 │   │
│  │ Máximo crecimiento           │   │
│  │ ─────────────────────         │   │
│  │ 80% Acciones USA / 20% ETFs  │   │
│  │ [Seleccionar]                 │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🛡️‍🛡️ DEFENSIVO              │   │
│  │ Protege tu capital           │   │
│  │ ─────────────────────         │   │
│  │ 40% Bonos / 40% Cash / 20% ETFs│  │
│  │ [Seleccionar]                 │   │
│  └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

### Elementos UI:

| Elemento | Tipo | Notas |
|----------|------|-------|
| Header bar | AppBar | Back arrow, help icon |
| Title | H2 | "¿Cuál es tu perfil?" |
| Subtitle | Caption | "Conoce cómo invertimos para ti" |
| Profile cards | Cards (4) | Cada uno con: icono, nombre, tagline, composición, botón |
| Tooltip (?) | Icon | Muestra modal con explicación de cada perfil |

### Estados de Profile Card:

| Estado | Visual |
|--------|--------|
| **Default** | Borde gris claro, fondo blanco |
| **Selected** | Borde primary color (azul VERTIX), fondo tinte azul 5% |
| **Disabled** | Opacidad 50%, no clickeable (nunca en MVP) |

### Animaciones:

- Cards: stagger entrance (100ms delay entre cada, fade + slide up)
- Selected: border animate 200ms, scale 1.0 → 1.02 → 1.0
- Help modal: slide up 300ms ease-out con backdrop blur

---

## 3.3 Pantalla: Input de Simulación

### Nombre técnico: `SimulationInputScreen`

### Layout:

```
┌─────────────────────────────────────┐
│  ← Back              Mi simulación  │
│                                     │
│  Configura tu simulación            │
│                                     │
│  ─────────────────────────────────  │
│                                     │
│  Monto inicial                      │
│  ┌─────────────────────────────┐   │
│  │ 💵 $ [_______________]       │   │
│  └─────────────────────────────┘   │
│  Mínimo $100 · Máximo $1,000,000    │
│                                     │
│  Período                            │
│  ┌─────────────────────────────┐   │
│  │ [1 año] [2 años] [3 años]   │   │
│  │ [5 años] [10 años] [Custom] │   │
│  └─────────────────────────────┘   │
│                                     │
│  ¿Aportas mensualmente?            │
│  ┌─────────────────────────────┐   │
│  │ 💵 $ [_______________]       │   │
│  │ Opcional                     │   │
│  └─────────────────────────────┘   │
│                                     │
│  ─────────────────────────────────  │
│  Perfil: ⚖️ Equilibrado [Cambiar]  │
│  ─────────────────────────────────  │
│                                     │
│  [    🔮 Ver resultado    ]         │
│                                     │
│  ⚠️ Los resultados son simulaciones │
│  históricas, no garantías.          │
│                                     │
└─────────────────────────────────────┘
```

### Elementos UI:

| Elemento | Tipo | Validación |
|----------|------|------------|
| Monto input | TextField currency | $100-$1M, solo números, formateo automático de miles |
| Período selector | ChipGroup | 1, 2, 3, 5, 10 años + Custom |
| Custom período | TextField + Picker | Si elige Custom: slider 1 mes - 30 años |
| Aporte mensual | TextField currency | Opcional, 0-$50K, no requerido |
| Perfil display | Row | Muestra perfil seleccionado con link "Cambiar" |
| Simular button | PrimaryButton | Disabled hasta que monto válido |
| Disclaimer | Caption | Pie de página siempre visible |

### Estados:

| Estado | Visual |
|--------|--------|
| **Default** | Inputs vacíos, botón disabled |
| **Valid** | Monto ≥ $100, botón enabled con color primario |
| **Error** | Monto inválido → borde rojo, mensaje inline |
| **Loading** | Spinner en botón, inputs deshabilitados |

### Validaciones inline:

| Input | Regla | Mensaje de error |
|-------|-------|------------------|
| Monto | ≥ $100 | "El monto mínimo es $100 USD" |
| Monto | ≤ $1,000,000 | "El monto máximo es $1,000,000 USD" |
| Monto | No vacío | "Ingresa un monto para continuar" |
| Aporte mensual | ≤ $50,000 | "El aporte máximo mensual es $50,000 USD" |
| Aporte | Si puesto, ≥ $10 | "El aporte mínimo mensual es $10 USD" |

### Animaciones:

- Button: enable animation (opacity + color shift, 200ms)
- Error shake: translateX(0 → -5 → 5 → 0, 300ms) en el campo con error
- Período chips: selected chip scale bounce (1.0 → 1.1 → 1.0, 150ms)

---

## 3.4 Pantalla: Resultado de Simulación

### Nombre técnico: `SimulationResultScreen`

### Layout principal (hero):

```
┌─────────────────────────────────────┐
│  ← Nueva simulación      📤 Compartir│
│                                     │
│  Perfil Equilibrado · 3 años        │
│  ─────────────────────────────────  │
│                                     │
│  Tu inversión hubiera sido de       │
│                                     │
│       $ 8,742.50                    │
│       ↑ +74.3%                      │
│                                     │
│  Inicial: $5,000                    │
│  Aportes: $0                        │
│  Ganancias: +$3,742.50              │
│                                     │
│  ─────────────────────────────────  │
│                                     │
│  [📊 Gráfico de área]               │
│  ┌─────────────────────────────┐    │
│  │ $9K ────────────────────●   │    │
│  │                             │    │
│  │ $7K ──────────────●────     │    │
│  │                             │    │
│  │ $5K ──●─────────────────    │    │
│  │      2022   2023   2024   2025│  │
│  └─────────────────────────────┘    │
│                                     │
│  ─────────────────────────────────  │
│  Comparativas:                      │
│  · vs. Inflación USD: +8.2% extra  │
│  · vs. Cuenta de ahorro: +62.1% extra│
│  ─────────────────────────────────  │
│                                     │
│  [Ver desglose completo]             │
│                                     │
│  ¿Qué perfil reduce la volatilidad? │
│  [Comparar perfiles →]              │
│                                     │
└─────────────────────────────────────┘
```

### Layout — Versión con pérdida:

```
│                                     │
│       $ 4,120.00                    │
│       ↓ -17.6%                      │
│                                     │
│  [El período 2020-2022 incluyó      │
│   una corrección del -25% en        │
│   8 semanas. El perfil Equilibrado  │
│   se recuperó en 14 meses.]         │
│                                     │
│  ¿Quizás un perfil Defensivo?        │
│  [Ver simulación defensiva →]       │
│                                     │
```

### Elementos UI:

| Elemento | Tipo | Notas |
|----------|------|-------|
| Header bar | AppBar | Back (nueva simulación), share icon |
| Perfil badge | Chip | Nombre del perfil usado |
| Monto final | H1 hero | Tamaño 36-40sp, moneda formateada |
| Retorno % | Badge | Verde si positivo (↑), rojo si negativo (↓) |
| Desglose | Column | Inicial, aportes, ganancias |
| Gráfico | AreaChart | Evolución temporal, gradient fill |
| Comparativas | List tiles | vs inflación, vs cuenta ahorro |
| Ver más CTA | TextButton | Lleva a desglose completo |
| Comparar CTA | SecondaryButton | Lleva a pantalla comparativa |

### Estados:

| Estado | Visual |
|--------|--------|
| **Positive return** | Monto en verde oscuro, flecha arriba verde, Gains amount en verde |
| **Negative return** | Monto en rojo oscuro, flecha abajo rojo, Gains en rojo. Copy neutral/educativo, NO alarmista |
| **Zero return** | Monto igual al inicial, copy: "Sin cambios en este período" |
| **Loading** | Skeleton con shimmer en monto y gráfico |

### Animaciones:

- Monto final: count-up animation desde 0 al valor final (1.5 segundos, ease-out)
- Gráfico: draw animation de izquierda a derecha (1 segundo)
- Retorno badge: scale bounce al aparecer (0 → 1.2 → 1.0, 300ms)
- Cards de comparativa: stagger fade-in (100ms delay entre cada)

---

## 3.5 Pantalla: Desglose Completo

### Nombre técnico: `SimulationDetailScreen`

### Layout:

```
┌─────────────────────────────────────┐
│  ← Volver al resultado              │
│                                     │
│  Desglose · Perfil Equilibrado      │
│  $5,000 → $8,742.50 (3 años)        │
│                                     │
│  ┌─────────────────────────────┐    │
│  │ RESUMEN ANUAL               │    │
│  ├─────────────────────────────┤    │
│  │ Año    Inicio    Aporte  Fin  │    │
│  │ 2022  $5,000    $0     $4,800 │    │
│  │ 2023  $4,800    $0     $6,200 │    │
│  │ 2024  $6,200    $0     $7,500 │    │
│  │ 2025  $7,500    $0     $8,742 │    │
│  └─────────────────────────────┘    │
│                                     │
│  ┌─────────────────────────────┐    │
│  │ MÉTRICAS CLAVE              │    │
│  ├─────────────────────────────┤    │
│  │ Retorno total       +74.3%  │    │
│  │ Retorno anualizado   +20.4% │    │
│  │ Mejor año           +31.2%  │    │
│  │ Peor año            -12.5%  │    │
│  │ Volatilidad anual    14.8%  │    │
│  │ Sharpe Ratio          1.38  │    │
│  │ Drawdown máximo     -18.3%  │    │
│  └─────────────────────────────┘    │
│                                     │
│  [Ver en gráfico ↑]                 │
│                                     │
└─────────────────────────────────────┘
```

### Elementos UI:

| Elemento | Tipo | Notas |
|----------|------|-------|
| Header info | Column | Perfil, período, resumen |
| Tabla anual | DataTable | Columns: Año, Inicio, Aportes, Fin, Retorno % |
| Métricas card | Card | Grid 2x3 de métricas clave |
| Gráfico CTA | Button | Scroll/anchor al gráfico arriba |

### Estados:

| Estado | Visual |
|--------|--------|
| **Data loaded** | Tabla + métricas completas |
| **Loading** | Skeleton en tabla y métricas |
| **No data** | Mensaje: "No hay datos disponibles para este período" |

### Tooltips en métricas:

- **Sharpe Ratio:** Icon (?) → "Mide el retorno ajustado por riesgo. > 1 es bueno, > 2 es excelente."
- **Drawdown máximo:** "La peor caída desde un pico hasta un valle en este período."

---

## 3.6 Pantalla: Comparativa de Perfiles

### Nombre técnico: `ProfileComparisonScreen`

### Layout:

```
┌─────────────────────────────────────┐
│  ← Volver                          │
│                                     │
│  Comparativa de perfiles            │
│  $5,000 · 3 años                    │
│                                     │
│  ┌─────────────────────────────┐    │
│  │ [TOGGLE: Histórico / Futuro]│    │
│  └─────────────────────────────┘    │
│                                     │
│  Perfil        Retorno  Monto final│
│  ─────────────────────────────────  │
│  🛡️ Conservador +32%    $6,600    │  ← Barrita
│  ████████░░░░░░░░░░░░░░░░░░░░░░░░  │
│                                     │
│  ⚖️ Equilibrado  +74%    $8,742  │  ← Ganador (highlight)
│  ██████████████████░░░░░░░░░░░░░░  │
│                                     │
│  🚀 Agresivo     +89%    $9,450   │
│  █████████████████████░░░░░░░░░░░  │
│                                     │
│  🛡️‍🛡️ Defensivo    +18%    $5,900   │
│  ████░░░░░░░░░░░░░░░░░░░░░░░░░░░░  │
│                                     │
│  ─────────────────────────────────  │
│  Volatilidad (riesgo):              │
│  🛡️ Baja  ⚖️ Media  🚀 Alta  🛡️‍🛡️ Muy baja│
│                                     │
│  [Simular con Agresivo →]          │
│                                     │
│  ℹ️ Período seleccionado: 2022-2025│
│  Este período incluyó corrección   │
│  COVID (-34%) y recuperación.      │
│                                     │
└─────────────────────────────────────┘
```

### Elementos UI:

| Elemento | Tipo | Notas |
|---------|------|-------|
| Period badge | Chip | Período seleccionado, no editable aquí |
| Profile rows | Custom list tiles | Retorno + monto + mini bar chart |
| Winner highlight | Border/background | Verde suave en el perfil con mayor retorno |
| Volatilidad legend | Row of dots | Indicador visual de riesgo |
| CTA per profile | TextButton | "Simular con [Perfil]" → nueva simulación |

### Estados:

| Estado | Visual |
|--------|--------|
| **Win positive** | Mejor perfil = borde verde, badge "Mejor retorno" |
| **Win negative** | Menos pérdida = highlight neutral, mensaje educativo |
| **Loading** | Skeleton de rows |
| **Error** | "No pudimos cargar la comparativa" + retry button |

### Animaciones:

- Barras: width animate from 0 to % (staggered 100ms)
- Winner row: pulse glow (opacity 0.5 → 1.0, cada 2s, 3 veces)

---

## 3.7 Pantalla: Mis Simulaciones (Historial)

### Nombre técnico: `SimulationHistoryScreen`

### Layout:

```
┌─────────────────────────────────────┐
│  ← Volver                          │
│                                     │
│  Mis simulaciones                  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🔍 Buscar...                │   │
│  └─────────────────────────────┘   │
│                                     │
│  [All] [Esta semana] [Este mes]    │
│                                     │
│  ─────────────────────────────────  │
│                                     │
│  Hoy · 10:32 AM                     │
│  ┌─────────────────────────────┐   │
│  │ ⚖️ Equilibrado              │   │
│  │ $5,000 · 3 años              │   │
│  │ Resultado: $8,742 (+74%)     │   │
│  │              [Ver] [Borrar]  │   │
│  └─────────────────────────────┘   │
│                                     │
│  Ayer · 3:15 PM                    │
│  ┌─────────────────────────────┐   │
│  │ 🚀 Agresivo                 │   │
│  │ $10,000 · 5 años            │   │
│  │ Resultado: $18,200 (+82%)   │   │
│  │              [Ver] [Borrar]  │   │
│  └─────────────────────────────┘   │
│                                     │
│  ─────────────────────────────────  │
│  [Comparar simulaciones]            │
│                                     │
└─────────────────────────────────────┘
```

### Elementos UI:

| Elemento | Tipo | Notas |
|----------|------|-------|
| Search | TextField | Búsqueda por perfil o monto |
| Filter chips | ChipGroup | All, semana, mes, custom |
| Simulation cards | Cards | Fecha, perfil, monto, resultado, acciones |
| Actions | IconButtons | Ver (→), Borrar (🗑️) |
| Compare CTA | SecondaryButton | Bottom fixed |

### Estados:

| Estado | Visual |
|--------|--------|
| **With data** | Lista de cards |
| **Empty** | Ilustración + "Aún no tienes simulaciones guardadas" + CTA |
| **Loading** | Skeleton de cards |
| **Deleting** | Card con opacity 50%, spinner, luego fade out |

---

# 4. DATA & CÁLCULOS

## 4.1 Fuentes de Datos Históricos

### ETFs de Referencia por Perfil

| Perfil VERTIX | ETF Principal | ETF Secundario | Benchmark |
|---------------|----------------|-----------------|-----------|
| **Conservador** | AGG (iShares Core US Aggregate Bond) | BND (Vanguard Total Bond) | Bloomberg US Aggregate Bond |
| **Equilibrado** | VTI (Vanguard Total Stock Market) + AGG | SPY (S&P 500) | 60/40 benchmark |
| **Agresivo** | VTI (Vanguard Total Stock Market) | QQQ (Nasdaq 100) | S&P 500 |
| **Defensivo** | VGSH (Vanguard Short-Term Treasury) | BIL (SPDR 1-3 Month T-Bill) | 3-Month T-Bill |

### Datos Históricos — Fuente y Frecuencia

| Data | Fuente | Frecuencia | Latencia |
|------|--------|-------------|----------|
| Precios diarios ETF | Yahoo Finance API / Alpha Vantage | Daily adjusted close | T+1 |
| Dividendos | Yahoo Finance API | Accrual date | T+1 |
| Inflación USD | FRED (Federal Reserve Economic Data) | Monthly | 2 weeks lag |
| Bonos/ Treasuries | FRED | Daily | 1 day lag |

### Horizonte Temporal de Datos

| Período solicitado | Datos usados | Nota |
|--------------------|--------------|------|
| 1 mes | 1 mes + 1 día buffer | |
| 3 meses | 3 meses + 5 días buffer | |
| 1 año | 1 año exacto | |
| 2 años | 2 años exactos | |
| 3 años | 3 años exactos | |
| 5 años | 5 años exactos | |
| 10 años | 10 años exactos | |

> **Nota:** Para períodos > 5 años, usar mensual compounding para reducir llamada a APIs.

## 4.2 Fórmulas de Cálculo

### Retorno Total Simple

```
R_total = (V_final - V_inicial - Aportes_totales) / (V_inicial + Aportes_totales) × 100
```

Donde:
- `V_final` = Valor del portafolio al final del período
- `V_inicial` = Monto inicial invertido
- `Aportes_totales` = Suma de todos los aportes mensuales (si aplica)

### Retorno Anualizado (CAGR — Compound Annual Growth Rate)

```
CAGR = (V_final / V_inicial)^(1/n) - 1
```

Donde `n` = número de años.

**Con aportes mensuales:**

```
V_final = V_inicial × (1 + r)^n + PMT × [((1 + r)^n - 1) / r]

Donde:
- r = tasa mensual (CAGR mensual)
- n = número de meses
- PMT = aporte mensual
- V_inicial = inversión inicial
```

### Volatilidad Anualizada (Desviación Estándar)

```
σ_anual = σ_diaria × √252

Donde:
- σ_diaria = desviación estándar de retornos diarios
- 252 = días trading promedio por año
```

### Sharpe Ratio

```
Sharpe = (R_p - R_f) / σ_p

Donde:
- R_p = retorno del portafolio (anualizado)
- R_f = tasa libre de riesgo (usar T-Bill 3 meses)
- σ_p = volatilidad del portafolio (anualizada)
```

### Drawdown Máximo

```
Max_Drawdown = min[(Peak - Trough) / Peak] × 100

Para todos los peaks y troughs en el período
```

### Comparativa vs. Inflación

```
Ganancia_real = R_portafolio - Inflación_acumulada_USD

Inflación_acumulada = (1 + i1) × (1 + i2) × ... × (1 + in) - 1

Donde i = tasa de inflación mensual de FRED (CPIAUCSL)
```

### Comparativa vs. Cuenta de Ahorro (Benchmark)

```
Usar como benchmark: tasa promedio de savings account USD = 0.45% APY (2024)
Tasa mensual = 0.45% / 12 = 0.0375% mensual

V_ahorro = V_inicial × (1 + 0.0045/12)^n + PMT × [((1 + 0.0045/12)^n - 1) / (0.0045/12)]
```

## 4.3 Disclaimer Legal (Requerido)

El disclaimer DEBE aparecer:

1. **En pantalla de resultado:** Footer, texto pequeño (12sp)
2. **En imagen compartida:** Footer de imagen
3. **En desglose completo:** Header del modal de advertencia

### Texto obligatorio (en español):

```
⚠️ DISCLAIMER — SIMULACIÓN HISTÓRICA

Los resultados mostrados son simulaciones basadas en datos 
históricos de mercado y no representan promesas ni garantías 
de rendimiento futuro.

El desempeño pasado de cualquier instrumento financiero no 
garantiza resultados futuros. Los retornos pueden variar 
significativamente.

Esta herramienta es de carácter educativo y no constituye 
asesoría financiera, inversión o recomendación de compra/venta.

VERTIX no es una plataforma de brokerage ni regulada como tal.
Consultá con un asesor financiero certificado antes de tomar 
decisiones de inversión.

© VERTIX 2026 — Uso educativo únicamente.
```

### Versión corta (en imagen shareable):

```
⚠️ Simulación histórica. No es asesoría financiera. 
Los resultados pasados no garantizan rendimientos futuros.
vertix.app
```

## 4.4 Fallback / Cache Strategy

| Escenario | Estrategia |
|-----------|-----------|
| API de Yahoo Finance falla | Usar cache en Redis/Firestore con TTL 24h |
| No hay datos para período completo | Interpolación lineal + warning "Datos parciales" |

---

# 5. COMPONENT INVENTORY

## 5.1 Atoms (Componentes Base)

---

### ATM-01: Button — PrimaryButton

| Atributo | Valor |
|----------|-------|
| **Nombre** | `PrimaryButton` |
| **Descripción** | Botón principal de acción (CTA) |
| **Estados** | Default, Hover, Pressed, Disabled, Loading |
| **Variantes** | Large (56px height), Medium (48px), Small (36px) |

**Comportamiento:**
- Tap → ripple effect 300ms
- Disabled → opacity 40%, sin ripple
- Loading → reemplaza texto con CircularProgressIndicator (tamaño 20sp)
- Pressed → scale 0.98, 100ms

**Props:**
```dart
class PrimaryButtonProps {
  String label;           // Texto del botón
  VoidCallback? onPressed;
  bool isLoading;         // Muestra spinner
  bool isDisabled;        // Estado disabled
  PrimaryButtonSize size; // small, medium, large
  Color? backgroundColor; // Override opcional
  Color? textColor;       // Override opcional
}
```

**Specs de diseño:**
- Border radius: 12px
- Font: Inter SemiBold, 16sp (large), 14sp (medium), 12sp (small)
- Background default: `#2563EB` (azul VERTIX)
- Background hover: `#1D4ED8`
- Text: White
- Padding horizontal: 24px

---

### ATM-02: Button — SecondaryButton

| Atributo | Valor |
|----------|-------|
| **Nombre** | `SecondaryButton` |
| **Descripción** | Botón secundario/outline |
| **Estados** | Default, Hover, Pressed, Disabled |

**Comportamiento:**
- Tap → ripple effect (outline no fill en ripple)
- Disabled → opacity 40%

**Props:**
```dart
class SecondaryButtonProps {
  String label;
  VoidCallback? onPressed;
  bool isDisabled;
  SecondaryButtonSize size;
  Color? borderColor;
  Color? textColor;
}
```

**Specs:**
- Border radius: 12px
- Border: 1.5px solid `#2563EB`
- Background: transparent (default), `#EFF6FF` (hover)
- Text: `#2563EB`
- Height: igual que PrimaryButton según size

---

### ATM-03: Button — TextButton

| Atributo | Valor |
|----------|-------|
| **Nombre** | `TextButton` |
| **Descripción** | Botón inline/ghost |
| **Estados** | Default, Hover, Pressed, Disabled |

**Specs:**
- No border, no background
- Text color default: `#2563EB`
- Text color hover: `#1D4ED8`
- Text color disabled: `#94A3B8`
- Font: Inter Medium, 14sp
- Padding: 8px vertical, 12px horizontal

---

### ATM-04: TextField — CurrencyInput

| Atributo | Valor |
|----------|-------|
| **Nombre** | `CurrencyInput` |
| **Descripción** | Input formateado para moneda USD |
| **Estados** | Empty, Focused, Filled, Error, Disabled |

**Comportamiento:**
- Formatea automáticamente al escribir: `$1,000`, `$10,000`
- Solo acepta números y un decimal (`.`)
- Max length: 12 caracteres (para $999,999,999.99)
- Validación inline en blur (no en cada keystroke)
- Clear button aparece cuando hay contenido

**Props:**
```dart
class CurrencyInputProps {
  String label;             // Label superior
  double? value;           // Valor numérico
  double min;              // Mínimo permitido
  double max;              // Máximo permitido
  String? errorMessage;     // Mensaje de error
  bool isRequired;         // Si es requerido
  ValueChanged<double?>? onChanged;
  VoidCallback? onEditingComplete;
}
```

**Specs:**
- Height: 56px
- Border default: `#E2E8F0`, 1px
- Border focused: `#2563EB`, 2px
- Border error: `#DC2626`, 2px
- Border radius: 8px
- Label: inside float animation (300ms)
- Prefix: `$` en `#64748B`
- Font value: Inter Medium, 18sp

---

### ATM-05: ChipGroup — PeriodSelector

| Atributo | Valor |
|----------|-------|
| **Nombre** | `PeriodSelector` |
| **Descripción** | Selector de períodos predefinidos + custom |
| **Estados** | Ninguno selec., 1 selec., Custom activo |

**Opciones:**
- 1 año
- 2 años
- 3 años
- 5 años
- 10 años
- Custom (abre un slider/modal)

**Comportamiento:**
- Single selection obligatoria (min uno siempre seleccionado)
- Custom: abre `CustomPeriodPicker` (slider 1-360 meses)
- Animación de selección: scale bounce + color fill (200ms)

**Props:**
```dart
class PeriodSelectorProps {
  List<int> options;       // default: [1, 2, 3, 5, 10]
  int selectedPeriod;      // Valor en años
  bool showCustom;         // Mostrar opción custom
  ValueChanged<int>? onPeriodChanged;
  ValueChanged<int>? onCustomPeriodSelected; // meses si custom
}
```

**Specs:**
- Chip height: 36px
- Chip padding: 12px horizontal
- Chip border radius: 18px (pill)
- Chip selected: bg `#2563EB`, text white
- Chip unselected: bg `#F1F5F9`, text `#64748B`
- Gap entre chips: 8px

---

### ATM-06: Card — ProfileCard

| Atributo | Valor |
|----------|-------|
| **Nombre** | `ProfileCard` |
| **Descripción** | Tarjeta de selección de perfil de inversión |
| **Estados** | Default, Selected, Hover, Disabled |

**Comportamiento:**
- Tap → selecciona (deselecciona otros)
- Selected state visible con borde azul y badge check
- Long press → tooltip con descripción extendida

**Props:**
```dart
class ProfileCardProps {
  ProfileType profile;     // conservador, equilibrado, agresivo, defensivo
  bool isSelected;
  VoidCallback? onTap;
  bool isDisabled;
}
```

**Specs:**
- Width: 100% del contenedor
- Min height: 120px
- Padding: 16px
- Border radius: 16px
- Border default: `#E2E8F0`, 1px
- Border selected: `#2563EB`, 2px
- Background selected: `#F0F5FF`
- Shadow selected: 0 4px 12px rgba(37, 99, 235, 0.15)

---

### ATM-07: Chart — AreaChart (Gráfico de evolución)

| Atributo | Valor |
|----------|-------|
| **Nombre** | `PortfolioAreaChart` |
| **Descripción** | Gráfico de área mostrando evolución del portafolio |
| **Estados** | Loading (skeleton), Loaded, NoData, Error |

**Comportamiento:**
- Animate draw de izquierda a derecha (1 segundo)
- Touch/drag → tooltip con valor en ese punto
- Zoom in/out pinch gesture (opcional MVP)
- Grid lines horizontales con labels de valor
- X-axis: fechas (formato según período: "Ene 22" para años, "Mar" para meses)
- Y-axis: valores USD formateados

**Props:**
```dart
class PortfolioAreaChartProps {
  List<ChartDataPoint> data; // { date: DateTime, value: double }
  double height;              // default: 200px
  bool showTooltip;           // default: true
  bool animate;              // default: true
  Color? lineColor;           // Override color línea
  Color? fillGradientStart;   // Color inicio gradiente
  Color? fillGradientEnd;     // Color fin gradiente (hacia 0)
}
```

**Specs:**
- Line color: `#2563EB`
- Fill gradient: `#2563EB` 20% opacity → `#2563EB` 2% opacity
- Grid lines: `#F1F5F9`, dashed
- Axis labels: Inter Regular, 11sp, `#64748B`
- Tooltip: bg `#1E293B`, text white, border radius 8px

---

### ATM-08: Badge — ReturnBadge

| Atributo | Valor |
|----------|-------|
| **Nombre** | `ReturnBadge` |
| **Descripción** | Muestra el porcentaje de retorno (positivo/negativo) |
| **Estados** | Positive, Negative, Zero |

**Comportamiento:**
- Appear animation: scale bounce (300ms)
- No tap interaction

**Props:**
```dart
class ReturnBadgeProps {
  double percentage;    // ej: 74.3 o -12.5
  ReturnBadgeSize size; // small, medium, large
  bool showIcon;        // Mostrar flecha ↑ ↓
}
```

**Specs:**
| Size | Font | Padding | Icon |
|------|------|---------|------|
| Small | 12sp | 4px 8px | 12px |
| Medium | 14sp | 6px 12px | 14px |
| Large | 18sp | 8px 16px | 18px |

- Positive: bg `#DCFCE7`, text `#166534`, icon `▲`
- Negative: bg `#FEE2E2`, text `#991B1B`, icon `▼`
- Zero: bg `#F1F5F9`, text `#64748B`, icon `●`

---

### ATM-09: Skeleton — LoadingSkeleton

| Atributo | Valor |
|----------|-------|
| **Nombre** | `LoadingSkeleton` |
| **Descripción** | Placeholder de carga con shimmer |
| **Estados** | Single, List, Card, Chart |

**Comportamiento:**
- Shimmer animation: linear gradient sweep izquierda a derecha, 1.5s infinite

**Specs:**
- Base color: `#E2E8F0`
- Highlight color: `#F1F5F9`
- Border radius: según contexto (4px para texto, 8px para cards, etc.)

---

### ATM-10: Modal — DisclaimerModal

| Atributo | Valor |
|----------|-------|
| **Nombre** | `DisclaimerModal` |
| **Descripción** | Modal con disclaimer legal antes de ver resultados |
| **Estados** | Visible, Hidden |

**Comportamiento:**
- Aparece antes de mostrar resultados por primera vez
- User debe scroll hasta el final + tap "Entiendo" para dismiss
- Checkbox "No mostrar de nuevo" (guarda en SharedPreferences)
- Backdrop click no cierra (debe interacturar con botones)

**Props:**
```dart
class DisclaimerModalProps {
  VoidCallback onAccept;
  VoidCallback onDecline; // Decline = no puede ver resultado
  bool showDontShowAgain; // default: true
}
```

**Specs:**
- Modal width: 90% del screen, max 400px
- Padding: 24px
- Border radius: 20px (top corners)
- Title: Inter Bold, 18sp
- Body: Inter Regular, 14sp, line height 1.6
- Buttons: Primary "Entiendo y acepto" + Text "Cancelar"

---

### ATM-11: Table — AnnualBreakdownTable

| Atributo | Valor |
|----------|-------|
| **Nombre** | `AnnualBreakdownTable` |
| **Descripción** | Tabla con desglose año por año |
| **Estados** | Loading, Loaded, Empty |

**Specs:**
- Header row: bg `#F8FAFC`, font Inter SemiBold 12sp `#64748B`
- Data rows: alternating bg white / `#FAFAFA`
- Cells: Inter Regular 14sp `#1E293B`
- Number format: currency USD con 2 decimals
- Percentage col: alineado right, color verde/rojo según signo
- Row height: 48px
- Horizontal scroll si necesario (en pantallas angostas)

---

### ATM-12: Toggle — ViewModeToggle

| Atributo | Valor |
|----------|-------|
| **Nombre** | `ViewModeToggle` |
| **Descripción** | Toggle para cambiar entre simulación histórica y proyecciones |
| **Estados** | Historico selected, Proyeccion selected |

**Specs:**
- Width: 100% del contenedor (envuelve)
- Segmented control style
- Selected: bg `#2563EB`, text white
- Unselected: bg transparent, text `#64748B`
- Height: 40px
- Border radius: 8px
- Animation: sliding background pill (200ms)

---

### ATM-13: ShareCard — ShareableResultCard

| Atributo | Valor |
|----------|-------|
| **Nombre** | `ShareableResultCard` |
| **Descripción** | Imagen renderizable para compartir resultado |
| **Estados** | Generating, Ready, Error |

**Comportamiento:**
- Tap "Compartir" → genera imagen PNG (canvas rendering)
- Muestra preview antes de confirmar envío
- Incluye: logo VERTIX, resultado principal, disclaimer corto, fecha

**Specs de imagen exportada:**
- Size: 1080x1080px (Instagram/story compatible)
- Background: gradient `#F8FAFC` → `#EFF6FF`
- Elements: centered, logo 60px, monto 72sp, retorno 24sp
- Disclaimer footer: 12sp gris

---

## 5.2 Molecules (Composición de átomos)

---

### MOL-01: SimulationSummaryCard

| Composición | Átomos usados |
|-------------|---------------|
| Container | Card base |
| Header | Profile badge + período |
| Body | Monto final (H1) + ReturnBadge |
| Footer | Desglose línea (Inicial / Aportes / Ganancias) |

**Specs:**
- Card con padding 16px
- Monto final: Inter Bold, 32sp
- Desglose: Inter Regular, 14sp, `#64748B`

---

### MOL-02: MetricTile

| Composición | Átomos usados |
|-------------|---------------|
| Container | Sin Card, solo flex |
| Label | Inter Regular 12sp `#64748B` |
| Value | Inter SemiBold 16sp `#1E293B` |
| Optional icon | Icon 16px (?) para tooltip |

**Specs:**
- Flex 1
- Padding vertical 8px
- Tap → muestra tooltip si tiene descripción extendida

---

### MOL-03: ProfileComparisonRow

| Composición | Átomos usados |
|-------------|---------------|
| Left | Profile icon + name |
| Center | Barra de retorno (visual) |
| Right | Monto final + % |

**Specs:**
- Barra: height 8px, border radius 4px, bg `#E2E8F0`
- Barra fill: width proporcional al retorno, color según signo
- Winner row: left border 4px `#2563EB`

---

### MOL-04: HistoryCard

| Composición | Átomos usados |
|-------------|---------------|
| Header | Fecha + hora, alineado right |
| Body | ProfileChip + Monto + Período |
| Result | Monto final + ReturnBadge |
| Actions | TextButton "Ver" + IconButton "Borrar" |

**Specs:**
- Delete: confirmation dialog antes de borrar
- Swipe to delete (mobile) como shortcut

---

# 6. TECHNICAL REQUIREMENTS

## 6.1 Stack Tecnológico

| Capa | Tecnología | Notas |
|------|------------|-------|
| **Frontend Mobile** | Flutter 3.x | iOS + Android, version mínima iOS 12, Android SDK 21 |
| **Estado** | Riverpod 2.x | Provider moderno, compile-time safety |
| **Navegación** | GoRouter | Deep linking Telegram scheme: `vertix://simulator?profile=equilibrado&amount=5000` |
| **HTTP Client** | Dio | Con interceptors para auth y logging |
| **Gráficos** | fl_chart | Charts library para Flutter, área + barras |
| **Local Storage** | SharedPreferences | Para flags (ya vio disclaimer, preferencias) |
| **Cache** | Hive (opcional) | Para cachear resultados de simulaciones |
| **Backend** | Node.js / NestJS | API REST o GraphQL |
| **Base de datos** | PostgreSQL | Simulaciones guardadas por user_id |
| **Cache API** | Redis | Cachear respuestas de Yahoo Finance |
| **Auth** | Telegram Mini App Auth | SSO via Telegram widget |

## 6.2 Arquitectura de Capas (Flutter)

```
lib/
├── main.dart
├── app.dart                    # MaterialApp con providers
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_typography.dart
│   │   ├── spacing.dart
│   │   └── asset_paths.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── utils/
│   │   ├── currency_formatter.dart
│   │   ├── date_formatter.dart
│   │   └── validators.dart
│   └── errors/
│       └── failures.dart
├── data/
│   ├── models/
│   │   ├── simulation_model.dart
│   │   ├── portfolio_model.dart
│   │   ├── profile_model.dart
│   │   ├── chart_data_model.dart
│   │   └── user_simulation_model.dart
│   ├── repositories/
│   │   ├── simulation_repository.dart
│   │   ├── market_data_repository.dart
│   │   └── user_repository.dart
│   └── datasources/
│       ├── remote/
│       │   ├── simulation_api.dart
│       │   └── market_data_api.dart   # Yahoo Finance
│       └── local/
│           ├── shared_preferences_ds.dart
│           └── hive_ds.dart
├── domain/
│   ├── entities/
│   ├── repositories/
│   │   └── i_simulation_repository.dart
│   └── usecases/
│       ├── run_simulation.dart
│       ├── get_profile_comparison.dart
│       ├── get_simulation_history.dart
│       └── save_simulation.dart
├── presentation/
│   ├── providers/
│   │   ├── simulation_provider.dart
│   │   ├── profile_provider.dart
│   │   ├── history_provider.dart
│   │   └── disclaimer_provider.dart
│   ├── screens/
│   │   ├── onboarding_screen.dart
│   │   ├── profile_selector_screen.dart
│   │   ├── simulation_input_screen.dart
│   │   ├── simulation_result_screen.dart
│   │   ├── simulation_detail_screen.dart
│   │   ├── profile_comparison_screen.dart
│   │   └── history_screen.dart
│   ├── widgets/
│   │   ├── atoms/          # Todos los átomos
│   │   ├── molecules/      # Todos los molecules
│   │   └── organisms/     # Compositions complejas
│   └── router/
│       └── app_router.dart
└── services/
    ├── telegram_auth_service.dart
    └── share_service.dart
```

## 6.3 Modelos de Datos (Dart)

### ProfileModel

```dart
enum ProfileType {
  conservador,
  equilibrado,
  agresivo,
  defensivo,
}

class ProfileModel {
  final ProfileType type;
  final String name;
  final String tagline;
  final String description;
  final String icon;
  final List<AllocationItem> allocations;

  //ETF mappings
  final String primaryEtf;
  final String secondaryEtf;
  final String benchmark;
}

class AllocationItem {
  final String asset;    // "Bonos", "ETFs", "Acciones", "Cash"
  final double percentage; // 0.0 - 1.0
  final String ticker;    // "AGG", "VTI", etc.
}
```

### SimulationInput

```dart
class SimulationInput {
  final ProfileType profile;
  final double initialAmount;
  final int periodMonths; // 1 mes = 1, 3 años = 36
  final double? monthlyContribution; // null si no hay
  final DateTime startDate;
}
```

### SimulationResult

```dart
class SimulationResult {
  final String id; // UUID
  final ProfileType profile;
  final SimulationInput input;
  final double finalValue;
  final double totalReturn; // Porcentaje
  final double annualizedReturn; // CAGR
  final double totalContributed;
  final double totalGains;
  final List<YearlyDataPoint> yearlyData;
  final Metrics metrics;
  final DateTime simulatedAt;
}

class YearlyDataPoint {
  final DateTime date;
  final double value;
  final double contribution;
  final double return_;
  final double cumulativeReturn;
}

class Metrics {
  final double volatility;           // Anualizada
  final double sharpeRatio;
  final double maxDrawdown;
  final double bestYear;
  final double worstYear;
  final double vsInflation;           // Ganancia real
  final double vsSavingsAccount;      // vs benchmark
}
```

### UserSimulation (para historial)

```dart
class UserSimulation {
  final String id;
  final String oderId; // Telegram user ID
  final SimulationResult result;
  final DateTime createdAt;
  final String? name; // Opcional, para labeled
}
```

## 6.4 API Endpoints

### POST /api/v1/simulations

Crea y ejecuta una simulación.

**Request:**
```json
{
  "profile": "equilibrado",
  "initial_amount": 5000.00,
  "period_months": 36,
  "monthly_contribution": null,
  "start_date": "2022-01-15"
}
```

**Response (200):**
```json
{
  "id": "sim_abc123",
  "final_value": 8742.50,
  "total_return": 74.85,
  "annualized_return": 20.4,
  "total_contributed": 5000.00,
  "total_gains": 3742.50,
  "yearly_data": [...],
  "metrics": {
    "volatility": 14.8,
    "sharpe_ratio": 1.38,
    "max_drawdown": -18.3,
    "best_year": 31.2,
    "worst_year": -12.5,
    "vs_inflation": 65.1,
    "vs_savings_account": 71.3
  },
  "simulated_at": "2026-03-30T14:30:00Z"
}
```

### GET /api/v1/simulations?user_id={telegram_id}&limit=20&offset=0

Obtiene historial de simulaciones del usuario.

### DELETE /api/v1/simulations/{id}

Borra una simulación del historial.

### GET /api/v1/market-data/etf/{ticker}?from={date}&to={date}

Obtiene datos históricos de un ETF.

**Response:**
```json
{
  "ticker": "VTI",
  "data": [
    { "date": "2022-01-03", "close": 228.50, "adjusted_close": 228.50, "volume": 3200000 },
    { "date": "2022-01-04", "close": 229.10, "adjusted_close": 229.10, "volume": 2800000 }
  ]
}
```

### GET /api/v1/market-data/inflation?from={date}&to={date}

Obtiene datos de inflación USD.

## 6.5 Navegación (GoRouter)

```dart
final routes = [
  GoRoute(
    path: '/',
    builder: (context, state) => MainMenuScreen(),
    routes: [
      GoRoute(
        path: 'onboarding',
        builder: (context, state) => OnboardingScreen(),
      ),
      GoRoute(
        path: 'simulator',
        builder: (context, state) => SimulatorShell(), // Shell con stepper
        routes: [
          GoRoute(
            path: 'profile',
            builder: (context, state) => ProfileSelectorScreen(),
          ),
          GoRoute(
            path: 'input',
            builder: (context, state) => SimulationInputScreen(),
          ),
          GoRoute(
            path: 'result/:simulationId',
            builder: (context, state) => SimulationResultScreen(
              simulationId: state.pathParameters['simulationId']!,
            ),
          ),
          GoRoute(
            path: 'detail/:simulationId',
            builder: (context, state) => SimulationDetailScreen(
              simulationId: state.pathParameters['simulationId']!,
            ),
          ),
          GoRoute(
            path: 'compare',
            builder: (context, state) => ProfileComparisonScreen(),
          ),
        ],
      ),
      GoRoute(
        path: 'history',
        builder: (context, state) => HistoryScreen(),
      ),
    ],
  ),
];
```

**Deep Links:**
- `vertix://simulator/profile` → Selector de perfil
- `vertix://simulator/result/sim_abc123` → Resultado directo
- `tg://resolve?domain=vertix_bot&path=simulator` → Telegram Mini App

## 6.6 Permisos

| Permiso | Justificación | Necesario para MVP |
|---------|--------------|-------------------|
| Internet | Fetch de datos de mercado + API | ✅ Requerido |
| Telegram Auth | Identificar usuario sin registro manual | ✅ Requerido |
| Notificaciones push | Alertas de nuevas features/coaching | ⚠️ Opcional |
| Fotos/Media | Guardar imagen de resultado compartido | ⚠️ Opcional |

## 6.7 Cálculo en Backend vs. Frontend

| Operación | Dónde | Por qué |
|-----------|-------|---------|
| Fetch datos históricos | Backend (API cache) | Los API keys de Yahoo Finance no van en app |
| Cálculo de retornos | Backend | Lógica propietaria, protección IP |
| Guardado de simulación | Backend | Persistencia cross-device |
| Formateo de display | Frontend | UX, locale, formateo de moneda local |
| Gráficos rendering | Frontend | performance + interactividad |
| Cache de resultados recientes | Frontend (Hive) | Offline acceso rápido |

---

# 7. VALIDACIÓN Y EDGE CASES

## 7.1 Edge Cases — Input

| Scenario | Input | Validación | Mensaje de error |
|----------|-------|------------|-----------------|
| Monto menor a $100 | `$50` | Error | "El monto mínimo para simular es $100 USD" |
| Monto mayor a $1M | `$1,500,000` | Error | "El monto máximo es $1,000,000 USD. Para montos mayores, contacta a tu coach." |
| Monto vacío | `` | Error | "Ingresa un monto para continuar" |
| Monto con caracteres inválidos | `$abc` | Input bloqueado | No permite typing de letras |
| Aporte mayor a $50K/mes | `$60,000` | Error | "El aporte mensual máximo es $50,000 USD" |
| Período: 10 años perfil Agresivo | `Agresivo + 10 años` | Warning + Allow | "Un perfil Agresivo en 10 años tiene alta volatilidad. Histórico: mejor +450%, peor -60%. ¿Deseas continuar?" |
| Período: 10 años perfil Defensivo | `Defensivo + 10 años` | OK | Sin warning — defensivo es estable |
| Período: 1 mes perfil Agresivo | `Agresivo + 1 mes` | OK | Muestra warning: "Períodos cortos en perfiles agresivos pueden mostrar pérdidas" |
| Fecha de inicio futura | `2030` | Error | "La fecha de inicio no puede ser futura" |
| Período que excede datos disponibles | `50 años` | Warning | "Solo tenemos datos desde 2007. Se usarán 17 años de datos históricos + extrapolación." |

## 7.2 Edge Cases — Datos de Mercado

| Escenario | Comportamiento |
|-----------|----------------|
| ETF no existe / ticker inválido | Fallback a SPY (S&P 500) + warning interno + no mostrar error a usuario |
| Yahoo Finance API timeout (>5s) | Retry 2 veces con exponential backoff. Si falla: usar cache 24h o mostrar "Datos temporalmente no disponibles" |
| Datos faltantes en rango (market closed days) | Interpolación lineal entre puntos已知. Mostrar footnote "Datos ajustados por días no trading" |
| Split de ETF durante período | Ajustar precios históricamente (Yahoo adjusted_close ya lo hace) |
| Dividends en ETFs | Incluidos en adjusted_close de Yahoo Finance |
| Período incluye 2008 GFC | No filtrar — mostrar crash如实. Agregar contexto: "Este período incluyó la crisis financiera de 2008" |
| Período incluye COVID 2020 | Mismo trato — mostrar -34% y recuperación. No suavizar |

## 7.3 Edge Cases — Visualización

| Escenario | Comportamiento |
|-----------|----------------|
| Resultado = exactamente $0 ganacia | Mostrar: "Sin cambios en este período. La inflación habrá reducido tu poder adquisitivo en X%" |
| Return exactamente 0% | Badge neutral, copy: "Sin cambios" |
| Monto final menor al inicial (pérdida) | Número en rojo oscuro (NO brillante), flecha abajo. Copy educativo, no punitivo |
| Pérdida > 50% en período | Esto solo ocurre en períodos muy cortos + perfil muy agresivo. Adicional contextual: "Períodos cortos no son representativos del comportamiento a largo plazo" |
| Gráfico con un solo punto (1 mes) | Mostrar punto sin línea, mensaje: "Un mes es muy corto para visualizar tendencias" |

## 7.4 Edge Cases — UX / Flujo

| Escenario | Comportamiento |
|-----------|----------------|
| Usuario cierra app durante loading | La simulación se guarda en backend como "incompleta" para retry |
| Usuario no tiene Telegram ID (no logueado) | Allow simular sin guardar. Prompt para guardar aparece al final |
| share imagen falla | Fallback: compartir como texto con resumen + link |
| Historial vacío | Empty state con ilustración + CTA: "Haz tu primera simulación" |
| Intentar comparar sin guardar simulación actual | Guardar automáticamente + comparar |
| Eliminar última simulación | Confirm dialog: "Esta es tu única simulación guardada. ¿Eliminar?" |

## 7.5 Edge Cases — Autenticación

| Escenario | Comportamiento |
|-----------|----------------|
| Telegram ID no se puede obtener | Generar anonymous session ID, simulaciones se pierden al desinstalar. Prompt para registrar aparece |
| Token de Telegram inválido/expired | Re-authenticate silently, fallback a guest mode |
| User cambia de teléfono | Simulaciones asociadas a Telegram ID, no al dispositivo — persisten |

## 7.6 Rate Limits y Quotas

| Límite | Valor | Comportamiento al exceder |
|--------|-------|--------------------------|
| Simulaciones por usuario/hora | 20 | "Has alcanzado el límite de simulaciones. Espera X minutos." |
| API calls a Yahoo Finance | 2000/day (free tier) | Cache agresivo, limitar a 1 call por ticker por día |
| Guardado de simulaciones | 50 por usuario | Prompt de upgrade o delete old ones |

---

# 8. PRIORIDAD DE IMPLEMENTACIÓN

## 8.1 Release 1.0 — MVP (Semanas 1-6)

### Scope

| Feature | Prioridad | Estimación |
|---------|-----------|------------|
| ProfileSelectorScreen | P0 | 2 días |
| SimulationInputScreen | P0 | 2 días |
| Llamada API a backend | P0 | 2 días |
| SimulationResultScreen (básico) | P0 | 3 días |
| DisclaimerModal | P0 | 1 día |
| Área chart básico | P0 | 2 días |
| OnboardingScreen | P1 | 2 días |
| Navegación GoRouter + deep links | P0 | 1 día |
| Theme/design tokens | P0 | 1 día |
| Shared component library (atoms) | P0 | 3 días |
| Loading/Error/Empty states | P0 | 2 días |

**Definición MVP:**
- Flujo completo: seleccionar perfil → input → resultado con gráfico
- Un período (default 3 años) — selector de período en P1
- Sin aportes mensuales — en P1
- Sin guardad de historial — en P2
- Sin compartir — en P2
- Perfiles: los 4 básicos
- Datos históricos: solo VTI y AGG como proxy

**Qué NO va en MVP:**
- ❌ Custom período (solo presets: 1, 2, 3, 5, 10 años)
- ❌ Aportes mensuales
- ❌ Historial de simulaciones
- ❌ Compartirt imagem (solo link text)
- ❌ Comparativa de perfiles
- ❌ Desglose año por año
- ❌ Sharpe Ratio, volatilidades (métricas avanzadas)
- ❌ Tooltips con explicaciones
- ❌ Pull to refresh
- ❌ Offline mode

---

## 8.2 Release 1.1 — Core Experience (Semanas 7-10)

| Feature | Prioridad | Estimación |
|---------|-----------|------------|
| Selector de período completo (1,2,3,5,10 + custom) | P0 | 2 días |
| Aportes mensuales (input + cálculo) | P0 | 3 días |
| SimulationDetailScreen (tabla año por año) | P1 | 3 días |
| Métricas básicas (volatilidad, mejor/peor año) | P1 | 2 días |
| ProfileComparisonScreen | P1 | 3 días |
| SimulationHistoryScreen | P1 | 3 días |
| Guardar/recuperar simulaciones (Backend + local) | P0 | 4 días |

---

## 8.3 Release 1.2 — Sharing & Polish (Semanas 11-14)

| Feature | Prioridad | Estimación |
|---------|-----------|------------|
| Share image (PNG generation) | P1 | 4 días |
| Comparar simulaciones guardadas | P1 | 2 días |
| Onboarding refinado (A/B testear copy) | P2 | 2 días |
| Contextual insights (copy según resultado) | P1 | 2 días |
| Modo oscuro | P2 | 2 días |
| Pull to refresh en historial | P2 | 1 día |
| Empty states personalizados | P2 | 1 día |

---

## 8.4 Release 1.3 — Advanced (Semanas 15-20)

| Feature | Prioridad | Estimación |
|---------|-----------|------------|
| Sharpe Ratio, métricas avanzadas | P2 | 3 días |
| Tooltips educativos | P2 | 2 días |
| Comparativa vs. inflación/savings (en resultado) | P1 | 2 días |
| Proyecciones futuras (no solo histórico) | P2 | 5 días |
| Simular más ETFs específicos (QQQ, VNQ, etc.) | P2 | 3 días |
| Multi idioma (EN + PT BR inicialmente) | P2 | 4 días |
| Analytics (event tracking) | P2 | 3 días |

---

## 8.5 Release 2.0 — Growth (TBD)

| Feature | Prioridad |
|---------|-----------|
| Telegram Mini App (web-based, no install) | P0 |
| Notificaciones push (recordatorios de simular) | P1 |
| Social features (ver simulaciones de la comunidad, anonimizadas) | P2 |
| Integración con broker (simular + ejecutar con partner) | P2 |
| Curso/inLearning integrado (educación) | P2 |
| Gamification (streaks, achievements) | P3 |

---

## 8.6 Testing Strategy

| Tipo | Cobertura target | Herramienta |
|------|------------------|-------------|
| Unit tests | 80% |

| Unit tests | 80% | flutter_test, mockito |
| Widget tests | 60% | flutter_test |
| Integration tests | Core flows | integration_test |
| API contract tests | 100% endpoints | postman/newman o Hiptest |
| Load tests | 100 concurrentes, 1K req/min | k6 o Artillery |

---

## 8.7 Definition of Done

Una feature se considera **DONE** cuando:

- [ ] Código en main branch
- [ ] Unit tests pasando (coverage > 80% para lógica de negocio)
- [ ] Widget tests para screens principales
- [ ] No hay crashes en integration test
- [ ] Diseño match con Figma (o spec si no hay Figma)
- [ ] Copy revisado por producto (no Lorem ipsum)
- [ ] Accessibility verificado (contrast, screen reader labels)
- [ ] Performance: screen load < 2s en device medio (Pixel 4a / iPhone X)
- [ ] Disclaimer legal visible donde corresponde
- [ ] Deep link funcional

---

## 8.8 Glossary de Términos

| Término | Definición |
|---------|------------|
| **CAGR** | Compound Annual Growth Rate — retorno anualizado compuesto |
| **Drawdown** | Caída desde un peak hasta un trough |
| **Sharpe Ratio** | Métrica de retorno ajustado por riesgo |
| **ETF** | Exchange-Traded Fund — fondo que cotiza en bolsa |
| **VTI** | Vanguard Total Stock Market ETF — proxy del mercado USA |
| **AGG** | iShares Core US Aggregate Bond ETF — proxy de bonos USA |
| **Adjusted Close** | Precio de cierre ajustado por splits y dividendos |
| **FRED** | Federal Reserve Economic Data — fuente de datos macroeconómicos |
| **T-Bill** | Treasury Bill — bono del tesoro USA a corto plazo |
| **Volatilidad** | Desviación estándar de retornos, medida de riesgo |

---

# APÉNDICE A: Mockups de Referencia (Text-based)

## Flujo de usuario Tuyo → VERTIX

```
[Usuario ve ad en Telegram]
       │
       ▼
[Abre bot VERTIX]
       │
       ▼
[Bot: "¡Hola! Soy VERTIX, tu coach de inversión."]
[Bot: "¿Quieres ver qué hubiera pasado si invertías $X hace Y años?"]
[Bot: [Botón: "Simular ahora"]]
       │
       ▼
[Se abre VERTIX Mini App / Webview]
       │
       ▼
[Onboarding 2 slides]
       │
       ▼
[Selector perfil → Equilibrado]
       │
       ▼
[Input: $5,000 · 3 años]
       │
       ▼
[Loading 1.5s]
       │
       ▼
[RESULTADO: $8,742 +74%]
[Botón: "Compartir" / "Nueva" / "Ver desglose"]
       │
       ▼
[Si comparte: imagen PNG con resultado]
[Si guarda: aparece en historial]
[Prompt: "¿Quieres hablar con un coach sobre esto?"]
```

---

# APÉNDICE B: Benchmarks de Performance

| Métrica | Target | Medición |
|---------|--------|----------|
| Cold start (app) | < 3s | Android Pixel 4a, iPhone X |
| Warm start | < 1s | Same devices |
| API response (p95) | < 800ms | Server-side |
| Pantalla resultado | < 2s desde tap | Device medio |
| Animaciones | 60fps | No dropped frames |
| Offline: mostrar última simulación | < 500ms | Cache local |

---

# APÉNDICE C: Checklist de Seguridad

- [ ] API keys no en código fuente (usar .env)
- [ ] Token de Telegram validado server-side (no confiar en frontend)
- [ ] Rate limiting en backend (simulaciones por usuario)
- [ ] Input sanitization en todos los campos numéricos
- [ ] HTTPS only en todas las llamadas
- [ ] No PII almacenado sin consentimiento (Telegram ID es pseudónimo OK)
- [ ] Disclaimer visible antes de cualquier resultado

---

# APÉNDICE D: Roadmap de Datos

## Fase 1 (MVP): Solo ETFs principales

| Perfil | ETF primario | ETF secundario |
|--------|--------------|-----------------|
| Conservador | AGG | BND |
| Equilibrado | VTI | AGG |
| Agresivo | VTI | QQQ |
| Defensivo | VGSH | BIL |

## Fase 2: Ampliar a más ETFs

- VNQ (Real Estate / REITs)
- VXUS (International stocks)
- VWO (Emerging markets)
- TLT (Long-term bonds)
- LQD (Corporate bonds investment grade)

## Fase 3: Fondos específicos (coaching real)

- Fondos disponibles en brokers de Latam (XP, GBM+, etc.)
- ETFs de mercados emergentes Latam (EWZ, EWW, ILF)

---

**SPEC VERSION:** 1.0  
**LAST UPDATED:** 2026-03-30  
**PRODUCT MANAGER:** Senior PM (15+ años fintech)  
**STATUS:** Ready for Dev Handoff  
**NEXT STEP:** Dev team kickoff + Figma designs

---

*Documento creado para VERTIX — Simulador de Portafolio*  
*Todo este contenido es confidencial y propiedad del proyecto.*
