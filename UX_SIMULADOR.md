# VERTIX — Simulador de Portafolio
## Documento Completo de UX/UI Diseño

**Versión:** 1.0  
**Fecha:** 2026-03-30  
**Diseñador:** UX Senior Team  
**Proyecto:** VERTIX — Investment Coaching App  
**Target:** Telegram Mini App / WebView Mobile  
**Audiencia:** Hispanohablantes Latam (Argentina, Ecuador, Colombia, México)

---

## TABLA DE CONTENIDOS

1. [Arquitectura de Navegación](#1-arquitectura-de-navegación)
2. [Wireframes Detallados por Pantalla](#2-wireframes-detallados-por-pantalla)
3. [Design System](#3-design-system)
4. [Estados de Componentes](#4-estados-de-componentes)
5. [Animaciones y Micro-interacciones](#5-animaciones-y-micro-interacciones)
6. [Flujo de Usuario Completo](#6-flujo-de-usuario-completo)
7. [Responsive y Adaptaciones](#7-responsive-y-adaptaciones)
8. [Accessibility (WCAG AA)](#8-accessibility-wcag-aa)
9. [Iconografía](#9-iconografía)
10. [Consideraciones Técnicas](#10-consideraciones-técnicas)

---

## 1. ARQUITECTURA DE NAVEGACIÓN

### 1.1 Estructura Global de la App

```
┌─────────────────────────────────────────────┐
│              VERTIX APP                      │
├─────────────────────────────────────────────┤
│                                             │
│   ┌─────────┬─────────┬─────────┬────────┐ │
│   │  🏠     │  📦     │  👤     │  📞    │ │
│   │ Inicio  │ Planes  │ Perfiles│ Contact│ │
│   └─────────┴─────────┴─────────┴────────┘ │
│              ↑                               │
│              │ Bottom Navigation (EXISTENTE) │
│              │                               │
│              ▼                               │
│   ┌─────────────────────────────────────┐   │
│   │       SIMULADOR (NUEVO FLUJO)       │   │
│   │                                       │   │
│   │  SimuladorHome ──→ SimuladorResult   │   │
│   │         │                │           │   │
│   │         └──────┬──────────┘           │   │
│   │                │                      │   │
│   │         SimuladorHistorial            │   │
│   │                                       │   │
│   └─────────────────────────────────────┘   │
│                                             │
└─────────────────────────────────────────────┘
```

### 1.2 Mapa de Pantallas del Simulador

| Pantalla | Descripción | Acceso |
|----------|-------------|--------|
| `SimuladorHome` | Pantalla principal con inputs | Tab en bottom nav o desde Inicio |
| `SimuladorResult` | Resultados de simulación con gráficos | Después de "Simular" |
| `SimuladorHistorial` | Historial de simulaciones previas | Desde resultado o menú |
| `SimuladorDetalle` | Detalle de una simulación guardada | Desde historial |
| `SimuladorPerfil` | Descripción detallada de cada perfil | Tap en info de perfil |
| `SimuladorTutorial` | Tour guiado primera vez | Solo primera vez |

### 1.3 Jerarquía de Navegación

```
Bottom Navigation
│
├── Inicio
│   └── [Card de acceso rápido al Simulador]
├── Planes
├── Perfiles
└── Contacto
        │
        └── Simulador (Tab independiente)
                │
                ├── SimuladorHome
                │       │
                │       ├── [?] → SimuladorTutorial (modal)
                │       │
                │       └── [Tap perfil] → SimuladorPerfil (bottom sheet)
                │
                ├── SimuladorResult
                │       │
                │       ├── [Guardar] → Toast confirm
                │       ├── [Compartir] → Share sheet
                │       └── [Nueva simulación] → SimuladorHome
                │
                └── SimuladorHistorial
                        │
                        └── [Tap item] → SimuladorDetalle
```

---

## 2. WIREFRAMES DETALLADOS POR PANTALLA

---

### 2.1 PANTALLA: SimuladorHome

**Descripción:** Pantalla principal del simulador. Punto de entrada al flujo. El usuario configura su simulación aquí.

#### 2.1.1 SimuladorHome — Estado: VACÍO (Default)

```
┌─────────────────────────────────────────┐
│  ☰  SIMULADOR DE PORTAFOLIO     [?] ℹ️  │  ← Header: fondo #0F2A4A
├─────────────────────────────────────────┤
│                                         │
│         ┌───────────────────┐           │
│         │    📊 (icono)     │           │  ← Ilustración SVG
│         │   80x80px         │           │     Color: #D4AF37
│         └───────────────────┘           │
│                                         │
│     "¿Cuánto habrías ganado             │
│           si hubieras invertido?"       │  ← H1, #0F2A4A
│                                         │
│  Simula el rendimiento de tu dinero     │  ← Body, #5A6B7D
│  con diferentes perfiles de inversión   │
│  basados en datos históricos reales.   │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERFIL DE RIESGO                       │  ← Label, #5A6B7D, 12sp
│                                         │
│  ┌─────────┬─────────┬─────────┬─────┐ │
│  │  🛡️     │   ⚖️    │   🚀    │ 🌋  │ │  ← Selector horizontal
│  │Conserv. │Equilib. │Agresivo │Ultra│ │     scrollable si 4+
│  │  (A)   │  (B)    │  (C)    │ (D) │ │
│  ├─────────┼─────────┼─────────┼─────┤ │
│  │ ████░░  │ ███░░░  │ ██░░░░  │█░░░░│ │  ← Indicador riesgo
│  │ BAJO    │ MEDIO   │ ALTO    │MUY  │ │
│  │         │         │         │ALTO │ │
│  └─────────┴─────────┴─────────┴─────┘ │
│                                         │
│  ┌─ Selected: Panel dorado 2px ─┐      │
│  │ ⚖️ Perfil Equilibrado        │      │
│  │ Rentabilidad hist.: 8.5%     │      │
│  └──────────────────────────────┘      │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  MONTO A INVERTIR                       │  ← Label
│                                         │
│     ┌─────────────────────────────┐     │
│     │  💰  $ │        1,000       │     │  ← Input grande
│     └─────────────────────────────┘     │
│                                         │
│     ┌─ Quick amounts ─────────────┐     │
│     │ [$500] [$1K] [$5K] [$10K]  │     │  ← Chips seleccionables
│     └─────────────────────────────┘     │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERÍODO DE TIEMPO                      │
│                                         │
│  ┌─────┬─────┬─────┬─────┬─────┐       │
│  │ 1Y  │ 2Y  │ 3Y  │ 5Y  │ 10Y │       │  ← Toggle pills
│  └─────┴─────┴─────┴─────┴─────┘       │
│                                         │
│         ▲ 3 años seleccionado           │  ← Helper text
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │      💎  SIMULAR PORTAFOLIO   │    │  ← CTA Principal
│  │                                 │    │     #D4AF37
│  └─────────────────────────────────┘    │
│                                         │
│  Al simular aceptas nuestros [Términos]│  ← Legal, 10sp, #8A9BAD
│                                         │
└─────────────────────────────────────────┘
│ 🏠   📦   👤   📞 │  ← Bottom Nav (32px altura)
└─────────────────────────────────────────┘
```

**Specs:**
- Safe area top: 44px (iPhone notch)
- Safe area bottom: 34px (home indicator)
- Header height: 56px
- CTA button height: 52px
- Padding horizontal: 20px
- Padding vertical entre secciones: 24px

---

#### 2.1.2 SimuladorHome — Estado: PERFIL SELECCIONADO

```
┌─────────────────────────────────────────┐
│  ☰  SIMULADOR DE PORTAFOLIO     [?] ℹ️  │
├─────────────────────────────────────────┤
│                                         │
│         ┌───────────────────┐           │
│         │    📊 (icono)     │           │
│         └───────────────────┘           │
│                                         │
│     "¿Cuánto habrías ganado             │
│          si hubieras invertido?"        │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERFIL DE RIESGO              [info]   │  ← Tap en [info] abre sheet
│                                         │
│  ┌─────────┬─────────┬─────────┬─────┐ │
│  │  🛡️     │  ⚖️✓   │   🚀    │ 🌋  │ │  ← ⚖️ tiene borde dorado
│  │Conserv. │Equilib. │Agresivo │Ultra│ │     y checkmark
│  │  (A)   │  (B)    │  (C)    │ (D) │ │
│  └─────────┴─────────┴─────────┴─────┘ │
│                                         │
│  ┌─ Info card expandida ─────────────┐  │
│  │                                   │  │
│  │  Perfil Equilibrado (B)          │  │  ← Animación: slide down
│  │  ────────────────────────────    │  │     300ms ease-out
│  │  📈 Rentabilidad hist.: 8.5%     │  │
│  │  📉 Volatilidad: Media           │  │
│  │  🎯 Mejor para: Objetivos        │  │
│  │     de largo plazo               │  │
│  │                                   │  │
│  │  [Conocer más →]                 │  │  ← Link a SimuladorPerfil
│  │                                   │  │
│  └───────────────────────────────────┘  │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  MONTO A INVERTIR                       │
│                                         │
│     ┌─────────────────────────────┐     │
│     │  💰  $ │        1,000       │     │
│     └─────────────────────────────┘     │
│                                         │
│     ┌─ Quick amounts ─────────────┐     │
│     │ [$500] [$1K] [$5K] [$10K]  │     │
│     └─────────────────────────────┘     │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERÍODO DE TIEMPO                      │
│                                         │
│  ┌─────┬─────┬─────┬─────┬─────┐       │
│  │ 1Y  │ 2Y  │ 3Y✓ │ 5Y  │ 10Y │       │
│  └─────┴─────┴─────┴─────┴─────┘       │
│                                         │
│         ▲ 3 años                        │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │      💎  SIMULAR PORTAFOLIO   │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

**Animación de expansión:**
```
Estado anterior (collapsed):
┌──────────────────────────┐
│  📈 Rentabilidad: 8.5%    │  ← 1 línea
└──────────────────────────┘

Estado expanded (300ms):
┌──────────────────────────┐
│  📈 Rentabilidad hist.   │
│     8.5%                  │
│  📉 Volatilidad: Media   │
│  🎯 Mejor para: largo... │
└──────────────────────────┘
```

---

#### 2.1.3 SimuladorHome — Estado: MONTO INGRESADO

```
┌─────────────────────────────────────────┐
│  ☰  SIMULADOR DE PORTAFOLIO     [?] ℹ️  │
├─────────────────────────────────────────┤
│                                         │
│         ┌───────────────────┐           │
│         │    📊 (icono)     │           │
│         └───────────────────┘           │
│                                         │
│     "¿Cuánto habrías ganado             │
│          si hubieras invertido?"        │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERFIL DE RIESGO              [info]   │
│                                         │
│  ┌─────────┬─────────┬─────────┬─────┐ │
│  │  🛡️     │  ⚖️✓   │   🚀    │ 🌋  │ │
│  │Conserv. │Equilib. │Agresivo │Ultra│ │
│  └─────────┴─────────┴─────────┴─────┘ │
│                                         │
│  ┌─ Info card ──────────────────────┐  │
│  │  Perfil Equilibrado (B)          │  │
│  │  Rentabilidad hist.: 8.5%        │  │
│  └──────────────────────────────────┘  │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  MONTO A INVERTIR                       │
│                                         │
│  ┌─────────────────────────────┐        │
│  │  💰  $ │      10,000        │        │  ← Input con valor
│  └─────────────────────────────┘        │
│                                         │
│  ┌─ Quick amounts ─────────────┐        │
│  │ [$500] [$1K✓] [$5K] [$10K] │        │  ← $1K seleccionado
│  └─────────────────────────────┘        │
│                                         │
│  Resumen: 10,000 USD = ~₡10,000,000    │  ← Conversión moneda local
│           (si aplica por país)          │     (colores según país)
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERÍODO DE TIEMPO                      │
│                                         │
│  ┌─────┬─────┬─────┬─────┬─────┐       │
│  │ 1Y  │ 2Y  │ 3Y✓ │ 5Y  │ 10Y │       │
│  └─────┴─────┴─────┴─────┴─────┘       │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  RESUMEN DE SIMULACIÓN                 │  ← Preview card
│  ┌─────────────────────────────────┐    │
│  │ Si hubieras invertido $10,000  │    │
│  │ hace 3 años en el perfil       │    │
│  │ Equilibrado...                 │    │
│  │                                 │    │
│  │ 💎 Potencial ganancia: $2,550  │    │  ← Preview (no exacto)
│  │ (estimado 8.5% anual)          │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │      💎  SIMULAR PORTAFOLIO   │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.1.4 SimuladorHome — Estado: VALIDACIÓN (Error en input)

```
┌─────────────────────────────────────────┐
│  ☰  SIMULADOR DE PORTAFOLIO     [?] ℹ️  │
├─────────────────────────────────────────┤
│                                         │
│         ┌───────────────────┐           │
│         │    📊 (icono)     │           │
│         └───────────────────┘           │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERFIL DE RIESGO              [info]   │
│                                         │
│  ┌─────────┬─────────┬─────────┬─────┐ │
│  │  🛡️     │  ⚖️✓   │   🚀    │ 🌋  │ │
│  │Conserv. │Equilib. │Agresivo │Ultra│ │
│  └─────────┴─────────┴─────────┴─────┘ │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  MONTO A INVERTIR                       │
│                                         │
│  ┌─────────────────────────────┐        │
│  │  💰  $ │        0           │        │  ← Input vacío o 0
│  └─────────────────────────────┘        │
│  🔴 El monto debe ser mayor a $0        │  ← Error message
│                                         │     fade in 200ms
│  ┌─ Quick amounts ─────────────┐        │
│  │ [$500] [$1K] [$5K] [$10K]  │        │
│  └─────────────────────────────┘        │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERÍODO DE TIEMPO                      │
│                                         │
│  ┌─────┬─────┬─────┬─────┬─────┐       │
│  │ 1Y  │ 2Y  │ 3Y✓ │ 5Y  │ 10Y │       │
│  └─────┴─────┴─────┴─────┴─────┘       │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │      💎  SIMULAR PORTAFOLIO   │    │  ← Button disabled
│  └─────────────────────────────────┘    │     opacity: 0.5
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.1.5 SimuladorHome — Estado: SKELETON LOADING

```
┌─────────────────────────────────────────┐
│  ☰  SIMULADOR DE PORTAFOLIO     [?] ℹ️  │
├─────────────────────────────────────────┤
│                                         │
│         ┌───────────────────┐           │
│         │ ░░░░░░░░░░░░░░░░ │           │  ← Skeleton shimmer
│         │ ░░░░ (80x80) ░░░░ │           │
│         └───────────────────┘           │
│                                         │
│     ░░░░░░░░░░░░░░░░░░░░░░░░░          │  ← Skeleton lines
│     ░░░░░░░░░░░░░░░░░░░░░░░░░          │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERFIL DE RIESGO                       │
│                                         │
│  ░░░░░░┬░░░░░░┬░░░░░░┬░░░░░░░         │  ← 4 skeleton cards
│  ░░░░░░│░░░░░░│░░░░░░│░░░░░░░         │
│  ░░░░░░┴░░░░░┴░░░░░┴░░░░░░░         │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  MONTO A INVERTIR                        │
│                                         │
│     ░░░░░░░░░░░░░░░░░░░░░░░░░          │
│                                         │
│  ░░░░░░░░░░┬░░░░░░┬░░░░░░┬░░░░░░      │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  PERÍODO DE TIEMPO                      │
│                                         │
│  ░░░░░░░░░┬░░░░░░░┬░░░░░░░┬░░░░░░░░   │
│  ░░░░░░░░░┴░░░░░░░┴░░░░░░░┴░░░░░░░░   │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   │
│                                         │
└─────────────────────────────────────────┘
```

**Shimmer animation specs:**
- Color: #E8ECF0 → #F5F7F9 → #E8ECF0
- Direction: left to right
- Duration: 1.5s
- Timing: ease-in-out
- Loop: infinite

---

### 2.2 PANTALLA: SimuladorPerfil (Bottom Sheet)

**Descripción:** Sheet que muestra detalles completos del perfil de riesgo seleccionado.

#### 2.2.1 SimuladorPerfil — Perfil Conservador

```
┌─────────────────────────────────────────┐
│  ════════════════════════════════════  │  ← Drag handle
│  ════════════════════════════════════  │
│                                         │
│  ┌─────────┐                            │
│  │   🛡️    │   PERFIL CONSERVADOR (A) │  ← Header del sheet
│  └─────────┘                            │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  📊 RENDIMIENTO HISTÓRICO               │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │   5.2% media anual              │    │
│  │                                 │    │
│  │   Historico 10 años             │    │
│  │   Mejor: 12.4% (2020)           │    │
│  │   Peor: -2.1% (2018)           │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  📈 COMPOSICIÓN DEL PORTAFOLIO         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │   ████████████░░░░ 70% Bonos   │    │
│  │   █████░░░░░░░░░░░ 20% Renta   │    │
│  │   ██░░░░░░░░░░░░░░ 10% Cash    │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ⚠️ CARACTERÍSTICAS                    │
│  ┌─────────────────────────────────┐    │
│  │  ✓ Baja volatilidad             │    │
│  │  ✓ Ideal para preserving capital│    │
│  │  ✓ Liquidez alta                │    │
│  │  ✗ Retornos limitados          │    │
│  │  ✗ Puede perder ante inflación  │    │
│  └─────────────────────────────────┘    │
│                                         │
│  👤 IDEAL PARA                         │
│  ┌─────────────────────────────────┐    │
│  │  • Jubilados o pre-jubilados    │    │
│  │  • Objetivos de corto plazo     │    │
│  │  • Tolerancia nula al riesgo    │    │
│  │  • Primerizos en inversión      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │       SELECCIONAR ESTE PERFIL   │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
  (resto de pantalla con blur oscurecido)
```

---

#### 2.2.2 SimuladorPerfil — Perfil Agresivo

```
┌─────────────────────────────────────────┐
│  ════════════════════════════════════  │
│  ════════════════════════════════════  │
│                                         │
│  ┌─────────┐                            │
│  │   🚀    │   PERFIL AGRESIVO (C)     │
│  └─────────┘                            │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  📊 RENDIMIENTO HISTÓRICO               │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │   12.8% media anual             │    │
│  │                                 │    │
│  │   Historico 10 años             │    │
│  │   Mejor: 38.2% (2021)           │    │
│  │   Peor: -18.4% (2022)           │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  📈 COMPOSICIÓN DEL PORTAFOLIO         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │   ████████████████████ 85% Acciones│  │
│  │   ███░░░░░░░░░░░░░░░ 12% ETFs    │  │
│  │   ░░░░░░░░░░░░░░░░░░ 3% Crypto     │  │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ⚠️ CARACTERÍSTICAS                    │
│  ┌─────────────────────────────────┐    │
│  │  ✓ Alto potencial de crecimiento │  │
│  │  ✓ Diversificación sectorial    │  │
│  │  ✓ Enfocado en tecnológicas      │  │
│  │  ✗ ALTA VOLATILIDAD              │  │  ← Warning highlight
│  │  ✗ Puede perder >20% en crisis  │  │
│  └─────────────────────────────────┘    │
│                                         │
│  👤 IDEAL PARA                         │
│  ┌─────────────────────────────────┐    │
│  │  • Inversores con experiencia    │    │
│  │  • Horizonte 10+ años           │    │
│  │  • Tolerancia alta al riesgo     │    │
│  │  • Ingresos estables            │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ⚠️ NOTA DE RIESGO                     │
│  ┌─────────────────────────────────┐    │
│  │  Rentabilidades pasadas no        │    │
│  │  garantizan resultados futuros.  │    │
│  │  Este perfil NO es suitable para │    │
│  │  perfiles con tolerancia baja.  │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │       SELECCIONAR ESTE PERFIL   │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

### 2.3 PANTALLA: SimuladorResult

**Descripción:** Pantalla de resultados después de ejecutar la simulación. Muestra gráficos y métricas del rendimiento.

#### 2.3.1 SimuladorResult — Estado: ÉXITO (Ganancia positiva)

```
┌─────────────────────────────────────────┐
│  ←  VOLVER           [📤 Compartir]    │  ← Header con back
├─────────────────────────────────────────┤
│                                         │
│  RESULTADO DE TU SIMULACIÓN             │
│                                         │
│  Perfil Equilibrado • 3 años            │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │         💎  +$2,550             │    │  ← Número grande
│  │         +25.5%                  │    │     verde (#22C55E)
│  │                                 │    │
│  │    Lo que habrías GANADO       │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  INVERSIÓN INICIAL: $10,000            │
│  VALOR FINAL: $12,550                  │
│  GANANCIA: +$2,550                      │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  📈 EVOLUCIÓN DEL PORTAFOLIO           │
│                                         │
│  $14K ┤                    ╭─────╮     │
│       │               ╭────╯     ╰───│
│  $12K ┤          ╭────╯              │
│       │     ╭────╯                    │
│  $10K ┤─────╯                          │
│       │                                  │
│       └────┬────┬────┬────┬────┬────→ │
│            Y1   Y2   Y3   Y4   Y5      │
│                                         │
│  ┌─Legend─────────┐  ┌─────────────┐  │
│  │ ● Tu inversión │  │ [$10K inp] │  │
│  │ ● Valor actual │  │ [Timeline] │  │
│  └─────────────────┘  └─────────────┘  │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  📊 DESGLOSE ANUAL                      │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  Año 1    +8.2%   $10,820     │    │
│  │  Año 2    +9.1%   $11,805     │    │
│  │  Año 3    +6.3%   $12,550     │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  📈 COMPARATIVA DE PERFILES             │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🛡️ Conservador  +$1,560  +15.6%│    │
│  │ ⚖️ Equilibrado   +$2,550  +25.5%│    │  ← Highlight selected
│  │ 🚀 Agresivo      +$3,840  +38.4%│    │
│  │ 🌋 Ultra         +$4,920  +49.2%│    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  [💾 GUARDAR SIMULACIÓN]               │  ← Secondary button
│                                         │
│  [🔄 NUEVA SIMULACIÓN]                  │  ← Ghost button
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.3.2 SimuladorResult — Estado: NÚMEROS GRANDES

```
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │      💎  +$48,200               │    │  ← Número MUY grande
│  │         +482%                   │    │     ajuste de fontsize
│  │                                 │    │     si > $10,000
│  │    Lo que habrías GANADO       │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
```

**Ajustes de fontsize para números grandes:**
```
Si valor < $1,000    → font-size: 48sp, weight: 700
Si valor < $10,000   → font-size: 40sp, weight: 700
Si valor < $100,000  → font-size: 32sp, weight: 700
Si valor < $1,000,000 → font-size: 24sp, weight: 700
Si valor >= $1,000,000 → font-size: 20sp, weight: 700
                        (Usar notación: $1.2M)
```

---

#### 2.3.3 SimuladorResult — Estado: PÉRDIDA (Escenario negativo histórico)

```
┌─────────────────────────────────────────┐
│  ←  VOLVER           [📤 Compartir]    │
├─────────────────────────────────────────┤
│                                         │
│  RESULTADO DE TU SIMULACIÓN             │
│                                         │
│  Perfil Agresivo • 10 años              │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │         📉  -$1,840             │    │  ← Número rojo
│  │         -18.4%                  │    │     #EF4444
│  │                                 │    │
│  │    Lo que habrías PERDIDO      │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  INVERSIÓN: $10,000                      │
│  VALOR FINAL: $8,160                     │
│  PÉRDIDA: -$1,840                        │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  📈 EVOLUCIÓN DEL PORTAFOLIO           │
│                                         │
│  $12K ┤  ╭──╮                           │
│       │ ╭╯  ╰╮╭──╮                      │
│  $10K ┼─╯    ╰╯  ╰──────╮              │
│       │                ╰──             │
│   $8K ┤                      ╰─────    │
│       └──┬────┬────┬────┬────┬────→   │
│          Y2   Y4   Y6   Y8   Y10       │
│                                         │
│  ┌─ ⚠️ Nota ──────────────────────┐    │
│  │ Entre 2021-2022, carteras     │    │
│  │ agresivas cayeron por         │    │
│  │ corrección del mercado tech. │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  💡 LECCIÓN                             │
│  ┌─────────────────────────────────┐    │
│  │ La paciencia es clave. En      │    │
│  │ 10 años, el mercado siempre    │    │
│  │ se ha recuperado de crisis.   │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  [💾 GUARDAR SIMULACIÓN]               │
│  [🔄 NUEVA SIMULACIÓN]                  │
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.3.4 SimuladorResult — Estado: COMPARTIR (Share Sheet)

```
┌─────────────────────────────────────────┐
│  COMPARTIR RESULTADO                    │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │  💎 +$2,550 en 3 años          │    │
│  │  Perfil Equilibrado             │    │
│  │                                 │    │
│  │  Con VERTIX simula tu          │    │
│  │  portafolio ideal              │    │
│  │                                 │    │
│  │  [ver más] →                   │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  📱 Telegram                    │    │
│  ├─────────────────────────────────┤    │
│  │  💬 WhatsApp                    │    │
│  ├─────────────────────────────────┤    │
│  │  📧 Email                       │    │
│  ├─────────────────────────────────┤    │
│  │  📋 Copiar enlace               │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │       CANCELAR                 │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

### 2.4 PANTALLA: SimuladorHistorial

**Descripción:** Lista de simulaciones guardadas previamente por el usuario.

#### 2.4.1 SimuladorHistorial — Estado: VACÍO

```
┌─────────────────────────────────────────┐
│  ←  VOLVER           [🗑️ Limpiar]       │
├─────────────────────────────────────────┤
│                                         │
│  HISTORIAL DE SIMULACIONES              │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│                                         │
│         ┌───────────────────┐           │
│         │    📋 (icono)     │           │
│         │   64x64px          │           │
│         └───────────────────┘           │
│                                         │
│     No tienes simulaciones guardadas   │
│                                         │
│     Realiza tu primera simulación       │
│     y guárdala para comparar            │
│     resultados después.                 │
│                                         │
│     ┌─────────────────────────────────┐ │
│     │    HACER MI PRIMERA SIMULACIÓN │ │
│     └─────────────────────────────────┘ │
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.4.2 SimuladorHistorial — Estado: CON DATOS

```
┌─────────────────────────────────────────┐
│  ←  VOLVER           [🗑
┌─────────────────────────────────────────┐
│  ←  VOLVER           [🗑️ Limpiar]       │
├─────────────────────────────────────────┤
│                                         │
│  HISTORIAL DE SIMULACIONES              │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🔍 Buscar simulaciones...      │    │  ← Search bar
│  └─────────────────────────────────┘    │
│                                         │
│  ── HOY ──────────────────────────────  │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🛡️ Conservador                  │    │
│  │ $10,000 • 5 años                │    │
│  │ +$2,640  +26.4%                 │    │
│  │ Hoy 9:30 AM                    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🚀 Agresivo                    │    │
│  │ $5,000 • 3 años                │    │
│  │ +$1,920  +38.4%                │    │
│  │ Hoy 9:15 AM                    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ── AYER ─────────────────────────────  │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ⚖️ Equilibrado                  │    │
│  │ $25,000 • 10 años              │    │
│  │ +$62,750  +251%                │    │
│  │ Ayer 3:45 PM                   │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ── 28 MAR 2026 ─────────────────────  │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🌋 Ultra Agresivo              │    │
│  │ $1,000 • 1 año                 │    │
│  │ +$480  +48%                    │    │
│  │ 28 Mar 2026                    │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.4.3 SimuladorHistorial — Estado: FILTRADO

```
┌─────────────────────────────────────────┐
│  ←  VOLVER           [🗑️ Limpiar]       │
├─────────────────────────────────────────┤
│                                         │
│  HISTORIAL DE SIMULACIONES              │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🔍 Equilibrado              [X]│    │  ← Con filtro activo
│  └─────────────────────────────────┘    │
│                                         │
│  FILTROS:  [Fecha] [Monto] [Perfil]    │  ← Filter chips
│                                         │
│  ── RESULTADOS (3) ───────────────────  │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ⚖️ Equilibrado                  │    │
│  │ $10,000 • 5 años                │    │
│  │ +$4,250  +42.5%                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ⚖️ Equilibrado                  │    │
│  │ $25,000 • 10 años              │    │
│  │ +$62,750  +251%                │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ⚖️ Equilibrado                  │    │
│  │ $50,000 • 3 años                │    │
│  │ +$12,750  +25.5%               │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

### 2.5 PANTALLA: SimuladorDetalle

**Descripción:** Vista detallada de una simulación guardada desde el historial.

```
┌─────────────────────────────────────────┐
│  ←  VOLVER           [📤] [🗑️]          │
├─────────────────────────────────────────┤
│                                         │
│  DETALLE DE SIMULACIÓN                  │
│                                         │
│  🛡️ Perfil Conservador • 5 años        │
│  Guardada: 15 Mar 2026, 2:30 PM        │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │         💎  +$2,640             │    │
│  │         +26.4%                  │    │
│  │                                 │    │
│  │    Ganancia total              │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  INVERSIÓN: $10,000                     │
│  VALOR FINAL: $12,640                   │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  📈 EVOLUCIÓN DEL PORTAFOLIO           │
│                                         │
│  $13K ┤                       ╭─────   │
│       │                  ╭────╯        │
│  $12K ┤             ╭────╯             │
│       │        ╭────╯                  │
│  $11K ┤   ╭────╯                       │
│  $10K ┼───╯                             │
│       └──┬───┬───┬───┬───┬──────→     │
│          Y1  Y2  Y3  Y4  Y5            │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  📊 DESGLOSE ANUAL                      │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  Año 1    +4.2%   $10,420     │    │
│  │  Año 2    +5.8%   $11,023     │    │
│  │  Año 3    +3.1%   $11,365     │    │
│  │  Año 4    +6.4%   $12,093     │    │
│  │  Año 5    +4.5%   $12,640     │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  📝 NOTAS PERSONALES                    │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │  Esta simulación refleja       │    │
│  │  mi objetivo de jubilación.   │    │
│  │  Empezaré con $10K y añadiré  │    │
│  │  $500 mensuales.             │    │
│  │                                 │    │
│  │  [+ Agregar nota]             │    │
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  [📱 REPETIR SIMULACIÓN]               │
│                                         │
└─────────────────────────────────────────┘
```

---

### 2.6 PANTALLA: SimuladorTutorial (Modal/Onboarding)

**Descripción:** Tour guiado que aparece solo la primera vez que el usuario accede al simulador.

#### 2.6.1 Tutorial — Paso 1 de 4

```
┌─────────────────────────────────────────┐
│                                         │
│                                         │
│         ┌───────────────────┐           │
│         │                   │           │
│         │    📊 (icono)     │           │
│         │   120x120px       │           │
│         │                   │           │
│         └───────────────────┘           │
│                                         │
│                                         │
│     Simulador de Portafolio             │
│                                         │
│  Aprende cómo habrían crecido           │
│  tus inversiones con diferentes         │
│  perfiles de riesgo.                    │
│                                         │
│  Paso 1 de 4                            │
│  ● ○ ○ ○                                │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │           SIGUIENTE →           │    │
│  └─────────────────────────────────┘    │
│                                         │
│  [Omitir tutorial]                      │
│                                         │
│                                         │
└─────────────────────────────────────────┘
  (resto: blur oscuro #0F2A4A 80% opacity)
```

---

#### 2.6.2 Tutorial — Paso 2 de 4

```
┌─────────────────────────────────────────┐
│                                         │
│                                         │
│         ┌───────────────────┐           │
│         │                   │           │
│         │  🛡️ ⚖️ 🚀 🌋     │           │
│         │  (4 iconos)       │           │
│         │                   │           │
│         └───────────────────┘           │
│                                         │
│     Elige tu Perfil de Riesgo          │
│                                         │
│  Desde conservador (bajo riesgo)        │
│  hasta ultra agresivo. Cada uno        │
│  tiene diferente rendimiento histórico. │
│                                         │
│  Paso 2 de 4                            │
│  ○ ● ○ ○                                │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │           SIGUIENTE →           │    │
│  └─────────────────────────────────┘    │
│                                         │
│  [Omitir tutorial]                      │
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.6.3 Tutorial — Paso 3 de 4

```
┌─────────────────────────────────────────┐
│                                         │
│                                         │
│         ┌───────────────────┐           │
│         │                   │           │
│         │    💰 $10,000     │           │
│         │                   │           │
│         └───────────────────┘           │
│                                         │
│     Define tu Monto y Período          │
│                                         │
│  Ingresa cuánto querrías haber          │
│  invertido y selecciona el período      │
│  de tiempo para ver el resultado.       │
│                                         │
│  Paso 3 de 4                            │
│  ○ ○ ● ○                                │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │           SIGUIENTE →           │    │
│  └─────────────────────────────────┘    │
│                                         │
│  [Omitir tutorial]                      │
│                                         │
└─────────────────────────────────────────┘
```

---

#### 2.6.4 Tutorial — Paso 4 de 4

```
┌─────────────────────────────────────────┐
│                                         │
│                                         │
│         ┌───────────────────┐           │
│         │                   │           │
│         │      📈  💎       │           │
│         │   +$2,550        │           │
│         │                   │           │
│         └───────────────────┘           │
│                                         │
│     Mira tu Potencial Ganancia         │
│                                         │
│  Compara resultados entre perfiles,     │
│  guarda tus simulaciones y             │
│  compártelas con amigos.               │
│                                         │
│  Paso 4 de 4                            │
│  ○ ○ ○ ●                                │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │      ¡COMENZAR A SIMULAR!      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  [No volver a mostrar]                  │
│                                         │
└─────────────────────────────────────────┘
```

---

## 3. DESIGN SYSTEM

### 3.1 PALETA DE COLORES

#### 3.1.1 Colores Principales (Brand)

```
┌─────────────────────────────────────────────────────────────┐
│  NOMBRE           HEX        RGB            USO             │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  NAVY PRIMARY    #0F2A4A   rgb(15,42,74)   Headers, fondos  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  GOLD SECONDARY  #D4AF37   rgb(212,175,55)  CTAs, accents    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  NAVY LIGHT     #1A3F66   rgb(26,63,102)   Hover states     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  GOLD LIGHT     #E5C76B   rgb(229,199,107) Hover gold       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  GOLD DARK      #B8962F   rgb(184,150,47)  Pressed gold     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  WHITE          #FFFFFF   rgb(255,255,255)  Texto sobre navy │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  OFF-WHITE      #F8F9FB   rgb(248,249,251)  Fondos claros    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  GRAY LIGHT     #E8ECF0   rgb(232,236,240) Skeletons, borders│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  GRAY MEDIUM    #8A9BAD   rgb(138,155,173) Texto secundario │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  GRAY DARK      #5A6B7D   rgb(90,107,125)  Labels, hints    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  TEXT PRIMARY   #1E2A3A   rgb(30,42,58)    Texto principal   │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  TEXT SECONDARY #5A6B7D   rgb(90,107,125)  Texto secundario │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.1.2 Colores de Estado (Semánticos)

```
┌─────────────────────────────────────────────────────────────┐
│  NOMBRE           HEX        RGB            USO             │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ✅ SUCCESS      #22C55E   rgb(34,197,94)   Ganancias, OK    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SUCCESS BG     #DCFCE7   rgb(220,252,231) Fondo success    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  🔴 ERROR       #EF4444   rgb(239,68,68)    Pérdidas, error │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  ERROR BG       #FEE2E2   rgb(254,226,226) Fondo error      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  ⚠️ WARNING     #F59E0B   rgb(245,158,11)  Warnings         │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  WARNING BG     #FEF3C7   rgb(254,243,199) Fondo warning    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  ℹ️ INFO        #3B82F6   rgb(59,130,246)  Info callouts    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  INFO BG        #DBEAFE   rgb(219,234,254) Fondo info      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.1.3 Colores de Gráficos

```
┌─────────────────────────────────────────────────────────────┐
│  NOMBRE              HEX        PERFIL / USO                │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  CHART CONSERVADOR  #22C55E   rgb(34,197,94)  Verde estable │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  CHART EQUILIBRADO   #3B82F6   rgb(59,130,246)  Azul medio  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  CHART AGRESIVO     #F59E0B   rgb(245,158,11)  Naranja alto  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  CHART ULTRA        #EF4444   rgb(239,68,68)    Rojo máximo │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  CHART LINE INPUT   #8A9BAD   rgb(138,155,173) Línea base   │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  CHART GRID        #E8ECF0   rgb(232,236,240) Grid lines   │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  CHART AXIS         #5A6B7D   rgb(90,107,125)  Ejes labels │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.1.4 Dark Mode Palette (Opcional)

```
┌─────────────────────────────────────────────────────────────┐
│  NOMBRE           HEX        RGB            USO             │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DARK BG          #0A1628   rgb(10,22,40)   Fondo principal │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DARK SURFACE     #152238   rgb(21,34,56)   Cards, surfaces │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DARK BORDER      #1E3A5F   rgb(30,58,95)   Bordes          │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DARK TEXT        #E8ECF0   rgb(232,236,240) Texto claro    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DARK TEXT MUTED  #8A9BAD   rgb(138,155,173) Texto secundario│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 3.2 TIPOGRAFÍA

#### 3.2.1 Familia Tipográfica

```
┌─────────────────────────────────────────────────────────────┐
│  PLATAFORMA          FUENTE PRINCIPAL    FALLBACK          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  iOS / Apple         SF Pro Display      -apple-system    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Android / Web      Inter                 Roboto, sans-serif│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Telegram WebView   Inter                 Roboto, sans-serif│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  NOTA: Usar font-family: 'Inter', -apple-system,           │
│        BlinkMacSystemFont, sans-serif;                      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.2.2 Escala Tipográfica

```
┌─────────────────────────────────────────────────────────────┐
│  TOKEN           SIZE    LINE-HEIGHT  WEIGHT    USO          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  --text-xs       10sp    14px (1.4)   400       Legal, notes │
│  --text-sm       12sp    16px (1.4)   400       Labels, hints│
│  --text-base     14sp    20px (1.4)   400       Body text   │
│  --text-md       16sp    24px (1.5)   500       Subheadings │
│  --text-lg       18sp    26px (1.4)   600       Card titles │
│  --text-xl       20sp    28px (1.4)   600       Section head│
│  --text-2xl      24sp    32px (1.3)   700       H2          │
│  --text-3xl      32sp    40px (1.25)  700       H1          │
│  --text-4xl      40sp    48px (1.2)   700       Big numbers │
│  --text-5xl      48sp    56px (1.17)  700       Hero numbers│
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.2.3 Estilos Tipográficos por Componente

```
┌─────────────────────────────────────────────────────────────┐
│  COMPONENTE          TOKEN           STYLE                  │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  App Bar Title      --text-lg        600, navy             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Section Header     --text-xl        600, navy              │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Card Title         --text-lg        600, navy              │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Body Text          --text-base      400, text-primary      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Body Secondary     --text-base      400, text-secondary     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Label              --text-sm         500, gray-dark         │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Caption            --text-xs         400, gray-medium        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Button Text        --text-md         600, white/navy        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Input Text         --text-md         400, navy             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Input Placeholder  --text-md         400, gray-medium        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Number Large       --text-4xl        700, navy/success/error│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Number Hero        --text-5xl        700, gold              │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 3.3 SISTEMA DE ESPACiado

#### 3.3.1 Base Unit & Scale

```
┌─────────────────────────────────────────────────────────────┐
│  TOKEN   VALOR    EQUIVALENTE        USO                    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  --sp-0   0px      0                  Sin espacio            │
│  --sp-1   4px      0.5x               Entre elementos íntimos│
│  --sp-2   8px      1x BASE            Padding mínimo        │
│  --sp-3   12px     1.5x               Espaciado pequeño      │
│  --sp-4   16px     2x                 Padding default inputs │
│  --sp-5   20px     2.5x               Padding pantalla       │
│  --sp-6   24px     3x                 Entre secciones         │
│  --sp-8   32px     4x                 Espaciado grande       │
│  --sp-10  40px     5x                 Headers a content      │
│  --sp-12  48px     6x                 Espaciado XL           │
│  --sp-16  64px     8x                 Entre secciones mayores │
│  --sp-20  80px     10x                Espaciado hero         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.3.2 Padding por Componente

```
┌─────────────────────────────────────────────────────────────┐
│  COMPONENTE              PADDING           MARGIN           │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Screen Container      px: 20px           —                 │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Card Default          px: 16px, py: 16px  mb: 16px         │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Card Elevated         px: 20px, py: 20px  mb: 16px         │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Button Primary        px: 24px, py: 14px —                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Button Secondary      px: 24px, py: 14px —                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Input Field           px: 16px, py: 12px —                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Bottom Sheet          px: 20px, pt: 12px —                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Modal                 px: 24px          —                 │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Bottom Nav Item       py: 8px            —                 │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Section Divider       my: 24px          —                 │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 3.4 BORDES Y SOMBRAS

#### 3.4.1 Border Radius

```
┌─────────────────────────────────────────────────────────────┐
│  TOKEN           VALUE      USO                             │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  --radius-sm     4px       Inputs, chips pequeños          │
│  --radius-md     8px       Buttons, cards                   │
│  --radius-lg     12px      Cards grandes, modals            │
│  --radius-xl     16px      Bottom sheets                   │
│  --radius-full   9999px    Pills, avatars, FAB              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.4.2 Sombras (Shadows)

```
┌─────────────────────────────────────────────────────────────┐
│  TOKEN           VALUE                                    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  --shadow-sm     0px 1px 2px rgba(15,42,74,0.05)           │
│  --shadow-md     0px 4px 12px rgba(15,42,74,0.10)         │
│  --shadow-lg     0px 8px 24px rgba(15,42,74,0.15)         │
│  --shadow-xl     0px 16px 48px rgba(15,42,74,0.20)        │
│                                                             │
│  APLICACIÓN:                                               │
│  Cards default: --shadow-sm                               │
│  Cards elevated: --shadow-md                               │
│  Modals/dialogs: --shadow-lg                               │
│  Bottom sheets: ninguna (usar border)                      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 3.4.3 Bordes

```
┌─────────────────────────────────────────────────────────────┐
│  TOKEN           VALUE              USO                     │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  --border-light  1px solid #E8ECF0   Separadores            │
│  --border-medium 1px solid #D1D9E0   Cards, inputs          │
│  --border-dark   2px solid #D4AF37   Selected state         │
│  --border-error  2px solid #EF4444   Error state             │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 4. ESTADOS DE COMPONENTES

### 4.1 BOTONES

#### 4.1.1 Button Primary

```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     TEXT         BORDER/SHADOW   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      #D4AF37        #0F2A4A       shadow-sm       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #E5C76B        #0F2A4A       shadow-md       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  PRESSED      #B8962F        #0F2A4A       shadow-none     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DISABLED     #D1D9E0        #8A9BAD       none            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  LOADING      #D4AF37        (spinner)     shadow-sm       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Height: 52px                                                │
│  Padding: 24px horizontal                                   │
│  Border-radius: 8px (--radius-md)                          │
│  Font: --text-md, weight 600                               │
│  Tap target mínimo: 48px altura                            │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.1.2 Button Secondary

```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     TEXT         BORDER         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      transparent    #0F2A4A      1px #0F2A4A     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #0F2A4A10      #0F2A4A      1px #0F2A4A     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  PRESSED      #0F2A4A20      #0F2A4A      1px #0F2A4A     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DISABLED     transparent    #8A9BAD      1px #D1D9E0     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Height: 48px                                                │
│  Padding: 24px horizontal                                   │
│  Border-radius: 8px (--radius-md)                          │
│  Font: --text-md, weight 600                               │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.1.3 Button Ghost

```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     TEXT         BORDER         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      transparent    #0F2A4A      none           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #0F2A4A08      #0F2A4A      none           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  PRESSED      #0F2A4A15      #0F2A4A      none           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DISABLED     transparent    #8A9BAD      none           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Height: 44px (tap-friendly)                               │
│  Padding: 16px horizontal                                   │
│  Font: --text-base, weight 500                             │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.1.4 Button Danger

```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     TEXT         BORDER/SHADOW   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      #EF4444        #FFFFFF      none            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #DC2626        #FFFFFF      none            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  PRESSED      #B91C1C        #FFFFFF      none            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DISABLED     #FCA5A5        #FFFFFF      none            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS: Same dimensions as Primary                         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 4.2 INPUT FIELDS

#### 4.2.1 Text/Number Input

```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     BORDER        TEXT/LABEL     │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      #FFFFFF        1px #D1D9E0  #1E2A3A / #5A6B7D│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  FOCUSED      #FFFFFF        2px #D4AF37  #1E2A3A / #0F2A4A│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  FILLED       #FFFFFF        1px #D1D9E0  #1E2A3A / #8A9BAD│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  ERROR        #FEF2F2        2px #EF4444  #1E2A3A / #EF4444│
│  ─────────────────────────────────────────────────────────  │
│  ERROR MSG    —              —            #EF4444, --text-sm│
│                                                             │
│  DISABLED     #F8F9FB        1px #E8ECF0  #8A9BAD / #B8C4D0│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Height: 52px (para inputs de monto usar 64px)             │
│  Padding: 16px horizontal                                   │
│  Border-radius: 8px (--radius-md)                          │
│  Font input: --text-md, weight 500                         │
│  Placeholder: --text-md, #8A9BAD                           │
│  Label: --text-sm, #5A6B7D, 4px sobre input               │
│  Helper/error: --text-xs, debajo input, 4px gap            │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.2.2 Quick Amount Chips

```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     TEXT         BORDER         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      #F8F9FB        #5A6B7D      1px #E8ECF0     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #E8ECF0        #0F2A4A      1px #D1D9E0     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SELECTED     #0F2A4A        #FFFFFF      none            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Height: 36px                                                │
│  Padding: 12px horizontal                                   │
│  Border-radius: 18px (--radius-full)                       │
│  Font: --text-sm, weight 500                               │
│  Gap entre chips: 8px                                      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.2.3 Period Toggle Pills

```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     TEXT         BORDER         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      transparent    #5A6B7D      1px #D1D9E0     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #0F2A4A08      #0F2A4A      1px #0F2A4A     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SELECTED     #0F2A4A        #FFFFFF      none            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Width: flexible (mínimo 56px)                             │
│  Height: 40px                                                │
│  Padding: 8px horizontal                                   │
│  Border-radius: 20px (--radius-full)                       │
│  Font: --text-sm, weight 600                               │
│  Gap entre pills: 8px                                      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 4.3 CARDS

#### 4.3.1 Card Default (Sin sombra)

```
┌─────────────────────────────────────────────────────────────┐
│  PROPIEDAD         VALUE                                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Background        #FFFFFF                                │
│  Border             1px solid #E8ECF0                      │
│  Border-radius      12px (--radius-lg)                     │
│  Padding            16px                                    │
│  Shadow             none                                   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.3.2 Card Elevated (Con sombra)

```
┌─────────────────────────────────────────────────────────────┐
│  PROPIEDAD         VALUE                                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Background        #FFFFFF                                │
│  Border             none                                   │
│  Border-radius      12px (--radius-lg)                     │
│  Padding            20px                                    │
│  Shadow             --shadow-md                           │
│                                                             │
│  HOVER STATE (si clickeable):                              │
│  Shadow             --shadow-lg                           │
│  Transform          translateY(-2px)                      │
│  Transition         200ms ease-out                        │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.3.3 Card de Perfil (Selector)


```
┌─────────────────────────────────────────────────────────────┐
│  ESTADO        BACKGROUND     BORDER        SHADOW         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      #FFFFFF        1px #E8ECF0   none           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #FFFFFF        1px #D1D9E0   shadow-sm       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SELECTED     #FFF9E6        2px #D4AF37   shadow-sm       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DISABLED     #F8F9FB        1px #E8ECF0   none           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Width: ~80px (depende de contenido)                      │
│  Min-height: 88px                                           │
│  Padding: 12px                                               │
│  Border-radius: 12px (--radius-lg)                         │
│  Icon size: 32px                                             │
│  Label: --text-xs, weight 500                              │
│  Sublabel: --text-xs, weight 400                           │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 4.4 TOGGLE / RADIO GROUP

#### Selector de Perfil (4 opciones horizontales)

```
┌─────────────────────────────────────────────────────────────┐
│  ITEM ESTADO     BACKGROUND     BORDER        ICON/TEXT    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DEFAULT      #F8F9FB        1px #E8ECF0   #8A9BAD / #5A6B7D│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  HOVER        #F8F9FB        1px #D1D9E0   #0F2A4A / #1E2A3A│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SELECTED     #FFF9E6        2px #D4AF37   #D4AF37 / #0F2A4A│
│  CHECKMARK    —              —            ✓ verde al lado  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DISABLED     #F8F9FB        1px #E8ECF0   #B8C4D0 / #B8C4D0│
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  ANIMATION: Selección con scale 0.95→1.0, 150ms            │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 4.5 BADGES / TAGS

```
┌─────────────────────────────────────────────────────────────┐
│  TIPO           BG           TEXT         BORDER/RADIUS   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Success       #DCFCE7      #166534      none / 4px        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Error         #FEE2E2      #991B1B      none / 4px        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Warning       #FEF3C7      #92400E      none / 4px        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Info          #DBEAFE      #1E40AF      none / 4px        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Neutral       #F1F5F9      #475569      none / 4px        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Risk Low      #DCFCE7      #166534      none / full       │
│  Risk Medium   #FEF3C7      #92400E      none / full       │
│  Risk High     #FED7AA      #9A3412      none / full       │
│  Risk Extreme  #FEE2E2      #991B1B      none / full       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SPECS:                                                     │
│  Padding: 4px vertical, 8px horizontal                     │
│  Font: --text-xs, weight 500                               │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 4.6 LOADING STATES

#### 4.6.1 Spinner

```
┌─────────────────────────────────────────────────────────────┐
│  TIPO           COLOR          SIZE         ANIMATION       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Primary       #D4AF37        24px        rotate 1s linear │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Secondary     #0F2A4A        24px        rotate 1s linear │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  White         #FFFFFF        24px        rotate 1s linear │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  INLINE        #D4AF37        16px        rotate 1s linear │
│  ( dentro btn)                                         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.6.2 Skeleton Loader

```
┌─────────────────────────────────────────────────────────────┐
│  PROPIEDAD         VALUE                                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Background        #E8ECF0                                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Shimmer color     #F5F7F9                                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Shimmer direction left → right                            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Animation duration  1.5s ease-in-out infinite             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Border-radius      Igual al componente real              │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  SHIMMER KEYFRAMES:                                        │
│  0%:   translateX(-100%) background #E8ECF0               │
│  50%:  translateX(0%) background #F5F7F9                  │
│  100%: translateX(100%) background #E8ECF0               │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

#### 4.6.3 Progress Bar (indeterminate)

```
┌─────────────────────────────────────────────────────────────┐
│  PROPIEDAD         VALUE                                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Track color       #E8ECF0                                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Indicator color   #D4AF37                                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Height            4px                                      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Border-radius     2px                                     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Animation         width 0%→100%→0%, 1.5s ease-in-out      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 5. ANIMACIONES Y MICRO-INTERACCIONES

### 5.1 TIMING TOKENS

```
┌─────────────────────────────────────────────────────────────┐
│  TOKEN            VALUE       USO                           │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  --duration-fast   150ms     Hover states, micro-interact  │
│  --duration-base   200ms     Transiciones normales         │
│  --duration-slow   300ms     Apertura de sheets, cards      │
│  --duration-slower 400ms     Page transitions              │
│  --duration-slowest 500ms    Animaciones complejas         │
│                                                             │
│  --ease-default    ease-out  Transiciones de UI            │
│  --ease-in-out     ease-in-out Principales                 │
│  --ease-spring     cubic-bezier(0.34, 1.56, 0.64, 1) Bounce  │
│  --ease-smooth     cubic-bezier(0.4, 0, 0.2, 1) Smooth      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 5.2 MICRO-INTERACCIONES POR COMPONENTE

#### 5.2.1 Selector de Perfil

```
FLUJO COMPLETO:
──────────────────────────────────────────────────────────────

1. TAP EN PERFIL (default → hover)
   Animation: background #F8F9FB, scale(1.02), 150ms ease-out
   
2. TAP EN PERFIL (hover → selected)
   Animation: 
   - Scale 0.95 (press feedback), 100ms
   - Scale 1.0 (release), 150ms ease-spring
   - Border 2px #D4AF37, 150ms ease-out
   - Background #FFF9E6, 200ms ease-out
   - Checkmark aparece con fade + scale, 200ms

3. OTRO PERFIL SELECCIONADO (selected → default)
   Animation:
   - Border 1px #E8ECF0, 150ms
   - Background #F8F9FB, 150ms
   - Checkmark desvanece, 100ms

INFO CARD EXPANDIDA:
──────────────────────────────────────────────────────────────
1. AL TAP EN "VER MÁS" DEL PERFIL SELECCIONADO
   Animation:
   - Height: 0 → auto (calculado), 300ms ease-out
   - Opacity: 0 → 1, 200ms ease-out
   - Content slide up 8px, 300ms

2. AL CERRAR (tap fuera o X)
   Animation:
   - Height: auto → 0, 250ms ease-in
   - Opacity: 1 → 0, 150ms ease-in
```

#### 5.2.2 Input de Monto

```
FLUJO COMPLETO:
──────────────────────────────────────────────────────────────

1. FOCUS EN INPUT
   Animation:
   - Border color #D1D9E0 → #D4AF37, 150ms
   - Border width 1px → 2px, 150ms
   - Subtle glow: box-shadow 0 0 0 3px rgba(212,175,55,0.1)
   - Label color #5A6B7D → #0F2A4A, 150ms

2. TIPEANDO (while focused)
   - Cursor blink standard
   - Number formatting live (commas cada 3 dígitos)

3. QUICK AMOUNT TAP
   Animation:
   - Chip scale 0.95, 100ms
   - Value aparece en input con fade + slide up 4px, 150ms
   - Input hace subtle bounce, 200ms ease-spring

4. BLUR (si valor válido)
   Animation:
   - Border #D4AF37 → #D1D9E0, 150ms
   - Glow desaparece, 150ms
   
5. BLUR (si valor inválido o vacío)
   Animation:
   - Border #D4AF37 → #EF4444, 150ms
   - Error message slide down 4px + fade in, 200ms
   - Shake horizontal 3px, 300ms (solo si error)

6. ERROR SHAKE
   Keyframes:
   0%: translateX(0)
   25%: translateX(-4px)
   50%: translateX(4px)
   75%: translateX(-4px)
   100%: translateX(0)
   Duration: 300ms
```

#### 5.2.3 Botón CTA Principal

```
FLUJO COMPLETO:
──────────────────────────────────────────────────────────────

1. DEFAULT
   Background: #D4AF37
   Shadow: 0 2px 8px rgba(212,175,55,0.3)

2. HOVER (desktop) / TAP (mobile)
   Animation:
   - Background #E5C76B, 150ms
   - Shadow: 0 4px 16px rgba(212,175,55,0.4)
   - Transform: translateY(-1px)

3. PRESSED
   Animation:
   - Background #B8962F, 100ms
   - Shadow: none
   - Transform: translateY(0)
   - Scale: 0.98

4. DISABLED
   Opacity: 0.5
   Cursor: not-allowed

5. LOADING STATE
   Animation:
   - Spinner aparece (fade in 200ms)
   - Text opacity: 1 → 0.5
   - Button no clickeable (pointer-events: none)
   - Spinner rota infinitamente
```

#### 5.2.4 Toggle Pills (Período)

```
FLUJO COMPLETO:
──────────────────────────────────────────────────────────────

1. TAP EN PILL (no seleccionado)
   Animation:
   - Scale 0.95, 100ms
   - Background transparent → #0F2A4A, 150ms ease-out
   - Text #5A6B7D → #FFFFFF, 150ms
   
2. PILL YA SELECCIONADA (tap en misma)
   Sin animación (ya está seleccionada)
   
3. OTRO PILL SELECCIONADO
   Animation:
   - Pill anterior: #0F2A4A → transparent, #FFFFFF → #5A6B7D
   - Pill nueva: scale 0.95 → 1.0, bg transparent → #0F2A4A
   - Timing: 200ms ease-out para ambos
```

---

### 5.3 ANIMACIONES DE PANTALLA

#### 5.3.1 Transición SimuladorHome → SimuladorResult

```
TIPO: Slide horizontal con fade
──────────────────────────────────────────────────────────────

SimuladorHome (sale):
  Animation:
  - translateX(0) → translateX(-30%)
  - opacity: 1 → 0
  - duration: 300ms ease-in

SimuladorResult (entra):
  Animation:
  - translateX(30%) → translateX(0)
  - opacity: 0 → 1
  - duration: 400ms ease-out
  - delay: 50ms (overlap suave)

GRÁFICO APARICIÓN:
──────────────────────────────────────────────────────────────
1. Card de resultado aparece:
   - Scale 0.9 → 1.0, opacity 0 → 1
   - Duration: 400ms ease-spring
   
2. Número grande (ganancia):
   - Starts at 0, counts up to final value
   - Duration: 1200ms
   - Easing: ease-out
   - Format: $X,XXX con commas
   
3. Gráfico de línea:
   - Draw animation desde izquierda
   - Duration: 800ms ease-out
   - delay: 400ms (después del número)
   
4. Tabla de desglose:
   - Stagger animation, cada row 50ms delay
   - Slide from left + fade in
   - Duration: 300ms each
```

#### 5.3.2 Bottom Sheet (SimuladorPerfil)

```
APERTURA:
──────────────────────────────────────────────────────────────
1. Backdrop aparece:
   - Background #0F2A4A opacity 0 → 0.5
   - Duration: 200ms ease-out
   
2. Sheet slide up:
   - translateY(100%) → translateY(0)
   - Duration: 300ms ease-out
   - Easing: cubic-bezier(0.34, 1.56, 0.64, 1) (spring)
   
3. Content fade in:
   - opacity: 0 → 1
   - Duration: 200ms
   - delay: 150ms

CIERRE:
──────────────────────────────────────────────────────────────
1. Sheet slide down:
   - translateY(0) → translateY(100%)
   - Duration: 250ms ease-in
   
2. Backdrop fade out:
   - opacity: 0.5 → 0
   - Duration: 200ms
   - delay: 50ms

DRAG TO DISMISS:
──────────────────────────────────────────────────────────────
1. Drag down más de 40% → dismiss
2. Velocity-based: si velocity > 500px/s → dismiss
3. Rubber band effect cuando drag hacia arriba
```

#### 5.3.3 Toast Notifications

```
APARICIÓN:
──────────────────────────────────────────────────────────────
- translateY(100%) → translateY(0)
- opacity: 0 → 1
- Duration: 300ms ease-out
- Position: bottom, 80px from bottom nav

PERMANENCIA:
──────────────────────────────────────────────────────────────
- Duration: 3000ms (3 segundos)
- Progress bar aparece debajo del toast

DESAPARICIÓN:
──────────────────────────────────────────────────────────────
- translateY(0) → translateY(100%)
- opacity: 1 → 0
- Duration: 200ms ease-in
```

---

### 5.4 PULL TO REFRESH

```
ESPECIFICACIÓN:
──────────────────────────────────────────────────────────────

TRIGGER: 80px pull distance

ANIMATION SECUENCE:
1. 0-40px: Spinner aparece gradualmente
2. 40-80px: Spinner大小的增加 (80px normal)
3. 80px+: Refresh activa

REFRESH INDICATOR:
- Spinner color: #D4AF37
- Spinner size: 24px → 32px (al llegar a 80px)
- Texto: "Soltar para actualizar" → "Actualizando..."
- Duration del refresh: mínimo 1s (mostrar feedback)

POST-REFRESH:
- Spinner checkmark (✓) por 500ms
- Success toast si hubo nuevos datos
- Lista hace scroll animation
```

---

### 5.5 SKELETON LOADER ANIMATIONS

```
PATRÓN SHIMMER:
──────────────────────────────────────────────────────────────

@keyframes shimmer {
  0% {
    background-position: -200% 0;
    background-color: #E8ECF0;
  }
  50% {
    background-position: 200% 0;
    background-color: #F5F7F9;
  }
  100% {
    background-position: 200% 0;
    background-color: #E8ECF0;
  }
}

USAGE:
.skeleton {
  background: linear-gradient(
    90deg,
    #E8ECF0 0%,
    #F5F7F9 50%,
    #E8ECF0 100%
  );
  background-size: 200% 100%;
  animation: shimmer 1.5s ease-in-out infinite;
}

DURACIÓN POR TIPO DE CONTENIDO:
──────────────────────────────────────────────────────────────
- Icono pequeño: 24x24, 800ms
- Text line: width variable, height 16px, 1000ms
- Card completa: 1.5s
- Gráfico placeholder: 1.5s
- Lista de 3 items: stagger 200ms
```

---

## 6. FLUJO DE USUARIO COMPLETO

### 6.1 USER FLOW PRINCIPAL

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  [USUARIO LLEGA AL SIMULADOR]                               │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ Primera vez?     │──SÍ──→ [Mostrar Tutorial 4 pasos]      │
│  └────────┬────────┘                                        │
│           │ NO                                              │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ SimuladorHome   │                                        │
│  │ (Skeleton 1s)   │                                        │
│  └────────┬────────┘                                        │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ Perfiles cargados│  ← API call profiles                 │
│  │ Usuario ve 4     │                                        │
│  │ opciones         │                                        │
│  └────────┬────────┘                                        │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────────────────────┐                       │
│  │ FLUYO DE CONFIGURACIÓN          │                       │
│  │                                  │                       │
│  │ [1] Selecciona Perfil            │                       │
│  │     └─ Tap en card → Bottom sheet│                       │
│  │         └─ Ver detalles → Volver│                       │
│  │                                  │                       │
│  │ [2] Ingresa Monto                │                       │
│  │     └─ Typing con formato        │                       │
│  │     └─ Tap quick amounts         │                       │
│  │                                  │                       │
│  │ [3] Selecciona Período           │                       │
│  │     └─ Tap en pill              │                       │
│  │                                  │                       │
│  └────────┬─────────────────────────────────┘                │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ Botón "Simular" │                                        │
│  │ habilitado       │──Monto=0──→ [VALIDACIÓN]              │
│  └────────┬────────┘                                        │
│           │ Monto>0                                         │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ [Loading state] │                                        │
│  │ Spinner 1.5s    │                                        │
│  └────────┬────────┘                                        │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ SimuladorResult │                                        │
│  │                  │                                        │
│  │ • Número grande │                                        │
│  │ • Gráfico anim  │                                        │
│  │ • Desglose año  │                                        │
│  │ • Comparativa    │                                        │
│  └────────┬────────┘                                        │
│           │                                                 │
│     ┌─────┴─────┐                                           │
│     │           │                                           │
│     ▼           ▼                                           │
│  [Guardar]  [Compartir]                                    │
│     │           │                                           │
│     ▼           ▼                                           │
│  [Toast:      [Share sheet]                                 │
│  "Guardado"]  [Telegram/WhatsApp/    │
│               Email/Copiar]                                 │
│                                                             │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ Nueva Simulación│                                        │
│  │ → Volver a Home │                                        │
│  └─────────────────┘                                        │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 6.2 USER FLOW: HISTORIAL

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  [DESDE CUALQUIER PANTALLA]                                 │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ Tap en menú ☰  │                                        │
│  └────────┬────────┘                                        │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ Menú desplegable│                                        │
│  │ • Inicio         │                                        │
│  │ • Simulador      │                                        │
│  │ • Planes         │                                        │
│  │ • Perfiles       │                                        │
│  │ • Historial   ←──│──[AQUÍ]                                │
│  │ • Contacto       │                                        │
│  └────────┬────────┘                                        │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ SimuladorHistorial│                                        │
│  │                  │                                        │
│  │ [Search bar]    │                                        │
│  │ [Filter chips]   │                                        │
│  │                  │                                        │
│  │ • Sección HOY    │                                        │
│  │   └─ Cards × n  │                                        │
│  │ • Sección AYER  │                                        │
│  │ • Sección FECHA  │                                        │
│  │                  │                                        │
│  └────────┬────────┘                                        │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐                                        │
│  │ Tap en card     │──┐                                      │
│  └────────┬────────┘  │                                      │
│           │             │                                      │
│           ▼             │                                      │
│  ┌─────────────────┐   │                                      │
│  │ SimuladorDetalle│   │                                      │
│  │                  │   │                                      │
│  │ • Resultado      │   │                                      │
│  │ • Evolución      │◄──┘                                      │
│  │ • Desglose año  │                                          │
│  │ • Notas pers.   │                                          │
│  │                  │                                          │
│  │ [Repetir sim.]  │                                          │
│  │ [Volver]         │                                          │
│  └─────────────────┘                                        │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 6.3 FLUJO DE ERRORES

```
┌─────────────────────────────────────────────────────────────┐
│  ESCENARIO: Error de red al simular                       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. Usuario da tap en "Simular"                           │
│                                                             │
│  2. Estado: Loading (botón deshabilitado)                 │
│                                                             │
│  3. API call falla (timeout 10s o error 5xx)             │
│                                                             │
│  4. Animación: Loading spinner → icono X                 │
│     Duration: 300ms                                        │
│                                                             │
│  5. Toast error aparece (bottom):                         │
│     ┌─────────────────────────────────┐                    │
│     │ ❌ Error de conexión           │                    │
│     │ Verifica tu internet e intenta│                    │
│     │ nuevamente.                    │                    │
│     │                    [REINTENTAR]│                    │
│     └─────────────────────────────────┘                    │
│                                                             │
│  6. Botón vuelve a estado default                        │
│                                                             │
│  7. Si tap en "Reintentar":                              │
│     → Volver a paso 2                                    │
│                                                             │
│  8. Si tap fuera del toast:                              │
│     → Toast se cierra, usuario queda en Home              │
│                                                             │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│  ESCENARIO: API devuelve error de validación              │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. API devuelve 400 con {error: "monto debe ser > 0"}   │
│                                                             │
│  2. Error message aparece debajo del input:              │
│     "El monto debe ser mayor a $0"                        │
│     (fade in + slide down 4px, 200ms)                     │
│                                                             │
│  3. Input muestra estado error:                           │
│     Border #EF4444, bg #FEF2F2                            │
│                                                             │
│  4. Scroll suave al input si no está visible              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 7. RESPONSIVE Y ADAPTACIONES

### 7.1 BREAKPOINTS

```
┌─────────────────────────────────────────────────────────────┐
│  NOMBRE         MIN-WIDTH    MAX-WIDTH    DISPOSITIVO       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  mobile-s       0px          374px        iPhone SE, pequeño│
│  mobile-m       375px        413px        iPhone estándar   │
│  mobile-l       414px        479px        iPhone Plus/Large │
│  tablet-s       480px        767px        iPad mini        │
│  tablet-m       768px        1023px       iPad             │
│  desktop-s      1024px       1279px       Laptop pequeño   │
│  desktop-m      1280px       1535px       Desktop estándar │
│  desktop-l       1536px       —            Monitor grande   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 7.2 iPHONE SE (320px - 374px) — Mobile S

```
ADAPTACIONES:
──────────────────────────────────────────────────────────────

Header:
- Height: 48px (reducido de 56px)
- Font size título: 16sp (reducido de 18sp)
- Padding horizontal: 16px (reducido de 20px)

Perfiles:
- Cards: scroll horizontal (swipe)
- Width cards: 72px (reducido de 80px)
- Gap: 8px
- Iconos: 28px (reducido de 32px)
- Ver solo 3.5 perfiles visibles

Input Monto:
- Height: 56px
- Font size input: 20sp
- Padding: 12px

Quick amounts:
- Solo mostrar 3 chips: $500, $1K, $5K
- $10K eliminado para ahorrar espacio
- Chips: height 32px, font 11sp

Period pills:
- 4 pills: 1Y, 2Y, 5Y, 10Y (eliminar 3Y)
- Height: 36px
- Font: 12sp

CTA Button:
- Height: 48px
- Font: 14sp

RESULTADO:
──────────────────────────────────────────────────────────────
Gráfico:
- Height: 160px (reducido de 200px)
- Labels fontsize: 10sp

Comparativa perfiles:
- Cards en lista vertical (no grid)
- Padding reducido

Bottom Sheet (Perfil):
- Max height: 70vh (reducido de 85vh)
- Scroll interno si contenido excede
```

---

### 7.3 iPHONE STANDARD (375px - 413px) — Mobile M

```
ADAPTACIONES:
──────────────────────────────────────────────────────────────

Esta es la基准 layout. 
Las specs descritas en este documento son para este breakpoint
a menos que se indique lo contrario.

PERFILES:
- 4 perfiles visibles sin scroll
- Width cards: 76px
- Gap: 8px

WIREFRAME PRINCIPAL YA REFLEJA ESTE BREAKPOINT
```

---

### 7.4 iPHONE PLUS / LARGE (414px - 479px) — Mobile L

```
ADAPTACIONES:
──────────────────────────────────────────────────────────────

Perfiles:
- Width cards: 88px (ligeramente más grande)
- Iconos: 36px
- Textos: font-size +1sp

Input Monto:
- Height: 60px
- Font size input: 24sp

Quick amounts:
- 4 chips completos: $500, $1K, $5K, $10K
- Chip text: 13sp

RESULTADO:
──────────────────────────────────────────────────────────────

Gráfico:
- Height: 180px
- Más espacio para labels

Comparativa:
- 2x2 grid en vez de lista vertical
```

---

### 7.5 TABLET (480px - 1023px) — Tablet

```
ADAPTACIONES:
──────────────────────────────────────────────────────────────

Layout principal:
- Max-width container: 480px (centrado)
- El simulador se comporta como en mobile
- Se puede mostrar en modal más grande

PERFILES:
- Cards más grandes: 100px width
- Más información visible en card

RESULTADO:
──────────────────────────────────────────────────────────────

Gráfico:
- Height: 240px
- Toolbar: horizontal en vez de stacked

DESGLOSE:
- Grid 2 columnas para anual
- Cards más anchas

COMPARATIVA:
- Siempre en grid 2x2
```

---

### 7.6 DESKTOP / WEB (> 768px)

```
ADAPTACIONES:
──────────────────────────────────────────────────────────────

NOTA: El simulador está diseñado PRIMERO para mobile.
      En desktop, se muestra dentro de Telegram WebView.
      Las adaptations son para webviews宽屏.

Layout:
- Container max-width: 400px (simulando mobile)
- Centrado horizontalmente
- Background: #F8F9FB

Header:
- Height: 56px
- Botones: hover states visibles

PERFILES:
- Cards: 88px width
- Hover state con shadow visible

Gráfico:
- Height: 200px
- Tooltips en hover (no tap)

BOTTOM SHEETS:
- En desktop: mostrarse como centered modal
- Max-width: 400px
- Max-height: 80vh
- Border-radius: 16px
- Shadow: --shadow-xl
```

---

### 7.7 LANDSCAPE MODE

```
ADAPTACIONES:
──────────────────────────────────────────────────────────────

Header:
- Height: 48px
- Título puede truncarse

Perfiles:
- 4 perfiles siempre visibles
- Cards: 80px width

RESULTADO:
──────────────────────────────────────────────────────────────

Gráfico:
- Altura reducida: 140px
- Más espacio horizontal para labels Y

Layout 2 columnas:
┌─────────────────────────────────────────┐
│                                         │
│  ┌─────────────┐  ┌─────────────────┐  │
│  │             │  │                 │  │
│  │   Result    │  │   Gráfico       │  │
│  │   Card      │  │   (más ancho)   │  │
│  │             │  │                 │  │
│  ├─────────────┤  ├─────────────────┤  │
│  │             │  │                 │  │
│  │  Comparat.  │  │  Desglose       │  │
│  │             │  │                 │  │
│  └─────────────┘  └─────────────────┘  │
│                                         │
└─────────────────────────────────────────┘

Si altura < 500px:
- Layout依旧是 1 columna
- Gráfico: 140px altura
```

---

## 8. ACCESSIBILITY (WCAG AA)

### 8.1 CONTRASTE DE COLORES

```
┌─────────────────────────────────────────────────────────────┐
│  COMBINACIÓN        RATIO    NIVEL    NOTAS                 │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Navy (#0F2A4A) on White     12.6:1   AAA    Excelente        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Navy on #F8F9FB      11.2:1   AAA    Excelente        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Gold (#D4AF37) on Navy      6.8:1    AA     Bueno           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Gold on White        3.2:1    AA NO  ❌ Insuficiente      │
│  ─────────────────────────────────────────────────────────  │
│  SOLUCIÓN: Usar Gold Dark (#B8962F) on White → 4.8:1 (AA)  │
│                                                             │
│  White on Navy        12.6:1   AAA    Excelente        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Gray (#5A6B7D) on White    5.9:1    AA     Bueno           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Gray on White       3.2:1    AA NO  ❌ Insuficiente      │
│  SOLUCIÓN: Gray Dark (#3D4D5C) on White → 7.0:1 (AA)      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Success (#22C55E) on White  3.8:1    AA NO  ❌ Insuficiente│
│  SOLUCIÓN: Success Dark (#166534) on White → 5.9:1 (AA)  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Error (#EF4444) on White     4.6:1    AA     Aceptable      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  White on Error (#EF4444)     4.6:1    AA     Aceptable      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘

NOTA PARA EL DESARROLLADOR:
Para texto pequeño (< 18sp regular o < 14sp bold), 
el ratio mínimo debe ser 4.5:1 (AA).
Para texto grande (>= 18sp regular o >= 14sp bold), 
el ratio mínimo debe ser 3:1 (AA).
```

---

### 8.2 TAMAÑO DE TAP TARGETS

```
┌─────────────────────────────────────────────────────────────┐
│  RECOMENDACIÓN WCAG: Mínimo 44x44px por touch target        │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  COMPONENTE              MIN SIZE    NOTAS                 │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Bottom Nav Items         44x44px    Incluir label también  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Profile Cards            44x44px    El card entero es tappable
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Period Pills             44px altura, 56px width          │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Quick Amount Chips       36x44px    Aceptable (36>32)     │
│  ─────────────────────────────────────────────────────────  │
│
│  Buttons (Primary/Secondary) 52x48px   ESTÁNDAR          │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Icon buttons (back, share) 44x44px    Incluir padding     │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Input fields              52px height  ESTÁNDAR          │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  List items (historial)     64px min height               │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  TOUCH VS CLICK:                                           │
│  En desktop: hover states visibles                          │
│  En mobile: focus states reemplazan hover                  │
│  Tap target NUNCA menor a 32x32px                          │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 8.3 SOPORTE PARA LECTORES DE PANTALLA

```
┌─────────────────────────────────────────────────────────────┐
│  ARIA LABELS Y SEMÁNTICA                                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ELEMENTO               ARIA-ATTRIBUTE      VALOR           │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Header AppBar         role="banner"                       │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Título AppBar          aria-label          "Simulador de   │
│                                                Portafolio"  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Botón Help             aria-label          "Ayuda"         │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Botón Back             aria-label          "Volver"        │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Selector Perfiles      role="radiogroup"                  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Profile Card (A)       role="radio"                       │
│                         aria-checked="false/true"          │
│                         aria-label="Perfil Conservador,   │
│                                   riesgo bajo"              │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Input Monto            aria-label="Monto a invertir"      │
│                         aria-describedby="monto-helper"   │
│                         aria-invalid="false/true"          │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Quick Amount $1K       aria-label="$1,000"                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Period Pills            role="radiogroup"                  │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Period Pill 3Y          role="radio"                       │
│                         aria-checked="false/true"          │
│                         aria-label="3 años"                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  CTA Button              aria-disabled="false/true"         │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Resultado Ganancia      aria-live="polite"                │
│                         (para que lea el resultado)         │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Toast Error             role="alert"                      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  Bottom Sheet            role="dialog"                     │
│                         aria-modal="true"                  │
│                         aria-labelledby="sheet-title"      │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 8.4 FOCUS MANAGEMENT

```
┌─────────────────────────────────────────────────────────────┐
│  NAVEGACIÓN POR TAB                                         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ORDEN DE TAB:                                              │
│  1. AppBar (back button si existe)                         │
│  2. AppBar (title) - NO focusable                          │
│  3. AppBar (help button)                                   │
│  4. Contenido principal:                                    │
│     a. Profile cards (1→2→3→4)                           │
│     b. Input monto (o skip si disabled)                   │
│     c. Quick amounts (1→2→3→4)                            │
│     d. Period pills (1→2→3→4→5)                          │
│  5. CTA Button                                             │
│  6. Bottom Navigation                                      │
│                                                             │
│  FOCUS VISUAL:                                             │
│  ┌─────────────────────────────────────────┐              │
│  │ .focus-visible {                        │              │
│  │   outline: 2px solid #D4AF37;          │              │
│  │   outline-offset: 2px;                │              │
│  │   border-radius: inherit;              │              │
│  │ }                                      │              │
│  └─────────────────────────────────────────┘              │
│                                                             │
│  MODAL/BOTTOM SHEET FOCUS TRAP:                            │
│  1. Al abrir: focus va a primer elemento interactivo      │
│  2. Shift+Tab循环 vuelve al último                        │
│  3. Tab循环 se queda dentro del modal                      │
│  4. Al cerrar: focus vuelve al elemento que abrió         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 8.5 DARK MODE CONSIDERATIONS

```
┌─────────────────────────────────────────────────────────────┐
│  IMPLEMENTACIÓN DARK MODE                                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  DETECCIÓN:                                                 │
│  1. prefers-color-scheme: dark (sistema)                  │
│  2. Manual toggle en settings (local storage)              │
│  3. Default: follow sistema                                │
│                                                             │
│  TOKENS DARK:                                              │
│  ┌─────────────────────────────────────────┐              │
│  │ :root {                                 │              │
│  │   --bg-primary: #FFFFFF;               │              │
│  │   --bg-surface: #F8F9FB;               │              │
│  │   --text-primary: #1E2A3A;             │              │
│  │ }                                      │              │
│  │                                         │              │
│  │ @media (prefers-color-scheme: dark) {   │              │
│  │   :root {                               │              │
│  │     --bg-primary: #0A1628;             │              │
│  │     --bg-surface: #152238;            │              │
│  │     --text-primary: #E8ECF0;           │              │
│  │   }                                     │              │
│  │ }                                       │              │
│  └─────────────────────────────────────────┘              │
│                                                             │
│  CONTRASTES EN DARK MODE:                                   │
│  - Texto primario (#E8ECF0) on #0A1628 → 14.5:1 (AAA)     │
│  - Gold (#D4AF37) on #152238 → 7.8:1 (AAA)                │
│  - Success (#22C55E) on #152238 → 7.2:1 (AAA)             │
│  - Error (#EF4444) on #152238 → 5.9:1 (AA)                │
│                                                             │
│  CONSIDERACIONES:                                           │
│  - Grayscale en dark mode debe ser #1E3A5F no pure gray    │
│  - Cards en dark mode: usar --bg-surface no pure black   │
│  - Shadows en dark mode: usar sombras de color, no black  │
│  - Iconos: algunos necesitan versión dark (los que usan   │
│    background-color para indicar estado)                  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 9. ICONOGRAFÍA

### 9.1 LIBRERÍA RECOMENDADA

```
┌─────────────────────────────────────────────────────────────┐
│  LIBRERÍA PRINCIPAL: Lucide Icons                           │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ¿Por qué Lucide?                                          │
│  • Open source (MIT)                                        │
│  • Consistente stroke width (2px)                           │
│  • Excelente para mobile (24x24 base)                       │
│  • Tree-shakeable (solo bundle icons usados)               │
│  • Soporte React, Vue, Svelte, vanilla                      │
│  • Incluye variantes: outline, filled, rounded              │
│  • npm: lucide-react, lucide-vue, lucide-svelte           │
│                                                             │
│  ALTERNATIVAS ACEPTABLES:                                  │
│  1. Phosphor Icons (más opciones, más peso)               │
│  2. Heroicons (por Tailwind, outline style)               │
│  3. Feather Icons (minimalista, similar a Lucide)          │
│                                                             │
│  NO RECOMENDADO:                                            │
│  • Material Icons (pesado, estilo inconsistente)           │
│  • Font Awesome (CDN necesario, no tree-shakeable)         │
│  • Custom SVG sueltos (inconsistente)                      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 9.2 ICONOS POR ACCIÓN

```
┌─────────────────────────────────────────────────────────────┐
│  ACCIÓN                  ICONO LUCIDE       TAMAÑO          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  NAVEGACIÓN:                                                │
│  Back / Volver          ArrowLeft          24px            │
│  Forward                ArrowRight         24px            │
│  Menu / Hamburger       Menu               24px            │
│  Close / X              X                  24px            │
│  Close / X (large)      X                  32px            │
│                                                             │
│  ACCIONES PRINCIPALES:                                      │
│  Help / Info             HelpCircle        24px            │
│  Share / Compartir       Share2             24px            │
│  Save / Guardar          Bookmark          24px            │
│  Delete / Eliminar       Trash2            24px            │
│  Edit / Editar           Pencil           24px            │
│  Search                 Search             24px            │
│  Filter                 Filter             24px            │
│  Copy                   Copy               24px            │
│                                                             │
│  FINANZAS / PORTAFOLIO:                                      │
│  Portfolio / Chart      PieChart           24px            │
│  Trend Up (ganancia)     TrendingUp        24px            │
│  Trend Down (pérdida)    TrendingDown      24px            │
│  Dollar / Money          DollarSign        24px            │
│  Percentage             Percent           24px            │
│  Calendar / Date         Calendar          24px            │
│  Clock / History         Clock             24px            │
│                                                             │
│  PERFILES DE RIESGO (CUSTOM):                               │
│  🛡️ Conservador        (Shield) custom     32px            │
│  ⚖️ Equilibrado        (Scale) custom     32px            │
│  🚀 Agresivo            (Rocket) custom    32px            │
│  🌋 Ultra              (Flame) custom    32px            │
│                                                             │
│  UI ELEMENTS:                                               │
│  Checkmark              Check              20px            │
│  Checkmark (large)      Check              24px            │
│  Chevron Down           ChevronDown        20px            │
│  Chevron Right          ChevronRight       20px            │
│  Chevron Left           ChevronLeft        20px            │
│  Plus                   Plus               20px            │
│  Minus                  Minus              20px            │
│  External Link          ExternalLink       16px            │
│  Drag Handle            GripVertical       24px            │
│                                                             │
│  ESTADOS:                                                   │
│  Success / Check         CheckCircle        24px            │
│  Error / Warning         AlertCircle        24px            │
│  Info                   Info                24px            │
│  Loading / Spinner       Loader             24px            │
│                                                             │
│  SOCIAL:                                                    │
│  Telegram               MessageCircle       24px            │
│  WhatsApp               MessageSquare       24px            │
│  Email / Mail           Mail               24px            │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 9.3 ICONOS CUSTOM REQUERIDOS

```
┌─────────────────────────────────────────────────────────────┐
│  ICONOS QUE DEBEN SER CREADOS A MEDIDA                     │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. ICONOS DE PERFIL DE RIESGO                             │
│                                                             │
│  🛡️ SHIELD (Conservador)                                    │
│  Diseño: Escudo con onda de seguridad                      │
│  Color: #22C55E (verde success)                           │
│  Variantes: outline, filled                                │
│  Tamaño: 32x32px                                           │
│                                                             │
│  ⚖️ SCALE (Equilibrado)                                    │
│  Diseño: Balanza con proporciones iguales                  │
│  Color: #3B82F6 (azul)                                     │
│  Variantes: outline, filled                                │
│  Tamaño: 32x32px                                           │
│                                                             │
│  🚀 ROCKET (Agresivo)                                      │
│  Diseño: Cohete estilizado con trazo de movimiento         │
│  Color: #F59E0B (naranja warning)                          │
│  Variantes: outline, filled                                │
│  Tamaño: 32x32px                                           │
│                                                             │
│  🌋 FLAME/EXPLOSION (Ultra Agresivo)                       │
│  Diseño: Llama o explosión estilizada                      │
│  Color: #EF4444 (rojo error)                               │
│  Variantes: outline, filled                                │
│  Tamaño: 32x32px                                           │
│                                                             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  2. ICONOS ILUSTRATIVOS                                    │
│                                                             │
│  📊 CHART ILUSTRATION (Home vacío)                         │
│  Diseño: Gráfico de barras con moneda flotante            │
│  Color: #D4AF37 (gold)                                     │
│  Tamaño: 80x80px (home), 120x120px (tutorial)              │
│                                                             │
│  📋 EMPTY FOLDER (Historial vacío)                         │
│  Diseño: Carpeta vacía con documento                      │
│  Color: #8A9BAD                                            │
│  Tamaño: 64x64px                                           │
│                                                             │
│  🎉 SUCCESS CELEBRATION (Tutorial completo)                │
│  Diseño: Confetti o checkmark grande                       │
│  Color: #D4AF37 + #22C55E                                  │
│  Tamaño: 80x80px                                           │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 9.4 ESPECIFICACIONES TÉCNICAS DE ICONOS

```
┌─────────────────────────────────────────────────────────────┐
│  EXPORTACIÓN Y USO                                          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  FORMATO:                                                   │
│  • SVG para web / React (preferred)                         │
│  • PNG @1x, @2x, @3x para casos especiales                 │
│  • Icon font SOLO si hay many icons (Telegram sí usa)       │
│                                                             │
│  SVG SPECS:                                                 │
│  • viewBox: "0 0 24 24" (base) o "0 0 32 32"               │
│  • stroke-width: 2px (lucide default)                     │
│  • stroke-linecap: round                                   │
│  • stroke-linejoin: round                                  │
│  • fill: none (outline style)                             │
│  • currentColor para herencia de color                     │
│                                                             │
│  EJEMPLO SVG CORRECTO:                                     │
│  ┌─────────────────────────────────────────┐              │
│  │ <svg xmlns="http://www.w3.org/2000/svg │              │
│  │   width="24" height="24"                │              │
│  │   viewBox="0 0 24 24"                  │              │
│  │   fill="none"                          │              │
│  │   stroke="currentColor"                │              │
│  │   stroke-width="2"                    │              │
│  │   stroke-linecap="round"               │              │
│  │   stroke-linejoin="round">            │              │
│  │   <path d="M12 2v20M2 12h20"/>        │              │
│  │ </svg>                                │              │
│  └─────────────────────────────────────────┘              │
│                                                             │
│  NAMING CONVENTION:                                         │
│  • Archivo: icon-[nombre]-[estilo].svg                    │
│  • Ejemplo: icon-trending-up.svg                          │
│  • Componente React: IconTrendingUp.tsx                    │
│                                                             │
│  SPRITES SVG (si muchos icons):                            │
│  • Usar SVG sprite sheet                                   │
│  • Symbol: <symbol id="icon-name" viewBox="0 0 24 24">    │
│  • Uso: <svg><use href="#icon-name"/></svg>              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 10. CONSIDERACIONES TÉCNICAS

### 10.1 STACK RECOMENDADO

```
┌─────────────────────────────────────────────────────────────┐
│  FRONTEND                                                    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Framework:         React 18+ / Next.js 14+               │
│  Language:           TypeScript (strict mode)              │
│  Styling:            Tailwind CSS + custom design tokens   │
│  State:              Zustand (lightweight) o React Context │
│  Forms:              React Hook Form + Zod                 │
│  Animations:         Framer Motion (web)                   │
│  Charts:             Recharts o Chart.js                   │
│  Icons:              Lucide React                          │
│  i18n:               react-i18next (español default)       │
│                                                             │
│  MOBILE (Telegram):                                       │
│  • Telegram Web App SDK (waweb)                           │
│  • Telegraph API para native feel                         │
│  • CSS para responsive (no media queries complejas)       │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 10.2 ESTRUCTURA DE CARPETAS

```
┌─────────────────────────────────────────────────────────────┐
│  src/                                                       │
│  ├── app/                                                  │
│  │   ├── simulador/                                        │
│  │   │   ├── page.tsx           # SimuladorHome            │
│  │   │   ├── resultado/                                 │
│  │   │   │   └── page.tsx       # SimuladorResult        │
│  │   │   ├── historial/                                │
│  │   │   │   └── page.tsx       # SimuladorHistorial     │
│  │   │   └── [id]/                                     │
│  │   │       └── page.tsx       # SimuladorDetalle       │
│  │   └── layout.tsx             # Layout principal        │
│  │                                                      │
│  ├── components/                                           │
│  │   ├── ui/                                             │
│  │   │   ├── Button.tsx                                │
│  │   │   ├── Card.tsx                                  │
│  │   │   ├── Input.tsx                                 │
│  │   │   ├── BottomSheet.tsx                           │
│  │   │   ├── Skeleton.tsx                              │
│  │   │   ├── Toast.tsx                                 │
│  │   │   └── index.ts                                  │
│  │   │                                                  │
│  │   ├── simulador/                                     │
│  │   │   ├── ProfileSelector.tsx                       │
│  │   │   ├── AmountInput.tsx                           │
│  │   │   ├── PeriodSelector.tsx                        │
│  │   │   ├── ResultChart.tsx                          │
│  │   │   ├── ResultCard.tsx                           │
│  │   │   ├── ComparisonTable.tsx                      │
│  │   │   ├── HistoryList.tsx                          │
│  │   │   ├── ProfileDetail.tsx                        │
│  │   │   └── TutorialModal.tsx                        │
│  │   │                                                  │
│  │   └── layout/                                         │
│  │       ├── Header.tsx                                │
│  │       ├── BottomNav.tsx                            │
│  │       └── index.ts                                  │
│  │                                                      │
│  ├── hooks/                                               │
│  │   ├── useSimulacion.ts        # Lógica de simulación  │
│  │   ├── useProfiles.ts         # Fetch perfiles         │
│  │   ├── useHistory.ts          # Historial local        │
│  │   └── useToast.ts                                   │
│  │                                                      │
│  ├── lib/                                                 │
│  │   ├── api.ts                 # Cliente API             │
│  │   ├── calculations.ts       # Fórmulas financieras   │
│  │   └── formatters.ts         # Formato de números      │
│  │                                                      │
│  ├── types/                                               │
│  │   ├── simulacion.ts                                │
│  │   ├── perfil.ts                                    │
│  │   └── index.ts                                     │
│  │                                                      │
│  └── styles/                                             │
│      └── globals.css            # Design tokens + base   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 10.3 DATA MODELS

```
┌─────────────────────────────────────────────────────────────┐
│  TYPESCRIPT INTERFACES                                      │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  // src/types/perfil.ts                                    │
│                                                             │
│  export type RiskLevel = 'conservador' | 'equilibrado'    │
│    | 'agresivo' | 'ultra';                                 │
│                                                             │
│  export interface Perfil {                                 │
│    id: string;                                             │
│    nombre: string;                                         │
│    nivel: RiskLevel;                                       │
│    descripcion: string;                                    │
│    rentabilidadHistorica: number;  // porcentaje anual     │
│    maximaRentabilidad: number;                             │
│    minimaRentabilidad: number;                             │
│    composicion: Composicion[];                             │
│    caracteristicas: Caracteristica[];                      │
│    idealPara: string[];                                     │
│    icono: string;  // nombre del icono Lucide             │
│    color: string;   // hex del color del perfil           │
│  }                                                          │
│                                                             │
│  export interface Composicion {                             │
│    tipo: string;    // 'Bonos', 'Acciones', etc.           │
│    porcentaje: number;                                    │
│  }                                                          │
│                                                             │
│  export interface Caracteristica {                         │
│    tipo: 'positivo' | 'negativo';                          │
│    texto: string;                                          │
│  }                                                          │
│                                                             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  // src/types/simulacion.ts                                │
│                                                             │
│  export interface SimulacionInput {                        │
│    perfilId: string;                                       │
│    monto: number;                                          │
│    periodoAnios: 1 | 2 | 3 | 5 | 10;                       │
│  }                                                          │
│                                                             │
│  export interface SimulacionResult {                      │
│    id: string;                                             │
│    perfilId: string;                                        │
│    montoInicial: number;                                    │
│    valorFinal: number;                                     │
│    ganancia: number;                                       │
│    porcentajeGanancia: number;                            │
│    esPerdida: boolean;                                     │
│    desgloseAnual: DesgloseAnual[];                         │
│    comparativa: ComparativaPerfil[];                       │
│    fechaSimulacion: string;  // ISO date                  │
│    notas?: string;                                         │
│  }                                                          │
│                                                             │
│  export interface DesgloseAnual {                          │
│    anio: number;                                           │
│    porcentaje: number;                                    │
│    valorFinAnio: number;                                   │
│  }                                                          │
│                                                             │
│  export interface ComparativaPerfil {                     │
│    perfilId: string;                                       │
│    ganancia: number;                                       │
│    porcentaje: number;                                    │
│  }                                                          │
│                                                             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  // src/types/index.ts                                     │
│                                                             │
│  export interface ApiResponse<T> {                         │
│    success: boolean;                                       │
│    data?: T;                                               │
│    error?: {                                               │
│      code: string;                                         │
│      message: string;                                      │
│    };                                                      │
│  }                                                          │
│                                                             │
│  export type LoadingState = 'idle' | 'loading' | 'error'; │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 10.4 API ENDPOINTS (MOCK)

```
┌─────────────────────────────────────────────────────────────┐
│  BASE URL: /api/v1/simulador                                 │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  GET /profiles                                              │
│  ─────────────────────────────────────────────────────────  │
│  Response: {                                                │
│    success: true,                                          │
│    data: Perfil[]                                           │
│  }                                                          │
│  Cache: SWR con staleTime: 5 minutos                       │
│                                                             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  POST /simulate                                            │
│  ─────────────────────────────────────────────────────────  │
│  Body: SimulacionInput                                     │
│  Response: SimulacionResult                                │
│  Timeout: 10 segundos                                      │
│  Retry: 2 veces con exponential backoff                    │
│                                                             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  GET /history                                              │
│  ─────────────────────────────────────────────────────────  │
│  Query: { page?: number, limit?: number, perfilId?: string }│
│  Response: {                                                │
│    success: true,                                          │
│    data: SimulacionResult[],                               │
│    pagination: { total: number, page: number }            │
│  }                                                          │
│  Storage: localStorage (backup) + server                   │
│                                                             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  POST /history                                             │
│  ─────────────────────────────────────────────────────────  │
│  Body: { simulacionId: string, notas?: string }           │
│  Response: { success: true }                              │
│                                                             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  DELETE /history/:id                                       │
│  ─────────────────────────────────────────────────────────  │
│  Response: { success: true }                              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 10.5 CÁLCULOS FINANCIEROS

```
┌─────────────────────────────────────────────────────────────┐
│  FÓRMULAS DE SIMULACIÓN                                     │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  RENTABILIDAD COMPUESTA:                                    │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                                                     │    │
│  │  VF = VI × (1 + r)^n                                │    │
│  │                                                     │    │
│  │  Donde:                                            │    │
│  │    VF = Valor Final                                │    │
│  │    VI = Valor Inicial (monto)                     │    │
│  │    r  = Tasa de rendimiento anual (decimal)       │    │
│  │    n  = Número de años                             │    │
│  │                                                     │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                             │
│  GANANCIA TOTAL:                                            │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                                                     │    │
│  │  Ganancia = VF - VI                                │    │
│  │                                                     │    │
│  │  Porcentaje = ((VF - VI) / VI) × 100               │    │
│  │                                                     │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                             │
│  DESGLOSE ANUAL (con variación anual simulada):             │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                                                     │    │
│  │  Para cada año i:                                  │    │
│  │    ri = Rentabilidad anual base ± varianza        │    │
│  │         (usar desviación estándar del perfil)     │    │
│  │                                                     │    │
│  │    VFi = VFi-1 × (1 + ri)                         │    │
│  │                                                     │    │
│  │  (La varianza simula fluctuaciones reales)       │    │
│  │                                                     │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                             │
│  DATOS DE PERFILES (RENTABILIDADES HISTÓRICAS):             │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                                                     │    │
│  │  Conservador:                                       │    │
│  │    Media: 5.2%                                      │    │
│  │    StdDev: 3.1%                                    │    │
│  │    Max: 12.4% (2020)                               │    │
│  │    Min: -2.1% (2018)                               │    │
│  │                                                     │    │
│  │  Equilibrado:                                       │    │
│  │    Media: 8.5%                                      │    │
│  │    StdDev: 7.2%                                    │    │
│  │    Max: 18.2% (2021)                               │    │
│  │    Min: -8.4% (2022)                               │    │
│  │                                                     │    │
│  │  Agresivo:                                          │    │
│  │    Media: 12.8%                                     │    │
│  │    StdDev: 14.5%                                   │    │
│  │    Max: 38.2% (2021)                               │    │
│  │    Min: -18.4% (2022)                              │    │
│  │                                                     │    │
│  │  Ultra Agresivo:                                    │    │
│  │    Media: 16.5%                                     │    │
│  │    StdDev: 22.0%                                   │    │
│  │    Max: 68.4% (2021)                               │    │
│  │    Min: -32.1% (2022)                              │    │
│  │                                                     │    │
│  │  NOTA: Datos basados en índices S&P 500,         │    │
│  │  Bonos del Tesoro y криптовалюты hist.           │    │
│  │  NO son asesoría financiera.                       │    │
│  │                                                     │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 10.6 PREFERENCIAS LOCALES

```
┌─────────────────────────────────────────────────────────────┐
│  LOCAL STORAGE / PREFERENCES                                 │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  KEY                         TYPE        DEFAULT            │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  vertix_tutorial_done         boolean     false             │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  vertix_selected_profile      string      'equilibrado'    │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  vertix_last_amount           number      1000              │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  vertix_last_period           number      3                 │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  vertix_history               JSON array  []                │
│  ─────────────────────────────────────────────────────────  │
│                                                             │
│  vertix_theme                 'light'|'dark'|'system'      │
│                                                             │
│  vertix_language              'es'        (solo español)   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### 10.7 TESTING Checklist

```
┌─────────────────────────────────────────────────────────────┐
│  PRE-LAUNCH CHECKLIST                                        │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  FUNCIONAL:                                                 │
│  □ Seleccionar cada perfil y verificar info card           │
│  □ Ingresar montos: 0, 1, 1000, 1000000, 999999999         │
│  □ Seleccionar cada período: 1Y, 2Y, 3Y, 5Y, 10Y          │
│  □ Verificar cálculo de ganancias (手工 check)             │
│  □ Botón "Simular" habilitado solo con monto > 0          │
│  □ Guardar simulación → aparece en historial             │
│  □ Eliminar simulación del historial                       │
│  □ Buscar en historial                                     │
│  □ Filtrar historial por perfil                            │
│  □ Tutorial aparece solo primera vez                       │
│  □ Bottom sheet abre y cierra correctamente               │
│  □ Drag to dismiss bottom sheet                            │
│  □ Share sheet abre con opciones correctas                 │
│                                                             │
│  ERROR HANDLING:                                            │
│  □ Simular sin conexión → muestra error                    │
│  □ API timeout → mensaje de error + retry                  │
│  □ Monto negativo → validación                             │
│  □ Monto muy grande → formato correcto                     │
│  □ Periodo inválido → default 3Y                           │
│                                                             │
│  PERFORMANCE:                                               │
│  □ Tiempo de carga < 2s (3G)                               │
│  □ Skeleton aparece < 100ms                                │
│  □ Transiciones suaves (no jank)                          │
│  □ Animaciones no bloquean main thread                    │
│                                                             │
│  ACCESSIBILITY:                                             │
│  □ Navegación completa por teclado                         │
│  □ Lector de pantalla lee todos los elementos             │
│  □ Contraste pasa WCAG AA                                 │
│  □ Touch targets mínimo 44x44px                            │
│  □ Focus visible en todos los interactivos                │
│                                                             │
│  COMPATIBILIDAD:                                           │
│  □ iPhone SE (pequeño)                                    │
│  □ iPhone Pro Max (grande)                                │
│  □ iPad                                                    │
│  □ Samsung Galaxy                                          │
│  □ Chrome, Safari, Firefox                                 │
│  □ Telegram Web, Telegram Desktop                          │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## FIN DEL DOCUMENTO

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  VERTIX - Simulador de Portafolio                          │
│  Documento UX/UI Diseño Completo                          │
│                                                             │
│  Versión: 1.0                                              │
│  Fecha: 2026-03-30                                         │
│                                                             │
│  Este documento es la fuente de verdad para               │
│  la implementación del Simulador de Portafolio.          │
│                                                             │
│  Para dudas o clarificaciones, consultar a:               │
│  UX Design Team                                            │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```
