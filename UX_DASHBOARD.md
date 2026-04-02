# VERTIX — Dashboard Personal
## Documento UX/UI Completo

**Versión:** 1.0
**Fecha:** 2026-03-30
**Tipo:** UX/UI Design Specification
**Alcance:** Dashboard Personal (clientes existentes VERTIX)

---

# ÍNDICE

1. [Visión General](#1-visión-general)
2. [Arquitectura de Navegación](#2-arquitectura-de-navegación)
3. [Paleta de Colores Extendida](#3-paleta-de-colores-extendida)
4. [Tipografía](#4-tipografía)
5. [Sistema de Espaciado y Grid](#5-sistema-de-espaciado-y-grid)
6. [Wireframes Detallados por Pantalla](#6-wireframes-detallados-por-pantalla)
7. [Design System de Componentes](#7-design-system-de-componentes)
8. [Sistema de Animaciones](#8-sistema-de-animaciones)
9. [Estados de Componentes](#9-estados-de-componentes)
10. [Consideraciones Mobile-First](#10-consideraciones-mobile-first)
11. [Feedback Visual y Estados](#11-feedback-visual-y-estados)
12. [Micro-interacciones](#12-micro-interacciones)
13. [Accesibilidad](#13-accesibilidad)

---

# 1. VISIÓN GENERAL

## 1.1 Objetivo del Dashboard

El Dashboard Personal es el **centro de control financiero** del cliente VERTIX. Es donde un inversor que ya tiene un portafolio construido viene a:

- **Ver** el valor actual de sus inversiones
- **Entender** su rendimiento (ganancias/pérdidas)
- **Recibir** recomendaciones actionables de su coach
- **Planear** su próxima revisión
- **Sentir** que su dinero está controlado y en buenas manos

## 1.2 Principios de Diseño

| Principio | Aplicación |
|-----------|-----------|
| **Confianza** | Números claros, fuentes legibles, ningún "truco" visual |
| **Simplicidad** | Solo la información que necesita, nada extra |
| **Premium** | Colores navy/dorado, espaciado generoso, transiciones suaves |
| **Transparencia** | Siempre mostrar de dónde vienen los números |
| **Acción** | Cada recomendación debe tener un camino claro |

## 1.3 Usuario Tipo

**María, 34 años, Ciudad de México**
- Inversionista principiante con portafolio de ~$25,000 USD
- Tiene un coach asignado desde hace 3 meses
- Revisa su portafolio 1-2 veces por semana desde Telegram
- Quiere sentirse en control pero no tiene tiempo de estudiar finanzas
- Le asustan los números negativos pero quiere la verdad

---

# 2. ARQUITECTURA DE NAVEGACIÓN

## 2.1 Bottom Navigation (Existente)

```
┌─────────────────────────────────────────┐
│                                           │
│         [CONTENIDO PRINCIPAL]            │
│                                           │
├─────────────────────────────────────────┤
│  🏠 Inicio   📊 Planes   👤 Perfiles   💬 Contacto │
└─────────────────────────────────────────┘
```

**Redirección del tab "Perfiles":**
- Si el usuario NO tiene portafolio → Onboarding de portafolio
- Si el usuario SÍ tiene portafolio → **Dashboard Personal**

## 2.2 Jerarquía de Pantallas

```
Dashboard (raíz)
├── Resumen (Home)           ← Default tab
├── Detalle de Posición     ← Modal/Sheet
├── Historial de Recomen... ← Push navigation
├── Detalle de Gráfico      ← Expanded view
└── Configuración           ← Push navigation
```

## 2.3 Flujo de Navegación

```
[Bottom Nav: Perfiles]
        │
        ▼
┌─────────────────┐
│  DashboardHome  │  ← Resumen del portafolio
│  (Default)      │
└────────┬────────┘
         │
    ┌────┴──────────────────┐
    │                       │
    ▼                       ▼
┌───────────┐        ┌──────────────┐
│ Tap en    │        │ Tap en       │
│ posición  │        │ recomendación│
└─────┬─────┘        └──────┬───────┘
      │                      │
      ▼                      ▼
┌───────────┐        ┌──────────────┐
│ Position  │        │ Recommendation│
│ Detail    │        │ Detail       │
│ (Bottom   │        │ (Bottom       │
│  Sheet)   │        │  Sheet)      │
└───────────┘        └──────────────┘
```

---

# 3. PALETA DE COLORES EXTENDIDA

## 3.1 Colores Primarios

| Nombre | Hex | Uso |
|--------|-----|-----|
| **Navy Profundo** | `#0D1B2A` | Background principal, headers |
| **Navy Medio** | `#1B263B` | Cards, superficies elevadas |
| **Navy Ligero** | `#2D3E50` | Bordes sutiles, separadores |
| **Azul Accent** | `#415A77` | Texto secundario, iconos |
| **Dorado Primary** | `#D4AF37` | CTAs, highlights, elementos premium |
| **Dorado Ligero** | `#F4E4BA` | Fondos de acento, badges |
| **Dorado Oscuro** | `#B8972A` | Pressed state del dorado |
| **Blanco Crema** | `#FAFBFC` | Texto principal sobre navy |
| **Gris 100** | `#E8ECF0` | Texto sobre fondos claros |
| **Gris 300** | `#A0AEC0` | Texto secundario |
| **Gris 500** | `#718096` | Placeholders, hints |

## 3.2 Colores Semánticos (Retornos)

### Positivo (Ganancia)
| Nombre | Hex | Uso |
|--------|-----|-----|
| **Success Verde** | `#10B981` | Números positivos, indicadores de ganancia |
| **Success Verde Light** | `#D1FAE5` | Fondos de badges positivos |
| **Success Verde Dark** | `#059669` | Pressed state |

### Negativo (Pérdida)
| Nombre | Hex | Uso |
|--------|-----|-----|
| **Danger Rojo** | `#EF4444` | Números negativos, indicadores de pérdida |
| **Danger Rojo Light** | `#FEE2E2` | Fondos de badges negativos |
| **Danger Rojo Dark** | `#DC2626` | Pressed state |

### Neutral
| Nombre | Hex | Uso |
|--------|-----|-----|
| **Neutral Gris** | `#6B7280` | Retornos 0%, sin cambio |
| **Neutral Gris Light** | `#F3F4F6` | Fondos neutrales |

## 3.3 Colores de Estado

| Estado | Color | Hex |
|--------|-------|-----|
| **Loading** | Navy + shimmer | `#1B263B` + overlay |
| **Error** | Rojo | `#EF4444` |
| **Error Light** | Rojo claro | `#FEE2E2` |
| **Success** | Verde | `#10B981` |
| **Warning** | Dorado | `#D4AF37` |
| **Info** | Azul | `#3B82F6` |

## 3.4 Aplicación de Color por Contexto

```
╔═══════════════════════════════════════════════════════════════╗
║  CONTEXTO                  │  FONDO         │  TEXTO           ║
╠═══════════════════════════════════════════════════════════════╣
║  App Background            │  #0D1B2A       │  #FAFBFC         ║
║  Card Principal            │  #1B263B       │  #FAFBFC         ║
║  Card Secundaria           │  #2D3E50       │  #FAFBFC         ║
║  Texto Secundario          │  -             │  #A0AEC0         ║
║  Retorno Positivo          │  #D1FAE5       │  #059669         ║
║  Retorno Negativo          │  #FEE2E2       │  #DC2626         ║
║  Badge Dorado              │  #F4E4BA       │  #B8972A         ║
║  Botón Primario            │  #D4AF37       │  #0D1B2A         ║
║  Botón Secundario          │  transparent   │  #D4AF37         ║
╚═══════════════════════════════════════════════════════════════╝
```

---

# 4. TIPOGRAFÍA

## 4.1 Sistema Tipográfico

**Familia Principal:** `Inter` (Google Fonts)
- Fallback: `-apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif`
- Monospace para números: `'JetBrains Mono', 'SF Mono', monospace`

**Familia Alternativa Premium:** `Plus Jakarta Sans` (para headers)
- Usar solo en títulos de sección y headers principales
- Nunca en body text

## 4.2 Escala Tipográfica

```
╔═══════════════╦═══════════════╦═══════════════════════════╗
║  Name         ║  Size/Weight ║  Uso                      ║
╠═══════════════╬═══════════════╬═══════════════════════════╣
║  Display       ║  32px / 700  ║  Valor total del portafolio║
║  H1            ║  28px / 700  ║  Títulos de pantalla       ║
║  H2            ║  24px / 600  ║  Títulos de sección        ║
║  H3            ║  20px / 600  ║  Subtítulos de sección     ║
║  H4            ║  18px / 600  ║  Nombres de activo (VTI)   ║
║  Body Large    ║  16px / 400  ║  Texto principal          ║
║  Body          ║  14px / 400  ║  Texto secundario         ║
║  Caption       ║  12px / 400  ║  Labels, timestamps        ║
║  Overline      ║  10px / 500  ║  BADGES, tags (UPPERCASE)  ║
╚═══════════════╩═══════════════╩═══════════════════════════╝
```

## 4.3 Números Financieros

**Para números grandes (valor total, retornos):**
```
Font:     JetBrains Mono / SF Mono
Size:     32px (Display), 24px (H2), 18px (Body)
Weight:   600 (semibold) para valor total
Letter:   -0.02em (ligeramente compacto)
```

**Reglas para números:**
- Siempre usar monospace para alineación en columnas
- Separador de miles: `.` (punto) para español latino
- Decimales: 2 dígitos siempre ($24,350.00)
- Signo negativo en rojo: -$1,240.00
- Signo positivo en verde: +$1,240.00

## 4.4 Tokens de Texto

```json
{
  "text_display": {
    "fontFamily": "Plus Jakarta Sans",
    "fontSize": "32px",
    "fontWeight": 700,
    "lineHeight": "40px",
    "letterSpacing": "-0.02em"
  },
  "text_h1": {
    "fontFamily": "Plus Jakarta Sans",
    "fontSize": "28px",
    "fontWeight": 700,
    "lineHeight": "36px"
  },
  "text_h2": {
    "fontFamily": "Inter",
    "fontSize": "24px",
    "fontWeight": 600,
    "lineHeight": "32px"
  },
  "text_h3": {
    "fontFamily": "Inter",
    "fontSize": "20px",
    "fontWeight": 600,
    "lineHeight": "28px"
  },
  "text_h4": {
    "fontFamily": "Inter",
    "fontSize": "18px",
    "fontWeight": 600,
    "lineHeight": "24px"
  },
  "text_body_lg": {
    "fontFamily": "Inter",
    "fontSize": "16px",
    "fontWeight": 400,
    "lineHeight": "24px"
  },
  "text_body": {
    "fontFamily": "Inter",
    "fontSize": "14px",
    "fontWeight": 400,
    "lineHeight": "20px"
  },
  "text_caption": {
    "fontFamily": "Inter",
    "fontSize": "12px",
    "fontWeight": 400,
    "lineHeight": "16px"
  },
  "text_overline": {
    "fontFamily": "Inter",
    "fontSize": "10px",
    "fontWeight": 500,
    "lineHeight": "12px",
    "letterSpacing": "0.08em",
    "textTransform": "uppercase"
  },
  "text_number_large": {
    "fontFamily": "JetBrains Mono, SF Mono",
    "fontSize": "32px",
    "fontWeight": 600,
    "lineHeight": "40px",
    "letterSpacing": "-0.02em"
  },
  "text_number": {
    "fontFamily": "JetBrains Mono, SF Mono",
    "fontSize": "16px",
    "fontWeight": 500,
    "lineHeight": "24px",
    "letterSpacing": "-0.01em"
  }
}
```

---

# 5. SISTEMA DE ESPACIADO Y GRID

## 5.1 Sistema de Espaciado (8pt Grid)

```
Base unit: 4px

xs:   4px   (0.25rem)
sm:   8px   (0.5rem)
md:   16px  (1rem)
lg:   24px  (1.5rem)
xl:   32px  (2rem)
2xl:  48px  (3rem)
3xl:  64px  (4rem)
```

## 5.2 Layout Grid

**Mobile (< 375px):**
```
Padding horizontal: 16px
Gutter: 12px
Columnas: 4
```

**Mobile Large (375-428px):**
```
Padding horizontal: 20px
Gutter: 16px
Columnas: 4
```

**Tablet (428-768px):**
```
Padding horizontal: 24px
Gutter: 20px
Columnas: 8
```

## 5.3 Safe Areas

```
iOS (con notch):    Safe top: 44px, Safe bottom: 34px
iOS (sin notch):    Safe top: 20px, Safe bottom: 34px
Android:            Safe top: 24px, Safe bottom: 16px
```

## 5.4 Dimensiones de Components

```
AppBar altura:          56px
Bottom Nav altura:      64px (iOS) / 56px (Android)
Card border radius:     16px
Button border radius:   12px
Input border radius:    12px
Chip border radius:      8px
Badge border radius:      6px
```

---

# 6. WIREFRAMES DETALLADOS POR PANTALLA

## 6.1 DashboardHome (Resumen Principal)

### Desktop/ Tablet Landscape (768px+)

```
┌────────────────────────────────────────────────────────────────────────┐
│  ☰           MI PORTAFOLIO                    👤 Juan Pérez ▼         │
├────────────────────────────────────────────────────────────────────────┤
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │   Valor Total del Portafolio                                    │  │
│  │   ┌────────────────────────────────────┐                        │  │
│  │   │                                    │   Este mes:           │  │
│  │   │    $24,350.00                      │   ┌─────────────┐      │  │
│  │   │                                    │   │ +$1,240.00  │      │  │
│  │   │    ▲ +5.3% (+$1,240.00)            │   │ +5.3%       │      │  │
│  │   │                                    │   └─────────────┘      │  │
│  │   └────────────────────────────────────┘                        │  │
│  │                                                                  │  │
│  │   [+1M]  [+3M]  [+6M]  [+1A]  [YTD]  [Todo]  ← Selector período │  │
│  │                                                                  │  │
│  │   📈 GRÁFICO DE LÍNEA (área)                                    │  │
│  │   ╭────────────────────────────────────────────────────╮        │  │
│  │   │                          ╱╲                         │        │  │
│  │   │                       ╱──╱  ╲                       │        │  │
│  │   │                    ╱──         ╲──╱╲                │        │  │
│  │   │                 ╱──               ╲╱  ╲             │        │  │
│  │   │─────────────────────────────────────────────│ $24.3k│        │  │
│  │   │  Ene      Feb      Mar      Abr      May     │       │        │  │
│  │   ╰────────────────────────────────────────────────────╯        │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  📊  MI PORTAFOLIO                    [Ver detalle  →]          │  │
│  │                                                                  │  │
│  │  ┌─────────────────────────────────────────────────────────────┐│  │
│  │  │                                                             ││  │
│  │  │   GRÁFICO DONUT               │  LISTA DE POSICIONES       ││  │
│  │  │                               │                            ││  │
│  │  │        ╭──────╮               │  ● VTI    60%  $14,610.00  ││  │
│  │  │      ╱        ╲              │  ● BND    30%  $7,305.00   ││  │
│  │  │     │   60%    │             │  ● VXUS  10%  $2,435.00   ││  │
│  │  │      ╲        ╱              │                            ││  │
│  │  │        ╰──────╯              │  +2 más...                ││  │
│  │  │                               │                            ││  │
│  │  └─────────────────────────────────────────────────────────────┘│  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  📋  RECOMENDACIONES DE TU COACH           [Ver todas  →]       │  │
│  │                                                                  │  │
│  │  ┌─────────────────────────────────────────────────────────────┐│  │
│  │  │  ⚠️  REBALANCEAR PORTAFOLIO                                 ││  │
│  │  │  Tu portafolio se desvió 5% de tu distribución objetivo.   ││  │
│  │  │  Te recomiendo vender 2% VTI y comprar 2% VXUS.          ││  │
│  │  │                                                              ││  │
│  │  │  Hace 1 semana │ Coach: Carlos M.                          ││  │
│  │  │  ┌─────────────┐  ┌─────────────┐                           ││  │
│  │  │  │ Ver detalle │  │ Marcar leída │                          ││  │
│  │  │  └─────────────┘  └─────────────┘                           ││  │
│  │  └─────────────────────────────────────────────────────────────┘│  │
│  │                                                                  │  │
│  │  ┌─────────────────────────────────────────────────────────────┐│  │
│  │  │  📌  REVISAR VXUS                                           ││  │
│  │  │  VXUS ha tenido un rendimiento inferior al esperado.       ││  │
│  │  │  ¿Debería mantenerse o considerarse un reemplazo?         ││  │
│  │  │                                                              ││  │
│  │  │  Hace 3 días  │ Coach: Carlos M.                           ││  │
│  │  │  ┌─────────────┐                                           ││  │
│  │  │  │ Ver detalle │                                           ││  │
│  │  │  └─────────────┘                                           ││  │
│  │  └─────────────────────────────────────────────────────────────┘│  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  📅  PRÓXIMA REVISIÓN                                           │  │
│  │                                                                  │  │
│  │  ┌─────────────────────────────────────────────────────────────┐│  │
│  │  │                                                              ││  │
│  │  │   📆  15 de Abril, 2026                                     ││  │
│  │  │   Revisión trimestral de portafolio                        ││  │
│  │  │                                                              ││  │
│  │  │   Tu coach: Carlos M.                                       ││  │
│  │  │                                                              ││  │
│  │  │   ┌─────────────────────────────────────┐                  ││  │
│  │  │   │     Agendar recordatorio            │                  ││  │
│  │  │   └─────────────────────────────────────┘                  ││  │
│  │  │                                                              ││  │
│  │  └─────────────────────────────────────────────────────────────┘│  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
├────────────────────────────────────────────────────────────────────────┤
│  🏠 Inicio   │   📊 Planes   │   👤 Perfiles   │   💬 Contacto        │
└────────────────────────────────────────────────────────────────────────┘
```

### Mobile Portrait (375px - iPhone standard)

```
┌─────────────────────────┐
│ ☰   MI PORTAFOLIO    👤 │  ← AppBar: 56px altura
├─────────────────────────┤
│                         │
│  ┌───────────────────┐  │
│  │                    │  │
│  │  Valor Total       │  │
│  │  $24,350.00        │  │
│  │                    │  │
│  │  ▲ +$1,240 (5.3%)  │  │  ← Badge verde
│  │  Este mes          │  │
│  │                    │  │
│  └───────────────────┘  │
│                         │
│  Selector:              │
│  [+1M][+3M][+6M][+1A]   │  ← Scroll horizontal
│  [YTD][Todo]            │
│                         │
│  ┌───────────────────┐  │
│  │  📈 GRÁFICO        │  │
│  │                    │  │
│  │   ╱╲              │  │
│  │  ╱  ╲             │  │
│  │ ╱    ╲___         │  │
│  │╱          ╲___    │  │
│  │───────────────────│  │
│  │ Ene  Feb  Mar  Abr│  │
│  └───────────────────┘  │
│                         │
│  ── Mi Portafolio ──    │  ← Separador con título
│                         │
│  ┌───────────────────┐  │
│  │ ● VTI   60% $14,610│  │
│  ├───────────────────┤  │
│  │ ● BND   30%  $7,305│  │
│  ├───────────────────┤  │
│  │ ● VXUS  10%  $2,435│  │
│  └───────────────────┘  │
│                         │
│  [Ver distribución  →]   │  ← CTA secundario
│                         │
│  ── Recomendaciones ──  │
│                         │
│  ┌───────────────────┐  │
│  │ ⚠️ Rebalancear     │  │
│  │ Tu portafolio se  │  │
│  │ desvió 5%...      │  │
│  │                    │  │
│  │ Hace 1s │ Carlos   │  │
│  │ [Ver detalle]     │  │
│  └───────────────────┘  │
│                         │
│  ┌───────────────────┐  │
│  │ 📌 Revisar VXUS   │  │
│  │ VXUS ha tenido... │  │
│  │                    │  │
│  │ Hace 3d │ Carlos   │  │
│  │ [Ver detalle]     │  │
│  └───────────────────┘  │
│                         │
│  ── Próxima Revisión ──│
│                         │
│  ┌───────────────────┐  │
│  │  📅  15 de Abril  │  │
│  │  Revisión trim... │  │
│  │                    │  │
│  │ [Recordarme]       │  │
│  └───────────────────┘  │
│                         │
├─────────────────────────┤
│ 🏠  │ 📊 │ 👤 │ 💬    │  ← Bottom Nav: 64px (iOS)
└─────────────────────────┘
```

### Mobile Small (320px - iPhone SE)

```
┌─────────────────────────┐
│ ☰  MI PORTAFOLIO    👤  │  ← AppBar compacta
├─────────────────────────┤
│                         │
│  ┌───────────────────┐  │
│  │  Valor Total      │  │
│  │  $24,350.00       │  │  ← Font size reducido
│  │  +$1,240 (+5.3%)  │  │  ← En una línea
│  │  Este mes         │  │
│  └───────────────────┘  │
│                         │
│  [1M][3M][6M][1A][YTD]  │  ← Solo esenciales
│                         │
│  ┌───────────────────┐  │
│  │  GRÁFICO (hide)  │  │  ← OCULTO en 320px
│  │  (tap para ver)   │  │
│  └───────────────────┘  │
│                         │
│  ── Portafolio ──       │  ← Título acortado
│                         │
│  VTI   60%  $14,610     │  ← Lista simple
│  BND   30%  $7,305      │     sin card
│  VXUS  10%  $2,435      │
│  +2 más...              │
│                         │
│  ── Recomendaciones ── │
│                         │
│  ┌───────────────────┐  │
│  │ ⚠️ Rebalancear    │  │
│  │ Hace 1s           │  │  ← Solo 1 visible
│  │ [Ver →]           │  │
│  └───────────────────┘  │
│                         │
│  ── Revisión ──        │
│                         │
│  📅 15 de Abril         │  ← Inline, no card
│                         │
├─────────────────────────┤
│ 🏠  │ 📊 │ 👤 │ 💬    │
└─────────────────────────┘
```

## 6.2 PositionDetail (Detalle de Posición)

### Bottom Sheet (mobile)

```
┌─────────────────────────┐
│ ━━━  (drag handle)      │  ← 40px desde top
├─────────────────────────┤
│                         │
│  ── Detalle ──          │  ← Título del sheet
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │
│  │  VTI (Vanguard Total Stock Market)    │  │
│  │                                       │  │
│  │  ╭─────────────────────────────────╮  │  │
│  │  │                                 │  │  │
│  │  │        [LOGO/Ícono ETF]         │  │  │
│  │  │                                 │  │  │
│  │  ╰─────────────────────────────────╯  │  │
│  │                                       │  │
│  │  Valor actual                        │  │
│  │  ┌─────────────────────────────────┐  │  │
│  │  │  $14,610.00                     │  │  │
│  │  └─────────────────────────────────┘  │  │
│  │                                       │  │
│  │  ┌─────────────┐  ┌─────────────┐    │  │
│  │  │ Ganancia    │  │ Retorno %   │    │  │
│  │  │ +$1,240.00  │  │ +5.3%       │    │  │
│  │  │ Verde       │  │ Verde       │    │  │
│  │  └─────────────┘  └─────────────┘    │  │
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ── Historial ──         │  ← Sección scrolleable
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │
│  │  [GRÁFICO DE LÍNEA]                  │  │
│  │  Últimos 12 meses                     │  │
│  │                                       │  │
│  │  ╱╲                                   │  │
│  │ ╱  ╲___╱╲                            │  │
│  │╱         ╲                            │  │
│  │───────────────────────────────────────│  │
│  │                                         │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ── Transacciones ──                       │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │ 📥 Compra          Mar 15, 2026       │  │
│  │ 10 acciones @ $232.50                │  │
│  │ +$2,325.00                            │  │
│  ├───────────────────────────────────────┤  │
│  │ 📥 Compra          Feb 10, 2026       │  │
│  │ 8 acciones @ $228.00                 │  │
│  │ +$1,824.00                            │  │
│  ├───────────────────────────────────────┤  │
│  │ 📤 Venta           Ene 5, 2026        │  │
│  │ 5 acciones @ $220.00                 │  │
│  │ -$1,100.00                            │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │
│  │  Información del activo               │  │
│  │  Categoría: Acciones EE.UU.           │  │
│  │ TER: 0.03%                            │  │
│  │ Dividen yield: 1.4%                  │  │
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │
│  │     [Preguntar a mi coach]            │  │
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
└─────────────────────────┘
```

### Expanded State (tap en gráfico)

```
┌────────────────────────────────────────────────────────────────────────┐
│                                                                        │
│  VTI — Últimos 12 meses                                                │
│                                                                        │
│  ╭──────────────────────────────────────────────────────────────────╮  │
│  │                                                                   │  │
│  │                                                           $14.6k │  │
│  │                                              ╱╲                 │  │
│  │                                           ╱───╲                │  │
│  │                                        ╱──      ╲──╱╲          │  │
│  │                                    ╱──            ╲╱  ╲        │  │
│  │                                ╱──                   ╲         │  │
│  │                            ╱──                        ╲       │  │
│  │                        ╱──                             ╲──    │  │
│  │                    ╱──                                   ╲    │  │
│  │               ╱───                                          │  │
│  │──────────────┴────────────────────────────────────────────────│  │
│  │  Ene  Feb  Mar  Abr  May  Jun  Jul  Ago  Sep  Oct  Nov  Dic   │  │
│  │                                                                   │  │
│  ╰──────────────────────────────────────────────────────────────────╯  │
│                                                                        │
│  Valor min: $12,100 (Feb)     Valor max: $14,850 (Dic)                │
│                                                                        │
│  ── Selector de período ──                                              │
│  [1M] [3M] [6M] [1A] [YTD] [Todo]                                      │
│                                                                        │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │                                                                  │   │
│  │  Resumen del período seleccionado                               │   │
│  │                                                                  │   │
│  │  Valor inicial:  $13,200.00                                    │   │
│  │  Valor final:    $14,610.00                                    │   │
│  │  Ganancia:       +$1,410.00 (+10.7%)                           │   │
│  │                                                                  │   │
│  │  Mejor mes:      Marzo (+4.2%)                                  │   │
│  │  Peor mes:       Febrero (-2.1%)                               │   │
│  │                                                                  │   │
│  │  ── Contribución ──                                            │   │
│  │  Aportaciones:  +$2,325.00                                     │   │
│  │  Ganancia inversion: +$1,240.00                               │   │
│  │                                                                  │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                        │
│                              [Cerrar]                                   │
│                                                                        │
└────────────────────────────────────────────────────────────────────────┘
```

## 6.3 RecommendationDetail (Detalle de Recomendación)

### Bottom Sheet

```
┌─────────────────────────┐
│ ━━━                     │
├─────────────────────────┤
│                         │
│  ── Recomendación ──   │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │  ⚠️  REBALANCEAR PORTAFOLIO            │  │
│  │                                       │  │
│  │  Estado: [Pendiente]                  │  │  ← Badge
│  │                                       │  │
│  │  Tu portafolio se ha desviado de tu   │  │
│  │  distribución objetivo.              │  │
│  │                                       │  │
│  │  ══════════════════════════════════   │  │
│  │                                       │  │
│  │  Distribución Actual                 │  │
│  │  ┌───────────────────────────────┐   │  │
│  │  │ VTI   62%  ████████████████   │   │  │
│  │  │ BND   28%  ████████████       │   │  │
│  │  │ VXUS  10%  ██████             │   │  │
│  │  └───────────────────────────────┘   │  │
│  │                                       │  │
│  │  Distribución Objetivo               │  │
│  │  ┌───────────────────────────────┐   │  │
│  │  │ VTI   60%  ██████████████     │   │  │
│  │  │ BND   30%  █████████████      │   │  │
│  │  │ VXUS  10%  ████████████       │   │  │
│  │  └───────────────────────────────┘   │  │
│  │                                       │  │
│  │  ══════════════════════════════════   │  │
│  │                                       │  │
│  │  Acción recomendada                  │  │
│  │  ┌───────────────────────────────┐   │  │
│  │  │                               │   │  │
│  │  │  📤 Vender $500 de VTI       │   │  │
│  │  │  📥 Comprar $500 de BND       │   │  │
│  │  │                               │   │  │
│  │  └───────────────────────────────┘   │  │
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ── Mensaje del Coach ──                     │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │
│  │  "Hola Juan, noto que el buen          │  │
│  │  rendimiento de VTI ha hecho que      │  │
│  │  tu portafolio se desvíe. Te          │  │
│  │  recomiendo rebalancear para          │  │
│  │  mantener tu perfil de riesgo."        │  │
│  │                                       │  │
│  │  ── Carlos M. · Hace 1 semana ──     │  │
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ── Acciones ──                            │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │
│  │  [Entendido, lo haré]                 │  │  ← Primary CTA
│  │                                       │  │
│  │  [Lo haré más tarde]                  │  │  ← Secondary
│  │                                       │  │
│  │  [Tengo dudas, hablar con coach]      │  │  ← Tertiary
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
└─────────────────────────┘
```

## 6.4 PortfolioDistribution (Distribución del Portafolio)

### Full Screen View

```
┌────────────────────────────────────────────────────────────────────────┐
│  ←  Mi Portafolio                                                     │
├────────────────────────────────────────────────────────────────────────┤
│                                                                        │
│  ── Distribución ──                                                   │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │                    GRÁFICO DONUT INTERACTIVO                     │  │
│  │                                                                  │  │
│  │                          ╭────────╮                               │  │
│  │                        ╱            ╲                             │  │
│  │                      ╱      60%      ╲                           │  │
│  │                     │    ┌─────┐      │                          │  │
│  │                     │    │ VTI │      │                          │  │
│  │                      ╲   └─────┘      ╱                          │  │
│  │                        ╲            ╱                            │  │
│  │                          ╰────────╯                               │  │
│  │                                                                  │  │
│  │              VTI     60%     $14,610.00     ████████████████    │  │
│  │              BND     30%     $7,305.00      ██████████████     │  │
│  │              VXUS    10%     $2,435.00      ██████             │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ── Por Categoría ──                                                   │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │  ACCIONES EE.UU.                                                │  │
│  │  ┌────────────────────────────────────────────────────────────┐ │  │
│  │  │ VTI  ████████████████████████████████████████████  60%    │ │  │
│  │  └────────────────────────────────────────────────────────────┘ │  │
│  │  Total: $14,610.00                                             │  │
│  │                                                                  │  │
│  │  BONOS EE.UU.                                                  │  │
│  │  ┌────────────────────────────────────────────────────────────┐ │  │
│  │  │ BND  ████████████████████████████  30%                    │ │  │
│  │  └────────────────────────────────────────────────────────────┘ │  │
│  │  Total: $7,305.00                                              │  │
│  │                                                                  │  │
│  │  ACCIONES INTERNACIONALES                                      │  │
│  │  ┌────────────────────────────────────────────────────────────┐ │  │
│  │  │ VXUS  ████████████████  10%                               │ │  │
│  │  └────────────────────────────────────────────────────────────┘ │  │
│  │  Total: $2,435.00                                              │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ── Asignación Objetivo vs Actual ──                                  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │  ┌─────────────────────────────────────────────────────────────┐│  │
│  │  │  │  VTI    │  BND    │  VXUS  │  Efectivo  │               ││  │
│  │  ├─────────────────────────────────────────────────────────────┤│  │
│  │  │  │ 60%    │  30%    │  10%  │   -        │  Objetivo      ││  │
│  │  │  │ 62%    │  28%    │  10%  │   -        │  Actual        ││  │
│  │  │  │ +2%    │  -2%    │   -   │   $0        │  Desviación   ││  │
│  │  └─────────────────────────────────────────────────────────────┘│  │
│  │                                                                  │  │
│  │  ⚠️  Las desviaciones menores al 2% son normales               │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │        [Hablar con mi coach sobre rebalanceo]                   │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
└────────────────────────────────────────────────────────────────────────┘
```

## 6.5 RecommendationsList (Historial de Recomendaciones)

### Screen

```
┌────────────────────────────────────────────────────────────────────────┐
│  ←  Recomendaciones                                       [Filtro ▼] │
├────────────────────────────────────────────────────────────────────────┤
│                                                                        │
│  ── Pendientes (2) ──                                                  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ⚠️  Rebalancear portafolio                    [Pendiente]       │  │
│  │                                                                  │  │
│  │  Tu portafolio se ha desviado 5% de tu distribución objetivo.  │  │
│  │                                                                  │  │
│  │  Hace 1 semana · Coach: Carlos M.                               │  │
│  │                                                                  │  │
│  │                                              [Ver detalle  →]   │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  📌  Revisar VXUS                               [Pendiente]     │  │
│  │                                                                  │  │
│  │  VXUS ha tenido un rendimiento inferior al esperado. ¿Debería  │  │
│  │  mantenerse o considerarse un reemplazo?                        │  │
│  │                                                                  │  │
│  │  Hace 3 días · Coach: Carlos M.                                 │  │
│  │                                                                  │  │
│  │                                              [Ver detalle  →]   │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ── Completadas (5) ──                                                 │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ✅  Aumentar aportación mensual                [Completada]    │  │
│  │                                                                  │  │
│  │  Te recomiendo aumentar tu aportación de $500 a $750...       │  │
│  │                                                                  │  │
│  │  Hace 2 semanas · Coach: Carlos M.                             │  │
│  │                                                                  │  │
│  │                                              [Ver detalle  →]   │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ✅  Invertir dividendo VTI                       [Completada]   │  │
│  │                                                                  │  │
│  │ 四月分红已到账，建议再投资...                                     │  │
│  │                                                                  │  │
│  │  Hace 1 mes · Coach: Carlos M.                                 │  │
│  │                                                                  │  │
│  │                                              [Ver detalle  →]   │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ✅  Revisar allocation de emergencia             [Completada]  │  │
│  │                                                                  │  │
│  │  Antes de continuar invirtiendo, asegurémonos de que...        │  │
│  │                                                                  │  │
│  │  Hace 2 meses · Coach: Carlos M.                               │  │
│  │                                                                  │  │
│  │                                              [Ver detalle  →]   │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ── Vista Mes ──                                                       │
│                                                                        │
│  MARZO 2026                                                            │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ✅  Aumentar aportación mensual                                │  │
│  │  Mar 15 · Completada                                            │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  FEBRERO 2026                                                          │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ✅  Invertir dividendo VTI                                     │  │
│  │  Feb 20 · Completada                                            │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ENERO 2026                                                            │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ✅  Revisar allocation de emergencia                           │  │
│  │  Ene 10 · Completada                                             │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
└────────────────────────────────────────────────────────────────────────┘
```

## 6.6 UpcomingReview (Próxima Revisión)

### Screen

```
┌────────────────────────────────────────────────────────────────────────┐
│  ←  Próxima Revisión                                                  │
├────────────────────────────────────────────────────────────────────────┤
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │                        ╭──────────────────╮                       │  │
│  │                        │                  │                       │  │
│  │                        │     📅          │                       │  │
│  │                        │                  │                       │  │
│  │                        ╰──────────────────╯                       │  │
│  │                                                                  │  │
│  │                      15 de Abril, 2026                            │  │
│  │                      Revisión Trimestral                        │  │
│  │                                                                  │  │
│  │                      ┌─────────────────────────────────────┐    │  │
│  │                      │                                     │    │  │
│  │                      │     Tu coach: Carlos M.             │    │  │
│  │                      │     Duración: ~30 min               │    │  │
│  │                      │                                     │    │  │
│  │                      │     [Videollamada] [Llamada]        │    │  │
│  │                      │                                     │    │  │
│  │                      └─────────────────────────────────────┘    │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ── Agenda ──                                                          │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  ✓  Revisar rendimiento Q1                                       │  │
│  │  ─────────────────────────────────────────────────────────────── │  │
│  │  Revisar el desempeño de tu portafolio en el primer trimestre   │  │
│  │  del año.                                                        │  │
│  ├──────────────────────────────────────────────────────────────────┤  │
│  │  ○  Analizar desviación del portafolio                         │  │
│  │  ─────────────────────────────────────────────────────────────── │  │
│  │  Verificar si tu asignación de activos sigue tu perfil...      │  │
│  ├──────────────────────────────────────────────────────────────────┤  │
│  │  ○  Proyectar contribuciones Q2                                  │  │
│  │  ─────────────────────────────────────────────────────────────── │  │
│  │  Planificar las aportaciones para los próximos 3 meses...      │  │
│  ├──────────────────────────────────────────────────────────────────┤  │
│  │  ○  Responder preguntas                                         │  │
│  │  ─────────────────────────────────────────────────────────────── │  │
│  │  Espacio abierto para cualquier duda sobre inversiones...        │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ── Preparación ──                                                     │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │  Para aprovechar al máximo tu revisión, te recomiendo:         │  │
│  │                                                                  │  │
│  │  📋  Revisar tus gastos del último mes                         │  │
│  │  💰  Tener claro cuánto puedes aportar en Q2                   │  │
│  │  ❓  Preparar preguntas sobre el mercado                        │  │
│  │                                                                  │  │
│  │  [Agregar recordatorio al calendario]                         │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│  ── Historial de Revisiones ──                                         │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │  📅  Revisión Trimestral - Enero 2026                           │  │
│  │  ✓ Completada · Carlos M.                                       │  │
│  │  [Ver resumen →]                                                │  │
│  ├──────────────────────────────────────────────────────────────────┤  │
│  │  📅  Revisión Trimestral - Octubre 2025                        │  │
│  │  ✓ Completada · Carlos M.                                       │  │
│  │  [Ver resumen →]                                                │  │
│  ├──────────────────────────────────────────────────────────────────┤  │
│  │  📅  Revisión Inicial - Julio 2025                              │  │
│  │  ✓ Completada · Carlos M.                                       │  │
│  │  [Ver resumen →]                                                │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
└────────────────────────────────────────────────────────────────────────┘
```

## 6.7 EmptyState (Cliente Nuevo sin Datos)

```
┌────────────────────────────────────────────────────────────────────────┐
│                                                                        │
│                         ╭──────────────────╮                             │
│                         │                  │                             │
│                         │     📊          │                             │
│                         │                  │                             │
│                         │   [ilustración] │                             │
│                         │                  │                             │
│                         ╰──────────────────╯                             │
│                                                                        │
│                    ¡Bienvenido a tu Dashboard!                          │
│                                                                        │
│    Aún no tienes un portafolio registrado. Una vez que tu coach        │
│    configure tu portafolio, podrás ver aquí tu valor total,           │
│    rendimiento y las recomendaciones personalizadas.                   │
│                                                                        │
│    ┌──────────────────────────────────────────────────────────────────┐│
│    │                                                                  ││
│    │     ¿Tienes preguntas? Contacta a tu coach                      ││
│    │                                                                  ││
│    │     [Ir a Contacto]                                             ││
│    │                                                                  ││
│    └──────────────────────────────────────────────────────────────────┘│
│                                                                        │
│                                                                        │
│  ── Próximos Pasos ──                                                  │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │                                                                  │  │
│  │  1️⃣  Completa tu perfil de riesgo                               │  │
│  │      [Ir a Perfiles →]                                           │  │
│  │                                                                  │  │
│  ├──────────────────────────────────────────────────────────────────┤  │
│  │                                                                  │  │
│  │  2️⃣  Conoce a tu coach                                           │  │
│  │      Tu coach: Carlos M. está listo para ayudarte                │  │
│  │      [Enviar mensaje]                                            │  │
│  │                                                                  │  │
│  ├──────────────────────────────────────────────────────────────────┤  │
│  │                                                                  │  │
│  │  3️⃣  Aprende sobre inversión                                     │  │
│  │      Accede a recursos educativos en VERTIX                     │  │
│  │      [Ver recursos →]                                            │  │
│  │                                                                  │  │
│  └──────────────────────────────────────────────────────────────────┘  │
│                                                                        │
└────────────────────────────────────────────────────────────────────────┘
```

## 6.8 LoadingState (Skeleton)

```
┌────────────────────────────────────────────────────────────────────────┐
│  ☰   MI PORTAFOLIO                                                 👤│
├────────────────────────────────────────────────────────────────────────┤
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │  ← Skeleton
│  │  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  │                                       │  │
│  │  ▓▓▓▓▓▓▓▓▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │  ← Shimmer animation
│  │  ▓▓▓▓▓▓▓▓▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │                                       │  │
│  │  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │  ← Shimmer
│  │                                       │  │
│  │  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  │                                       │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ── Mi Portafolio ──                        │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │  ▓▓▓▓▓▓  ▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  ├───────────────────────────────────────┤  │
│  │  ▓▓▓▓▓▓  ▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  ├───────────────────────────────────────┤  │
│  │  ▓▓▓▓▓▓  ▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  └───────────────────────────────────────┘  │
│                         │
│  ── Recomendaciones ──                      │
│                         │
│  ┌───────────────────────────────────────┐  │
│  │  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  │  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  │                                       │  │
│  │  ▓▓▓▓▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  │
│  └───────────────────────────────────────┘  │
│                         │
└────────────────────────────────────────────────────────────────────────┘
```

## 6.9 ErrorState

```
┌────────────────────────────────────────────────────────────────────────┐
│  ☰   MI PORTAFOLIO                                                 👤│
├────────────────────────────────────────────────────────────────────────┤
│                                                                        │
│                         ╭──────────────────╮                             │
│                         │                  │                             │
│                         │     ⚠️          │                             │
│                         │                  │                             │
│                         │   [ilustración] │                             │
│                         │                  │                             │
│                         ╰──────────────────╯                             │
│                                                                        │
│                    No pudimos cargar tu portafolio                      │
│                                                                        │
│    Estamos teniendo problemas para conectar con nuestros servidores.   │
│    Por favor intenta de nuevo en unos minutos.                          │
│                                                                        │
│    ┌────────────────────────────────────────────────────────────────┐  │
│    │                                                                │  │
│    │           🔄  Reintentar                                        │  │
│    │                                                                │  │
│    └────────────────────────────────────────────────────────────────┘  │
│                                                                        │
│                                                                        │
│    ── ¿Sigues teniendo problemas? ──                                  │
│                                                                        │
│    💬 Chatea con soporte                                               │
│    📧 Escribe a soporte@vertix.com                                     │
│                                                                        │
│    ── Detalle técnico (solo visible en debug) ──                       │
│    Error: ECONNREFUSED @ portfolio-service.getSummary                  │
│                                                                        │
└────────────────────────────────────────────────────────────────────────┘
```

---

# 7. DESIGN SYSTEM DE COMPONENTES

## 7.1 PortfolioCard

**Propósito:** Mostrar el valor total del portafolio con retorno

### Variantes

#### Variante A: Valor Total con Retorno Positivo
```
┌─────────────────────────────────────┐
│                                     │
│  Valor Total                        │  ← Caption, gris
│  $24,350.00                         │  ← Display, blanco
│                                     │
│  ┌─────────────────────────────┐   │
│  │  ▲  +$1,240.00 (+5.3%)      │   │  ← Badge verde
│  │  Este mes                   │   │
│  └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

#### Variante B: Valor Total con Retorno Negativo
```
┌─────────────────────────────────────┐
│                                     │
│  Valor Total                        │
│  $24,350.00                         │
│                                     │
│  ┌─────────────────────────────┐   │
│  │  ▼  -$1,240.00 (-5.3%)      │   │  ← Badge rojo
│  │  Este mes                   │   │
│  └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

#### Variante C: Compacta (320px)
```
┌─────────────────────────────────────┐
│  Valor Total          $24,350.00   │
│  +$1,240 (+5.3%)                  │  ← Todo en una línea
└─────────────────────────────────────┘
```

### Especificaciones

| Atributo | Valor |
|----------|-------|
| Background | `#1B263B` |
| Border radius | 16px |
| Padding | 20px |
| Shadow | `0 4px 12px rgba(0,0,0,0.3)` |
| Margin bottom | 16px |

### Animación de Entrada
- Fade in: 0→1, 300ms, ease-out
- Slide up: 20px→0, 300ms, ease-out
- Stagger: 100ms entre elementos

---

## 7.2 PositionTile

**Propósito:** Mostrar cada posición/activo en el portafolio

### Variantes

#### Lista Normal
```
┌─────────────────────────────────────┐
│                                     │
│  ● VTI          60%      $14,610.00 │
│  Acciones EE.UU.                    │
│                                     │
│  ▲ +$1,240.00 (+5.3%) este mes     │
│                                     │
└─────────────────────────────────────┘
```

#### Lista Compacta (320px)
```
│  VTI   60%   $14,610   +5.3% │
```

#### Lista Expandible
```
┌─────────────────────────────────────┐
│  ▶ VTI          60%      $14,610.00 │  ← Tap abre detalles
├─────────────────────────────────────┤
│  │                                     │
│  │  ● BND          30%      $7,305.00 │
│  │  Bonos EE.UU.                    │
│  │  ▲ +$240.00 (+3.4%) este mes     │
│  │                                     │
│  ├───────────────────────────────────┤
│  │                                     │
│  │  ● VXUS        10%      $2,435.00 │
│  │  Acciones Int.                    │
│  │  ▼ -$50.00 (-2.1%) este mes       │
│  │                                     │
└─────────────────────────────────────┘
```

### Especificaciones

| Atributo | Valor |
|----------|-------|
| Background | `#2D3E50` |
| Border radius | 12px |
| Padding | 16px |
| Margin entre items | 8px |
| Indicador color | 8px círculo |
| Tap area | Todo el tile |

### Estados

| Estado | Visual |
|--------|--------|
| Default | Background `#2D3E50` |
| Hover/Focus | Background `#3D4E60`, borde `#D4AF37` |
| Pressed | Background `#1D2E40`, scale 0.98 |
| Loading | Skeleton shimmer |

---

## 7.3 RecommendationCard

**Propósito:** Mostrar recomendación del coach

### Estructura
```
┌─────────────────────────────────────┐
│  [Ícono]  [Título]        [Badge]  │  ← Header
│                                     │
│  [Descripción breve]               │  ← Body (max 2 líneas)
│                                     │
│  [Timestamp] · [Coach]             │  ← Footer
│                                     │
│  [CTA Button]                       │  ← Acción principal
│                                     │
└─────────────────────────────────────┘
```

### Tipos de Recomendación

| Tipo | Ícono | Color | Prioridad |
|------|-------|-------|-----------|
| Rebalancear | ⚠️ | Warning dorado | Alta |
| Revisar | 📌 | Info azul | Media |
| Invertir dividendo | 💰 | Success verde | Normal |
| Educacional | 📚 | Neutral gris | Baja |
| Recordatorio | 🔔 | Accent azul | Normal |

### Badges de Estado

```
┌─────────────┐
│ Pendiente   │  ← Fondo dorado claro, texto dorado
└─────────────┘

┌─────────────┐
│ Completada  │  ← Fondo verde claro, texto verde
└─────────────┘

┌─────────────┐
│ En progreso │  ← Fondo azul claro, texto azul
└─────────────┘

┌─────────────┐
│ Descartada  │  ← Fondo gris claro, texto gris
└─────────────┘
```

### Especificaciones

| Atributo | Valor |
|----------|-------|
| Background | `#1B263B` |
| Border radius | 16px |
| Padding | 16px |
| Margin entre cards | 12px |
| Borde izquierdo (urgencia) | 4px sólido según tipo |

---

## 7.4 ChartWidget

**Propósito:** Visualización del desempeño del portafolio

### Tipos de Gráfico

#### 1. Gráfico de Línea (Principal)
- Línea con gradiente hacia abajo (área)
- Color de línea: Dorado `#D4AF37`
- Gradiente: Degradado de dorado 20% opacity → 0%
- Grosor de línea: 2px
- Puntos en data points: 6px círculo
- Animación de entrada: Draw line de izquierda a derecha, 800ms

```
    ╱╲
   ╱  ╲___
  ╱      ╲___
╱          ╲___
───────────────────
```

#### 2. Gráfico Donut
- Grosor del anillo: 24px
- Color por segmento: según categoría
- Centro: Muestra valor total o % seleccionado
- Animación de entrada: Draw circle, 600ms
- Interacción: Tap en segmento lo resalta

```
     ╭─────╮
   ╱         ╲
  │   60%    │
   ╲         ╱
     ╰─────╯
```

#### 3. Gráfico de Barras
- Barras verticales
- Color: Dorado `#D4AF37`
- Barras positivas: Verde `#10B981`
- Barras negativas: Rojo `#EF4444`
- Border radius top: 4px
- Animación: Barras crecen de abajo hacia arriba, staggered 50ms

```
  │   │
  │ █ │
  │ █ │
──┴─█─┴────
```

### Selector de Período

```
┌─────────────────────────────────┐
│                                 │
│  [+1M] [+3M] [+6M] [+1A] [YTD]  │  ← Pills seleccionables
│                                 │
└─────────────────────────────────┘
```

| Estado | Visual |
|--------|--------|
| Selected | Background dorado, texto navy |
| Unselected | Background transparente, texto gris |
| Hover | Background navy ligero |

---

## 7.5 DateBadge

**Propósito:** Mostrar fechas y tiempos relativos

### Variantes

#### Timestamp Relativo
```
Hace 3 días       │  Hace 1 semana      │  Hace 1 mes
```
- Font: Caption, gris `#A0AEC0`

#### Fecha Específica
```
┌─────────────────┐
│  📅 15 de Abril │  ← Con ícono
└─────────────────┘
```
- Font: Body, blanco
- Background: `#2D3E50`
- Border radius: 8px
- Padding: 8px 12px

#### Próxima Revisión
```
┌─────────────────────────────────────┐
│                                     │
│  📅  15 de Abril, 2026             │
│  Revisión trimestral               │
│                                     │
│  Tu coach: Carlos M.                │
│                                     │
└─────────────────────────────────────┘
```
- Card con borde dorado sutil

### Especificaciones

| Variante | Font | Color | Background |
|----------|------|-------|------------|
| Relativo | Caption | `#A0AEC0` | transparent |
| Fecha | Body | `#FAFBFC` | `#2D3E50` |
| Revisión | Body | `#FAFBFC` | `#1B263B` |

---

## 7.6 EmptyState

**Propósito:** Estado cuando no hay datos

### Estructura
```
┌─────────────────────────────────────┐
│                                     │
│           [ILUSTRACIÓN]             │
│              120x120px              │
│                                     │
│         [TÍTULO PRINCIPAL]         │
│         max 24px, semibold          │
│                                     │
│       [DESCRIPCIÓN]                 │
│       max 14px, body               │
│       centered, max 3 líneas       │
│                                     │
│        [BOTÓN CTA]                   │
│                                     │
└─────────────────────────────────────┘
```

### Empty States por Contexto

| Contexto | Ilustración | Título | Descripción | CTA |
|----------|-------------|--------|-------------|-----|
| Sin portafolio | 📊 | ¡Bienvenido a tu Dashboard! | Aún no tienes un portafolio registrado... | Contactar a mi coach |
| Sin recomendaciones | 📋 | Sin recomendaciones pendientes | Tu coach aún no ha enviado recomendaciones | - |
| Sin transacciones | 💳 | Sin transacciones este mes | No hay movimientos en tu portafolio | - |
| Sin revisiones | 📅 | Sin revisiones programadas | Agenda tu primera revisión con tu coach | Agendar revisión |

---

## 7.7 ActionButton

**Propósito:** CTAs y acciones

### Variantes

#### Primary
```
┌─────────────────────────────────────┐
│                                     │
│     [Entendido, lo haré]             │  ← Fondo dorado, texto navy
│                                     │
└─────────────────────────────────────┘
```
- Background: `#D4AF37`
- Text: `#0D1B2A`
- Height: 48px
- Border radius: 12px
- Font: Body, semibold

#### Secondary
```
┌─────────────────────────────────────┐
│                                     │
│     [Ver detalle  →]                │  ← Borde dorado, texto dorado
│                                     │
└─────────────────────────────────────┘
```
- Background: transparent
- Border: 1px `#D4AF37`
- Text: `#D4AF37`
- Height: 40px
- Border radius: 12px
- Font: Body

#### Tertiary
```
     [Tengo dudas, hablar con coach]
          ← Texto con underline
```
- Background: transparent
- Text: `#A0AEC0`
- Text decoration: underline
- Font: Caption

### Estados

| Estado | Primary | Secondary |
|--------|---------|-----------|
| Default | `#D4AF37` bg | transparent + `#D4AF37` border |
| Hover | `#E5C349` bg | `#D4AF37` bg, 10% opacity |
| Pressed | `#B8972A` bg | `#B8972A` bg, 10% opacity |
| Disabled | 50% opacity | 50% opacity |

---

# 8. SISTEMA DE ANIMACIONES

## 8.1 Principios de Animación

| Principio | Valor |
|-----------|-------|
| **Duración corta** | 150-400ms máximo |
| **Easing natural** | ease-out para entrada, ease-in para salida |
| **Significativa** | Cada animación comunica algo |
| **No blocking** | Nunca bloquear al usuario con animaciones |

## 8.2 Duraciones

```
┌────────────────────────────────────┬──────────┐
│  Tipo de animación                │  Duración│
├────────────────────────────────────┼──────────┤
│  Micro-interacción (tap)          │  100-150ms│
│  Elemento pequeño aparece          │  200ms    │
│  Page transition (push)           │  300ms    │
│  Modal/Bottom sheet abre          │  350ms    │
│  Skeleton shimmer loop            │  1500ms   │
│  Pull to refresh                  │  500ms    │
│  Número cambia (counting)          │  400ms    │
│  Chart draw                       │  800ms    │
└────────────────────────────────────┴──────────┘
```

## 8.3 Animaciones Específicas

### Pull to Refresh
```
1. Usuario hace pull down (threshold: 80px)
2. Mostrar indicador circular en AppBar
   ┌─────────┐
   │  ↻      │  ← Rotando
   └─────────┘
3. Spinner rotando mientras carga
4. Una vez datos llegan:
   - Spinner se convierte en ✓ (verde)
   - 300ms
   - Desaparece con bounce up
5. Contenido se actualiza con fade
```

### Animación de Números (Counting)
```
Valor anterior: $24,000.00
Valor nuevo:    $24,350.00

1. Número "old" hace fade out: 0→0 opacity, 150ms
2. Número "new" aparece desde abajo:
   - Start: +10px, opacity 0
   - End: 0px, opacity 1
   - Duration: 300ms
   - Easing: ease-out
3. Si el valor cambió de positivo a negativo o vicecersa:
   - Flash de color de fondo (200ms)
```

### Skeleton Loader (Shimmer)
```
1. Elemento con background #2D3E50
2. Overlay con gradiente:
   - De: transparent
   - A: rgba(255,255,255,0.05)
   - Dirección: 45deg
3. Animación:
   - Start: -100% (fuera a la izquierda)
   - End: +100% (fuera a la derecha)
   - Duration: 1500ms
   - Loop: infinite
   - Easing: linear
```

### Bottom Sheet
```
ABRIR:
1. Background overlay aparece:
   - Opacity: 0→0.5, 200ms, ease-out
2. Sheet viene desde abajo:
   - Start: translateY(100%)
   - End: translateY(0)
   - Duration: 350ms
   - Easing: ease-out (con slight bounce)

CERRAR:
1. Sheet baja:
   - Start: translateY(0)
   - End: translateY(100%)
   - Duration: 250ms
   - Easing: ease-in
2. Overlay desvanece:
   - Opacity: 0.5→0, 200ms
```

### Transición Entre Tabs
```
Tab actual: ═══════════ (dorado, underline)
Tab nuevo:  __________ (gris)

1. Underline del tab actual se achica desde el centro:
   - Width: 100%→0%
   - Duration: 150ms
2. Underline del tab nuevo crece desde el centro:
   - Width: 0%→100%
   - Duration: 150ms
   - Delay: 50ms
3. Contenido:
   - Fade out tab actual: opacity 1→0, 100ms
   - Fade in tab nuevo: opacity 0→1, 200ms
```

### Touch Feedback (Ripple Effect)
```
1. Usuario toca elemento
2. Ripple aparece en punto de touch:
   - Color: rgba(255,255,255,0.2)
   - Tamaño: 0px→element_size
   - Duration: 400ms
   - Easing: ease-out
3. Ripple se desvanece:
   - Opacity: 1→0
   - Duration: 200ms
```

---

# 9. ESTADOS DE COMPONENTES

## 9.1 PortfolioCard States

### Default (Loading)
```
┌─────────────────────────────────────┐
│  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │  ← Shimmer
│  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │
│  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │
└─────────────────────────────────────┘
```

### Loaded (Success)
```
┌─────────────────────────────────────┐
│                                     │
│  Valor Total                        │
│  $24,350.00                         │
│                                     │
│  ┌─────────────────────────────┐   │
│  │  ▲  +$1,240.00 (+5.3%)      │   │
│  │  Este mes                   │   │
│  └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

### Error
```
┌─────────────────────────────────────┐
│                                     │
│  ⚠️  No se pudo cargar el valor    │
│                                     │
│  ┌─────────────────────────────┐   │
│  │      🔄  Reintentar          │   │
│  └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

## 9.2 PositionTile States

| Estado | Background | Borde | Escala |
|--------|-----------|-------|--------|
| Default | `#2D3E50` | none | 1.0 |
| Hover | `#3D4E60` | none | 1.0 |
| Pressed | `#1D2E40` | none | 0.98 |
| Focus | `#2D3E50` | 2px `#D4AF37` | 1.0 |
| Disabled | `#2D3E50` | none | 1.0 (50% opacity) |
| Loading | Shimmer | none | 1.0 |

## 9.3 RecommendationCard States

| Estado | Visual |
|--------|--------|
| Pendiente | Borde izquierdo dorado, badge dorado |
| En Progreso | Borde izquierdo azul, badge azul |
| Completada | Sin borde especial, badge verde, 70% opacity |
| Descartada | Sin borde, 50% opacity, strikethrough en título |

## 9.4 Button States

| Estado | Primary | Secondary |
|--------|---------|-----------|
| Default | `#D4AF37` | transparent + borde |
| Hover | `#E5C349` | `#D4AF37` 10% bg |
| Pressed | `#B8972A` | `#B8972A` 15% bg |
| Disabled | 50% opacity | 50% opacity |
| Loading | Spinner interno | Spinner interno |

## 9.5 Input States (para filtros/búsqueda)

| Estado | Visual |
|--------|--------|
| Default | Borde `#2D3E50` |
| Focus | Borde `#D4AF37`, glow sutil |
| Filled | Borde `#2D3E50`, texto blanco |
| Error | Borde `#EF4444`, mensaje error debajo |
| Disabled | 50% opacity, no editable |

---

# 10. CONSIDERACIONES MOBILE-FIRST

## 10.1 Breakpoints

| Breakpoint | Dispositivo | Columnas | Padding |
|------------|-------------|----------|---------|
| 320px | iPhone SE | 4 | 12px |
| 375px | iPhone 12/13/14 | 4 | 16px |
| 414px | iPhone Plus/Max | 4 | 20px |
| 768px | iPad Mini | 8 | 24px |
| 1024px | iPad Air/Pro | 12 | 32px |

## 10.2 Adaptación por Pantalla

### 320px (iPhone SE) - LO MÁS RESTRICTIVO

**Ocultar:**
- Gráfico principal (mostrar solo al tap)
- Descripciones largas de recomendaciones
- Iconos de categoría
- Transacciones detalladas

**Simplificar:**
- PortfolioCard: Solo línea de valor total
- PositionTile: Solo ticker, %, valor
- Selector de período: Solo los 3 más relevantes
- Bottom sheet: Solo contenido esencial

**Prioridad de contenido:**
1. Valor total del portafolio
2. Retorno (positivo/negativo)
3. Top 3 posiciones
4. 1 recomendación pendiente
5. Próxima revisión

### 375px (iPhone Standard)

**Mostrar:**
- Gráfico pequeño
- Todas las posiciones
- Todas las recomendaciones pendientes
- Próxima revisión con fecha

**Ocultar:**
- Transacciones detalladas
- Distribución por categoría
- Historial de revisiones

### 414px+ (Large phones)

**Mostrar:**
- Todo de 375px +
- Más info en cards
- Gráfico interactivo
- Donut de distribución

## 10.3 Scroll Behavior

### Scroll Principal
- iOS: Bounce physics, velocity-based
- Android: Native overscroll
- Indicador de posición: Ninguno (no hay paginación)

### Scroll en Lists
```
┌─────────────────────────────────────┐
│                                     │
│  ── Mi Portafolio ──                │
│                                     │
│  ┌───────────────────────────────┐  │
│  │ Posición 1                     │  │
│  ├───────────────────────────────┤  │
│  │ Posición 2                     │  │
│  ├───────────────────────────────┤  │
│  │ Posición 3                     │  │
│  ├───────────────────────────────┤  │
│  │ Posición 4  ← aquí ↓          │  │
│  ├───────────────────────────────┤  │
│  │ Posición 5                     │  │
│  └───────────────────────────────┘  │
│                                     │
│  ── Recomendaciones ──              │  ← Sticky header
│                                     │
└─────────────────────────────────────┘
```

### Pull to Refresh
```
          ↑
    ┌─────────────┐
    │   ↻  (rueda)│  ← Aparece al hacer pull
    └─────────────┘
         ↓
   ┌─────────────┐
   │ Soltando... │  ← Pasado el threshold
   └─────────────┘
         ↓
   ┌─────────────┐
   │  ✓ Cargando │  ← Refreshing
   └─────────────┘
```

## 10.4 Touch Targets

```
┌─────────────────────────────────────┐
│                                     │
│  TAP MINIMO:  44x44px               │  ← Apple HIG
│                                     │
│  POSITION TILE: altura mínima 64px   │
│  BUTTON: altura mínima 48px         │
│  CHECKBOX/TOGGLE: 44x44px           │
│  ICON BUTTON: 44x44px               │
│                                     │
│  ESPACIADO MÍNIMO ENTRE TAP: 8px    │
│                                     │
└─────────────────────────────────────┘
```

## 10.5 Safe Areas

```
┌─────────────────────────────────────┐
│▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓│  ← Notch iOS / Status bar
├─────────────────────────────────────┤
│  Safe area top: 44px (iOS)          │
│                                     │
│  CONTENIDO PRINCIPAL                │
│                                     │
│  Safe area bottom: 34px (iOS)      │
├─────────────────────────────────────┤
│  BOTTOM NAV (64px incl. safe area) │
└─────────────────────────────────────┘
```

---

# 11. FEEDBACK VISUAL Y ESTADOS

## 11.1 Loading States

### Skeleton Global
```
┌─────────────────────────────────────┐
│  AppBar:        [shimmer]           │
├─────────────────────────────────────┤
│                                     │
│  PortfolioCard: [shimmer]           │
│                                     │
│  ChartWidget:   [shimmer]           │
│                                     │
│  Section 1:     [shimmer tiles]     │
│                                     │
│  Section 2:     [shimmer tiles]     │
│                                     │
└─────────────────────────────────────┘
```

### Skeleton de PositionTile
```
┌─────────────────────────────────────┐
│  ▓▓▓▓▓  ▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │
│  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   │
└─────────────────────────────────────┘
```

### Loading Inline (botón)
```
┌─────────────────────────────────────┐
│                                     │
│  [  ↻ Cargando...  ]               │  ← Spinner + texto
│                                     │
└─────────────────────────────────────┘
```

## 11.2 Error States

### Error de Carga de Portafolio
```
┌─────────────────────────────────────┐
│                                     │
│           ╭──────────╮              │
│           │    ⚠️    │              │
│           ╰──────────╯              │
│                                     │
│   No pudimos cargar tu portafolio    │
│                                     │
│   Estamos teniendo problemas para   │
│   conectar con nuestros servidores. │
│   Por favor intenta de nuevo.        │
│                                     │
│   ┌─────────────────────────────┐   │
│   │       🔄 Reintentar          │   │
│   └─────────────────────────────┘   │
│                                     │
│   ── ¿Necesitas ayuda? ──           │
│   💬 Chatea con soporte             │
│                                     │
└─────────────────────────────────────┘
```

### Error de Carga de Posición
```
┌─────────────────────────────────────┐
│                                     │
│  VTI          60%      ⚠️ Error    │  ← Badge error
│                                     │
│  ┌─────────────────────────────┐   │
│  │  🔄 Reintentar              │   │
│  └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

### Error de Red
```
┌─────────────────────────────────────┐
│                                     │
│         📶 Sin conexión             │
│                                     │
│   Verifica tu conexión a internet   │
│   y vuelve a intentar.              │
│                                     │
│   Tus datos se guardaron offline.   │
│                                     │
│   ┌─────────────────────────────┐   │
│   │   🔄 Reintentar cuando haya red │  │
│   └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

## 11.3 Empty States

### Cliente Sin Portafolio
```
┌─────────────────────────────────────┐
│                                     │
│         ╭──────────╮                │
│         │    📊    │                │
│         ╰──────────╯                │
│                                     │
│    ¡Bienvenido a tu Dashboard!      │
│                                     │
│   Aún no tienes un portafolio       │
│   registrado. Una vez que tu coach │
│   configure tu portafolio, podrás   │
│   ver aquí tu valor total,         │
│   rendimiento y recomendaciones.   │
│                                     │
│   ┌─────────────────────────────┐   │
│   │  Contactar a mi coach      │   │
│   └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

### Sin Recomendaciones
```
┌─────────────────────────────────────┐
│                                     │
│         ╭──────────╮                │
│         │    📋    │                │
│         ╰──────────╯                │
│                                     │
│   Sin recomendaciones pendientes   │
│                                     │
│   Tu coach aún no ha enviado       │
│   recomendaciones.                 │
│                                     │
│   ┌─────────────────────────────┐   │
│   │  💬 Enviar mensaje a coach  │   │
│   └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

### Sin Próxima Revisión
```
┌─────────────────────────────────────┐
│                                     │
│  ── Próxima Revisión ──             │
│                                     │
│  ┌─────────────────────────────┐   │
│  │                             │   │
│  │  No hay revisión programada │   │
│  │                             │   │
│  │  Agenda tu próxima revisión │   │
│  │  con tu coach.              │   │
│  │                             │   │
│  │  [Agendar revisión]          │   │
│  │                             │   │
│  └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

## 11.4 Success Feedback

### Actualización Exitosa
```
┌─────────────────────────────────────┐
│                                     │
│   ┌───────────────────────────┐     │
│   │  ✓  ¡Portafolio actualizado! │  │  ← Toast desde arriba
│   └───────────────────────────┘     │
│                                     │
│         ╭──────────╮                │
│         │    ✓    │                │
│         ╰──────────╯              │
│                                     │
│    Última actualización:            │
│    Hoy a las 3:45 PM               │
│                                     │
└─────────────────────────────────────┘
```

### Transacción/Leído Marcado
```
Toast:
┌─────────────────────────────────────┐
│  ✓ Recomendación marcada como leída│  ← Auto-dismiss 3s
└─────────────────────────────────────┘
```

### Pull to Refresh Success
```
    ┌─────────┐
    │   ✓    │  ← Aparece y desaparece
    └─────────┘
```

---

# 12. MICRO-INTERACCIONES

## 12.1 Touch Feedback

### En PositionTile
```
USUARIO TOCA:
1. Scale: 1.0 → 0.98 (100ms, ease-out)
2. Background: → #1D2E40 (100ms)

USUARIO SUELTA:
1. Scale: 0.98 → 1.0 (150ms, ease-out)
2. Background: → #2D3E50 (150ms)
```

### En Botón
```
USUARIO TOCA:
1. Ripple aparece en punto de touch
2. Scale: 1.0 → 0.97 (100ms)

USUARIO SUELTA:
1. Scale: 0.97 → 1.0 (150ms, ease-out)
2. Ripple fade out (200ms)
```

## 12.2 Número Cambiando

### Counting Animation
```
Valor cambia de $24,000 a $24,350

1. Old value fade out: 200ms
2. New value cuenta desde 24,000 hasta 24,350:
   - Duration: 400ms
   - Easing: ease-out
   - Formato: 24,000 → 24,050 → ... → 24,350
3. Si es positivo nuevo: flash verde de fondo
   Si es negativo nuevo: flash rojo de fondo
```

### Signo Cambiando (Positivo → Negativo)
```
Antes: +$1,240.00 (+5.3%) verde
Ahora: -$500.00 (-2.1%) rojo

1. Valor se desvanece: 150ms
2. Signo cambia de ▲ a ▼
3. Color transiciona de verde a rojo: 300ms
4. Nuevo valor cuenta: 400ms
```

## 12.3 Tooltips

### En Gráfico (Data Point)
```
        ↑
    ┌───────────┐
    │ $24,350   │  ← Tooltip
    │ May 15    │
    └───────────┘
        │
        ●───────────────╲
                         ╲
```

### En Posición (Info Adicional)
```
┌─────────────────────────────────────┐
│                                     │
│  ● VTI  60%        $14,610.00      │
│  ─────────────────────────────────  │
│  | Info Adicional (aparece):        │
│  | TER: 0.03%                       │
│  | Dividendo: 1.4%                  │
│  │                                  │
└─────────────────────────────────────┘
```

## 12.4 Celebración (Logros)

### Primera Vez Viendo Portafolio
```
┌─────────────────────────────────────┐
│                                     │
│     🎉 ¡Bienvenido!                 │
│                                     │
│   Has completado tu primer mes       │
│   de inversión con VERTIX.          │
│                                     │
│   Tu portafolio ha crecido          │
│   $1,240.00 (+5.3%)                │
│                                     │
│   [Ver logros →]                   │
│                                     │
└─────────────────────────────────────┘
```

### Meta Alcanzada
```
┌─────────────────────────────────────┐
│                                     │
│     🏆 ¡Felicidades!                │
│                                     │
│   Has alcanzado tu meta de           │
│   $25,000 en portafolio.            │
│                                     │
│   ┌─────────────────────────────┐   │
│   │  🎖  Primera Meta           │   │
│   │  💰 Portafolio $25K        │   │
│   └─────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

# 13. ACCESIBILIDAD

## 13.1 Contraste de Color

| Elemento | Foreground | Background | Ratio | WCAG |
|----------|-----------|------------|-------|------|
| Texto principal | `#FAFBFC` | `#0D1B2A` | 15.3:1 | AAA |
| Texto secundario | `#A0AEC0` | `#0D1B2A` | 7.2:1 | AAA |
| Retorno positivo | `#10B981` | `#0D1B2A` | 4.6:1 | AA |
| Retorno negativo | `#EF4444` | `#0D1B2A` | 4.8:1 | AA |
| Badge dorado | `#D4AF37` | `#0D1B2A` | 4.5:1 | AA |
| Texto en dorado | `#0D1B2A` | `#D4AF37` | 8.2:1 | AAA |

## 13.2 Nombres Accesibles (ARIA)

```html
<!-- PortfolioCard -->
<div role="img" aria-label="Portafolio con valor total $24,350.00, ganancia de $1,240.00 (5.3%) este mes">

<!-- PositionTile -->
<button role="listitem" aria-label="Posición VTI, 60% del portafolio, valor $14,610.00">

<!-- RecommendationCard -->
<article aria-label="Recomendación de rebalanceo de portafolio, pendiente desde hace 1 semana">

<!-- ChartWidget -->
<div role="img" aria-label="Gráfico de desempeño del portafolio en los últimos 6 meses, mostrando tendencia positiva">
```

## 13.3 Focus States

```
┌─────────────────────────────────────┐
│                                     │
│  PositionTile (focused)              │
│  ┌─────────────────────────────────┐│
│  │ outline: 2px solid #D4AF37      ││  ← Focus visible
│  │ outline-offset: 2px             ││
│  │                                 ││
│  │ ● VTI  60%        $14,610.00   ││
│  └─────────────────────────────────┘│
│                                     │
└─────────────────────────────────────┘
```

## 13.4 Reducción de Movimiento

```css
@media (prefers-reduced-motion: reduce) {
  /* Deshabilitar animaciones */
  * {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

## 13.5 Lectura de Pantalla

### Orden de Lectura (Android TalkBack / iOS VoiceOver)

```
1. "MI PORTAFOLIO" - Encabezado
2. "Valor total $24,350.00" - Saldo principal
3. "Ganancia $1,240.00, 5.3% este mes" - Retorno
4. "Mi portafolio - Encabezado de sección"
5. "Posición VTI, 60%, $14,610.00" - Primera posición
6. "Posición BND, 30%, $7,305.00" - Segunda posición
7. "Posición VXUS, 10%, $2,435.00" - Tercera posición
8. "Recomendaciones - Encabezado de sección"
9. "Rebalancear portafolio - Recomendación pendiente"
10. "Hace 1 semana, Coach Carlos"
11. etc...
```

### Live Regions para Actualizaciones

```html
<div aria-live="polite" aria-atomic="true" class="sr-only">
  <!-- Contenido actualizado dinámicamente -->
</div>
```

---

# 14. ESPECIFICACIONES TÉCNICAS DE IMPLEMENTACIÓN

## 14.1 Componentes React Native

```typescript
// Estructura de componentes
components/
├── Dashboard/
│   ├── DashboardScreen.tsx         // Pantalla principal
│   ├── PortfolioCard.tsx          // Card de valor total
│   ├── PositionTile.tsx           // Tile de posición
│   ├── PositionDetail.tsx         // Detalle de posición
│   ├── RecommendationCard.tsx     // Card de recomendación
│   ├── RecommendationDetail.tsx  // Detalle de recomendación
│   ├── ChartWidget.tsx            // Widget de gráfico
│   ├── DonutChart.tsx             // Gráfico donut
│   ├── LineChart.tsx              // Gráfico de línea
│   ├── BarChart.tsx               // Gráfico de barras
│   ├── DateBadge.tsx              // Badge de fecha
│   ├── PeriodSelector.tsx         // Selector de período
│   ├── UpcomingReview.tsx         // Próxima revisión
│   └── Skeleton/
│       ├── PortfolioCardSkeleton.tsx
│       ├── PositionTileSkeleton.tsx
│       └── RecommendationSkeleton.tsx
├── common/
│   ├── Button.tsx
│   ├── Card.tsx
│   ├── Badge.tsx
│   ├── EmptyState.tsx
│   ├── ErrorState.tsx
│   ├── BottomSheet.tsx
│   └── SkeletonLoader.tsx
└── navigation/
    └── DashboardNavigator.tsx
```

## 14.2 Props Comunes

```typescript
// PortfolioCard
interface PortfolioCardProps {
  totalValue: number;
  returnAmount: number;
  returnPercentage: number;
  period: 'day' | 'week' | 'month' | 'year';
  isLoading?: boolean;
  error?: string;
  onRefresh?: () => void;
}

// PositionTile
interface PositionTileProps {
  ticker: string;
  name: string;
  allocation: number;
  value: number;
  returnAmount: number;
  returnPercentage: number;
  category: string;
  onPress?: () => void;
  isLoading?: boolean;
}

// RecommendationCard
interface RecommendationCardProps {
  id: string;
  type: 'rebalance' | 'review' | 'dividend' | 'education' | 'reminder';
  title: string;
  description: string;
  status: 'pending' | 'in_progress' | 'completed' | 'dismissed';
  coachName: string;
  createdAt: Date;
  onPress?: () => void;
  onDismiss?: () => void;
}
```

## 14.3 Hooks

```typescript
// usePortfolio - Fetch y cache del portafolio
const { data, isLoading, error, refetch } = usePortfolio();

// usePositions - Lista de posiciones
const { positions, isLoading, error } = usePositions();

// useRecommendations - Lista de recomendaciones
const { recommendations, unreadCount } = useRecommendations();

// useChart - Datos para gráficos
const { data: chartData, period, setPeriod } = useChart({
  portfolioId: string;
  type: 'line' | 'donut' | 'bar';
});

// useRefresh - Pull to refresh
const { refreshing, onRefresh } = useRefresh(fetchFunction);
```

## 14.4 Store (Zustand)

```typescript
interface DashboardState {
  portfolio: Portfolio | null;
  positions: Position[];
  recommendations: Recommendation[];
  selectedPeriod: Period;
  
  // Actions
  setPortfolio: (portfolio: Portfolio) => void;
  setPositions: (positions: Position[]) => void;
  setRecommendations: (recommendations: Recommendation[]) => void;
  setSelectedPeriod: (period: Period) => void;
  markRecommendationRead: (id: string) => void;
}
```

---

# 15. CHECKLIST DE QA

## 15.1 Funcionalidad

- [ ] Portafolio carga correctamente con datos mock
- [ ] Skeleton aparece antes de cargar
- [ ] Pull to refresh actualiza datos
- [ ] Tapping en posición abre detail sheet
- [ ] Tapping en recomendación abre detail sheet
- [ ] Period selector actualiza gráfico
- [ ] Botones tienen feedback táctil
- [ ] Empty states se muestran cuando corresponde
- [ ] Error states manejan todos los casos

## 15.2 Visual

- [ ] Colores de retorna correctos (verde/rojo)
- [ ] Tipografía legible en todos los tamaños
- [ ] Spacing consistente con 8pt grid
- [ ] Cards tienen border radius 16px
- [ ] Animaciones son suaves (60fps)
- [ ] Dark theme es consistente
- [ ] Touch targets mínimo 44x44px
- [ ] Safe areas respetadas

## 15.3 Accesibilidad

- [ ] Contraste WCAG AA mínimo
- [ ] Elementos enfocables con tab
- [ ] Focus visible con outline dorado
- [ ] ARIA labels en elementos complejos
- [ ] Screen reader lee contenido correctamente
- [ ] Animaciones reducibles con prefers-reduced-motion

## 15.4 Responsive

- [ ] 320px: Sin gráfico, cards compactas
- [ ] 375px: Todo visible, cards normales
- [ ] 414px+: Layout expandido
- [ ] 768px+: Layout de tablet
- [ ] Orientación landscape probada

## 15.5 Performance

- [ ] Tiempo de carga inicial < 2s
- [ ] Skeleton visible antes de 100ms
- [ ] No jank en scroll
- [ ] Imágenes lazy loaded
- [ ] Bundle size optimizado

---

# APÉNDICE A: ASSETS NECESARIOS

## A.1 Iconos

| Nombre | Categoría | Uso |
|--------|-----------|-----|
| home | navigation | Tab Inicio |
| chart | navigation | Tab Planes |
| user | navigation | Tab Perfiles |
| chat | navigation | Tab Contacto |
| menu | action | AppBar menu |
| chevron-right | action | CTA arrows |
| chevron-down | action | Expand |
| check | status | Completado |
| clock | status | Pendiente |
| warning | status | Warning |
| trend-up | chart | Return positive |
| trend-down | chart | Return negative |
| refresh | action | Refresh |
| calendar | date | Fecha |
| book | education | Recursos |

## A.2 Ilustraciones

| Nombre | Uso | Tamaño |
|--------|-----|--------|
| empty-portfolio | Empty state sin portafolio | 120x120 |
| empty-recommendations | Empty state sin recomendaciones | 80x80 |
| error-server | Error de servidor | 80x80 |
| error-network | Error de red | 80x80 |
| celebration | Logro completado | 100x100 |

---

# APÉNDICE B: COPYWriting

## B.1 Errores

| Caso | Título | Descripción |
|------|--------|-------------|
| Error de servidor | No pudimos cargar tu portafolio | Estamos teniendo problemas para conectar con nuestros servidores. Por favor intenta de nuevo en unos minutos. |
| Sin conexión | Sin conexión a internet | Verifica tu conexión y vuelve a intentar. |
| Timeout | Tiempo de espera agotado | La operación tardó demasiado. Por favor intenta de nuevo. |

## B.2 Empty States

| Caso | Título | Descripción |
|------|--------|-------------|
| Sin portafolio | ¡Bienvenido a tu Dashboard! | Aún no tienes un portafolio registrado. Una vez que tu coach configure tu portafolio, podrás ver aquí tu valor total, rendimiento y recomendaciones. |
| Sin recomendaciones | Sin recomendaciones pendientes | Tu coach aún no ha enviado recomendaciones. |
| Sin próxima revisión | Sin revisión programada | Agenda tu próxima revisión con tu coach. |

## B.3 Tooltips

| Elemento | Tooltip |
|----------|---------|
| TER | Ratio de gasto total (Total Expense Ratio). Representa el costo anual de gestionar el fondo. |
| Dividend yield | Porcentaje del precio de la acción que se paga como dividendo. |
| Asignación | Porcentaje de tu portafolio invertido en cada categoría. |

---

**FIN DEL DOCUMENTO**
