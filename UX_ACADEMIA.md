# UX_ACADEMIA.md — Academia de Inversión VERTIX
## Diseño de Experiencia de Usuario y Sistema de Diseño

**Versión:** 1.0  
**Fecha:** 2026-03-30  
**Proyecto:** VERTIX — Módulo Academia de Inversión  
**Rol:** UX/UI Design Lead  
**Enfoque:** Duolingo meets Bloomberg — Gamificación premium para educación financiera en Latam  

---

## TABLA DE CONTENIDOS

1. [Filosofía de Diseño](#1-filosofía-de-diseño)
2. [Paleta de Colores](#2-paleta-de-colores)
3. [Tipografía](#3-tipografía)
4. [Sistema de Espaciado y Layout](#4-sistema-de-espaciado-y-layout)
5. [Wireframes Detallados — Pantalla por Pantalla](#5-wireframes-detallados--pantalla-por-pantalla)
6. [Estados de Componentes](#6-estados-de-componentes)
7. [Sistema de Animaciones](#7-sistema-de-animaciones)
8. [Componentes UI — Especificaciones Completas](#8-componentes-ui--especificaciones-completas)
9. [Sistema de Gamificación](#9-sistema-de-gamificación)
10. [Accessibility (a11y)](#10-accessibility-a11y)
11. [Patrones de Interacción Móvil](#11-patrones-de-interacción-móvil)
12. [Microcopy y Tone of Voice](#12-microcopy-y-tone-of-voice)
13. [Checklist de Implementación](#13-checklist-de-implementación)

---

## 1. FILOSOFÍA DE DISEÑO

### 1.1 El DNA de la Academia VERTIX

La Academia de Inversión VERTIX es donde **Duolingo encuentra a Bloomberg**. No es un curso tradicional — es una experiencia gamificada que hace que aprender a invertir se sienta tan satisfactorio como hacer scroll en redes sociales.

**Principios Fundamentales:**

| Principio | Descripción | Ejemplo Práctico |
|-----------|-------------|------------------|
| **Progreso Visible** | Cada acción debe sentirse como un logro | Checkmark animado al completar lección |
| **Zero Friction** | De interés → aprendizaje en 2 taps | "Empezar curso" prominente desde el primer screen |
| **Social Proof** | Mostrar que otros están aprendiendo | "1,234 estudiantes" en cada curso |
| **Mauri's Voice** | Contenido con personalidad, no corporativo | Tips de Mauri en cursivas con 💡 |
| **Mobile-First** | Todo optimizado para consumo en celular | Swipe gestures, bottom sheets |
| **Premium Feel** | No parece "gratis" | Animaciones suaves, sombras sutiles, navy/dorado |

### 1.2 Metáforas de Diseño

| Concepto | Metáfora Visual | Aplicación |
|----------|-----------------|------------|
| **Aprendizaje** | Escalera/Pirámide | Progreso que asciende visualmente |
| **Logros** | Insignias/Badges | Certificates, level-ups |
| **Lecciones** | Capítulos de libro | Numeración ordinal (Lección 1, 2, 3...) |
| **Cursos** | Carriles de piscina | Swimming lanes concept |
| **Conocimiento** | Mapa/Treasure | Explorar para descubrir |
| **Racha** | Fósforo/Fire | 🔥 streak counter con llama |

---

## 2. PALETA DE COLORES

### 2.1 Sistema de Color Principal

```dart
// ═══════════════════════════════════════════════════════════
// VERTIX ACADEMY — COLOR SYSTEM
// ═══════════════════════════════════════════════════════════

// COLORES PRIMARIOS — Navy Variants
const Color navy900 = Color(0xFF0A1628);   // Primary background
const Color navy800 = Color(0xFF152238);   // Cards, elevated surfaces
const Color navy700 = Color(0xFF1E3A5F);   // Secondary surfaces
const Color navy600 = Color(0xFF2B5278);   // Borders, dividers
const Color navy500 = Color(0xFF3D6A99);   // Disabled states

// EL DORADO — Accent & CTAs
const Color gold500 = Color(0xFFD4A84B);   // Primary accent
const Color gold400 = Color(0xFFE5C06E);   // Hover/pressed states
const Color gold300 = Color(0xFFF0D590);   // Highlights, glows
const Color gold600 = Color(0xFFB8923A);   // Pressed on dark
const Color gold700 = Color(0xFF9C7A30);   // Dark accent

// COLORES SEMÁNTICOS
const Color success      = Color(0xFF22C55E);  // Verde — completado
const Color successLight = Color(0xFF86EFAC);  
const Color warning      = Color(0xFFF59E0B);  
const Color warningLight= Color(0xFFFCD34D);  
const Color error        = Color(0xFFEF4444);  
const Color errorLight   = Color(0xFFFCA5A5);  
const Color info         = Color(0xFF3B82F6);  

// GAMIFICACIÓN
const Color xpGold    = Color(0xFFFFD700);  
const Color streakOrange = Color(0xFFFF6B35); 
const Color levelPurple  = Color(0xFF8B5CF6); 
const Color confettiPink  = Color(0xFFEC4899); 
const Color confettiBlue = Color(0xFF06B6D4); 

// CURSO POR TEMA
const Color courseFundamentos = Color(0xFF22C55E); 
const Color courseMercado = Color(0xFF3B82F6);     
const Color courseEstrategias = Color(0xFF8B5CF6); 
const Color courseTalleres = Color(0xFFF59E0B);    

// TEXTO
const Color textPrimary = Color(0xFFFFFFFF);     
const Color textSecondary = Color(0xFFB4BCC8);  
const Color textTertiary = Color(0xFF6B7280);    
const Color textOnGold = Color(0xFF0A1628);      
const Color textSuccess = Color(0xFF22C55E);     
const Color textError = Color(0xFFEF4444);       

// FONDO
const Color backgroundDark = Color(0xFF0A1628);   
const Color backgroundCard = Color(0xFF152238);    
const Color backgroundElevated = Color(0xFF1E3A5F); 
const Color backgroundInput = Color(0xFF2B3744);  
```

### 2.2 Gradientes

```dart
// Gradiente Principal Academia
const LinearGradient academyGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [navy700, navy900],
);

// Gradiente Dorado CTAs
const LinearGradient goldGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [gold400, gold600],
);

// Gradiente Progreso
const LinearGradient progressGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [gold500, success],
);

// Gradiente Streak Fire
const LinearGradient fireGradient = LinearGradient(
  begin: Alignment.bottomCenter,
  end: Alignment.topCenter,
  colors: [streakOrange, Color(0xFFFFD700)],
);

// Confetti colors
const List<Color> confettiColors = [
  gold500, success, confettiPink, confettiBlue, levelPurple
];
```

### 2.3 Sombras

```dart
BoxShadow shadowSm = BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2));
BoxShadow shadowMd = BoxShadow(color: Color(0x26000000), blurRadius: 8, offset: Offset(0, 4));
BoxShadow shadowLg = BoxShadow(color: Color(0x40000000), blurRadius: 16, offset: Offset(0, 8));
BoxShadow goldGlow = BoxShadow(color: Color(0x40D4A84B), blurRadius: 12, spreadRadius: 2);
BoxShadow fireGlow = BoxShadow(color: Color(0x60FF6B35), blurRadius: 16, spreadRadius: 4);
```

---

## 3. TIPOGRAFÍA

```dart
// FONT FAMILIES
const String fontPrimary = 'Inter';      
const String fontAccent = 'Playfair Display'; 
const String fontMono = 'JetBrains Mono'; 

// FONT WEIGHTS
const FontWeight fontLight = FontWeight.w300;
const FontWeight fontRegular = FontWeight.w400;
const FontWeight fontMedium = FontWeight.w500;
const FontWeight fontSemiBold = FontWeight.w600;
const FontWeight fontBold = FontWeight.w700;

// FONT SIZES (Major Third scale 1.250)
const double textXs = 10.0;   
const double textSm = 12.0;   
const double textBase = 14.0;  
const double textMd = 16.0;    
const double textLg = 18.0;    
const double textXl = 20.0;    
const double text2xl = 24.0;   
const double text3xl = 30.0;   
const double text4xl = 36.0;   
const double text5xl = 48.0;   

// LINE HEIGHTS
const double leadingTight = 1.2;   
const double leadingNormal = 1.5;   
const double leadingRelaxed = 1.75; 

// TEXT STYLES
TextStyle screenTitle = TextStyle(fontFamily: fontPrimary, fontSize: text2xl, fontWeight: fontBold, color: textPrimary);
TextStyle sectionHeader = TextStyle(fontFamily: fontPrimary, fontSize: textLg, fontWeight: fontSemiBold, color: textPrimary);
TextStyle cardTitle = TextStyle(fontFamily: fontPrimary, fontSize: textMd, fontWeight: fontSemiBold, color: textPrimary);
TextStyle bodyText = TextStyle(fontFamily: fontPrimary, fontSize: textMd, fontWeight: fontRegular, color: textSecondary, height: leadingRelaxed);
TextStyle caption = TextStyle(fontFamily: fontPrimary, fontSize: textSm, fontWeight: fontRegular, color: textTertiary);
TextStyle buttonText = TextStyle(fontFamily: fontPrimary, fontSize: textMd, fontWeight: fontSemiBold, color: textOnGold);
TextStyle statNumber = TextStyle(fontFamily: fontMono, fontSize: text3xl, fontWeight: fontBold, color: gold500);
TextStyle mauriTip = TextStyle(fontFamily: fontAccent, fontSize: textMd, fontWeight: fontRegular, fontStyle: FontStyle.italic, color: gold400, height: leadingRelaxed);
TextStyle lessonNumber = TextStyle(fontFamily: fontMono, fontSize: text2xl, fontWeight: fontBold, color: gold500);
```

---

## 4. SISTEMA DE ESPACIADO

```dart
// SPACING TOKENS (8px grid)
const double space1 = 4.0;   
const double space2 = 8.0;   
const double space3 = 12.0;  
const double space4 = 16.0;  
const double space5 = 20.0;  
const double space6 = 24.0;  
const double space8 = 32.0;  
const double space10 = 40.0; 
const double space12 = 48.0; 
const double space16 = 64.0; 

// SCREEN
const double screenPadding = 16.0; // 16px horizontal

// TOUCH TARGETS
const double minTouchTarget = 44.0;  
const double buttonHeight = 56.0;
const double listItemHeight = 56.0;
```

---

## 5. WIREFRAMES DETALLADOS

### 5.1 ACADEMIA HOME

```
┌─────────────────────────────────────────────────────────────────┐
│  ≡  ACADEMIA                                    🔔   [Avatar]   │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  👋 ¡Hola, [Nombre]!                          [Nivel badge]      │
│                                                                   │
│  🔥 [5] días                                  ⭐ [450] XP        │
│  streak                                      total              │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  CONTINUAR                                                         │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  📚 Fundamentos de Inversión                             │   │
│  │  Lección 3: Perfiles de Riesgo                          │   │
│  │                                                           │   │
│  │  ████████████░░░░░░░░░░░░░░░░░░░░░  3/5                 │   │
│  │                                                           │   │
│  │  [────────────────────▶ CONTINUAR ───────────────────]  │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  TU PROGRESO                                                       │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  Lecciones                Cursos                          │   │
│  │  ┌──────┐                  ┌──────┐                        │   │
│  │  │ 12   │                  │  2   │                        │   │
│  │  │ /30  │                  │  /5  │                        │   │
│  │  └──────┘                  └──────┘                        │   │
│  │                                                           │   │
│  │  ════════════════════════════════════                     │   │
│  │  ████████████████████░░░░░░░░░░░░░░░  40%                 │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  CURSOS                                                           │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  Explorar todos los cursos                          →    │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  📈 FUNDAMENTOS DE INVERSIÓN                              │   │
│  │  "Tu primera inversión en 30 días"                         │   │
│  │  📚 5 lecciones  ⏱ 45 min  🟢 Básico                     │   │
│  │  ████████████░░░░░░░░░░░░░░░░░░░░  4/5                    │   │
│  │                                                      [→]   │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  📊 LECTURA DE MERCADO                                   │   │
│  │  "Entiende los gráficos y toma decisiones"                │   │
│  │  📚 6 lecciones  ⏱ 1.5 hrs  🟡 Intermedio                 │   │
│  │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  0/6                     │   │
│  │  🔒 Requiere: Fundamentos                                 │   │
│  │                                                      [→]   │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  TALLERES DESTACADOS                                             │
│  ┌───────────┐  ┌───────────┐  ┌───────────┐                   │
│  │  [IMG]    │  │  [IMG]    │  │  [IMG]    │                   │
│  │ 📝 S&P   │  │ 📝 ETFs   │  │ 📝 Divs  │                   │
│  │  5 min   │  │  8 min   │  │  15 min  │                   │
│  └───────────┘  └───────────┘  └───────────┘                   │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  QUIZ RÁPIDO                                                     │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  🎯 ¿Cuál es tu perfil de riesgo?  5 preg • 3 min        │   │
│  │  [─────────────────── TOMAR QUIZ ───────────────────]     │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│   🏠 Home    │    📚 Cursos    │    ❤️ Guardados   │    👤 Perfil │
└─────────────────────────────────────────────────────────────────┘
```

**Estados:**
- Loading: Skeleton con shimmer
- Empty (nuevo): "¡Empieza tu viaje!" + primer curso destacado
- In Progress: Secciones "Continuar" visibles
- All Complete: Celebración + certificados

---

### 5.2 CURSOS LIST

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  CURSOS                                          🔔  [Avatar]│
├─────────────────────────────────────────────────────────────────┤
│  🔍  Buscar curso o lección...                                 │
├─────────────────────────────────────────────────────────────────┤
│  [Todos] [Básico] [Intermedio] [Avanzado]                       │
├─────────────────────────────────────────────────────────────────┤
│  EN PROGRESO                                                     │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [IMG]  📈 Fundamentos de Inversión                     │  │
│  │         "Tu primera inversión en 30 días"                 │  │
│  │         📚 5  ⏱ 45min  🟢  ████████░░░░░  4/5  [→]       │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  DISPONIBLES                                                     │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [IMG]  📊 LECTURA DE MERCADO                            │  │
│  │         "Entiende los gráficos"                          │  │
│  │         📚 6  ⏱ 1.5hrs  🟡  ░░░░░░░░░░░░  0/6  [→]       │  │
│  │         🔒 Requiere: Fundamentos ✓                       │  │
│  └───────────────────────────────────────────────────────────┘  │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [IMG]  🎯 ESTRATEGIAS DE INVERSIÓN                      │  │
│  │         "Estrategias probadas"                            │  │
│  │         📚 5  ⏱ 2hrs  🔴  ░░░░░░░░░░░░  0/5  [→]         │  │
│  │         🔒 Requiere: Lectura de Mercado 🔒                │  │
│  └───────────────────────────────────────────────────────────┘  │
├─────────────────────────────────────────────────────────────────┤
│   🏠 Home    │    📚 Cursos    │    ❤️ Guardados   │    👤 Perfil │
└─────────────────────────────────────────────────────────────────┘
```

---

### 5.3 CURSO DETAIL

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver                                          ⋮  [Share]│
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                                                          │   │
│  │              [VIDEO THUMBNAIL / IMAGE]                 │   │
│  │                   Curso intro video                      │   │
│  │                                                          │   │
│  │                  ▶  Reproducir trailer                 │   │
│  │                                                          │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                   │
│  📈 Fundamentos de Inversión                                     │
│  ⭐ 4.9 (328 reseñas)                                            │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  SOBRE ESTE CURSO                                                 │
│  ────────────────────────────────────────────────────────────    │
│  Este curso te llevará desde cero hasta tu primera inversión.    │
│                                                                   │
│  Al terminar podrás:                                             │
│  ✅ Entender cómo funcionan los ETFs                             │
│  ✅ Identificar tu perfil de riesgo                              │
│  ✅ Crear un portafolio diversificado                            │
│  ✅ Hacer tu primera inversión                                   │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  CONTENIDO (5 lecciones + Quiz)                                  │
│  ────────────────────────────────────────────────────────────    │
│                                                                   │
│  1.  ✅  ¿Qué es un ETF?                                 8 min │
│  2.  ✅  Tipos de ETFs                                  10 min │
│  3.  🔓 Perfiles de Riesgo [ACTUAL]                       12 min │
│  4.  🔒  Diversificación                                   10 min │
│  5.  🔒  Cómo empezar                                      15 min │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  📝 Quiz: Fundamentos                             5 min │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  ESTADÍSTICAS                                                     │
│  👥 1,234 estudiantes  📚 89% satisfacción  ⏱ 45 min total     │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │         [──── CONTINUAR LECCIÓN 3 ────▶]                 │    │
│  │              Perfiles de Riesgo                          │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │         [────── EMPEZAR DESDE CERO ──────]               │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│   🏠 Home    │    📚 Cursos    │    ❤️ Guardados   │    👤 Perfil │
└─────────────────────────────────────────────────────────────────┘
```

**Estados de lección:**
- ✅ Completada: Checkmark verde, muted
- 🔓 Desbloqueada (actual): Badge "ACTUAL"
- 🔒 Bloqueada: Candado, muted

---

### 5.4 LECCIÓN VIDEO

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver     Lección 3/5         ❤️ Guardar    📤 Compartir │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                                                          │   │
│  │                                                          │   │
│  │                                                          │   │
│  │                                                          │   │
│  │                         ▶️                               │   │
│  │                                                          │   │
│  │                      10:23 / 12:00                       │   │
│  │  ────────────────────────────────────────●───────         │   │
│  │                                                          │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                   │
│  ▶️ │ 🔊 │ 1x/1.5x/2x │ CC Subtítulos │ ⚙️                      │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  📚 Fundamentos de Inversión                                     │
│  Lección 3: Perfiles de Riesgo                                   │
│                                                                   │
│  ⏱ 12 min  •  🟢 Básico  •  📹 Video                           │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  DESCRIPCIÓN                                                     │
│  ────────────────────────────────────────────────────────────    │
│  En esta lección aprenderás qué es tu perfil de riesgo y cómo    │
│  encontrar el tuyo. Los 4 perfiles principales son: Conservador,  │
│  Equilibrado, Agresivo y Defensivo.                              │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  📌 LO QUE APRENDERÁS                                            │
│  • Qué es el perfil de riesgo                                    │
│  • Los 4 tipos de perfil                                         │
│  • Cómo identificar el tuyo                                      │
│  • Qué portafolio corresponde a cada uno                          │
│                                                                   │
│  TAGS                                                            │
│  [Riesgo] [Perfil] [Cartera]                                     │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  💡 TIP DE MAURI                                                  │
│  ────────────────────────────────────────────────────────────    │
│  "La mayoría de las personas se consideran más agresivas de       │
│  lo que realmente son. Cuando ves tu portafolio caer 30%..."    │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  ← Lección anterior              Siguiente lección →   │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  [────────── ✅ MARCAR COMO COMPLETADA ──────────]      │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│   🏠 Home    │    📚 Cursos    │    ❤️ Guardados   │    👤 Perfil │
└─────────────────────────────────────────────────────────────────┘
```

---

### 5.5 LECCIÓN TEXTO

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver     Lección 3/5         ❤️ Guardar    📤 Compartir │
├─────────────────────────────────────────────────────────────────┤
│  📚 Fundamentos de Inversión                                     │
│  Lección 3: Perfiles de Riesgo                                   │
│                                                                   │
│  ⏱ 12 min  •  🟢 Básico  •  📝 Texto                           │
│                                                                   │
├═════════════════════════════════════════════════════════════════│
│                                                                   │
│  ¿Qué es un Perfil de Riesgo?                                    │
│                                                                   │
│  Tu perfil de riesgo define cuánto dinero estás dispuesto a       │
│  perder para ganar un retorno mayor. No es solo sobre cuánto     │
│  puedes perder — es sobre cuánto estás dispuesto a VER perder    │
│  sin entrar en pánico.                                           │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Los 4 Perfiles Principales                                     │
│                                                                   │
│  1. 🐢 CONSERVADOR                                               │
│     • Prioridad: Preservar capital                               │
│     • Retorno esperado: 4-6% anual                              │
│     • Tolerancia: Baja a volatilidad                            │
│     • Portafolio: 80% bonos, 20% acciones                       │
│                                                                   │
│  2. ⚖️ EQUILIBRADO                                               │
│     • Prioridad: Crecimiento moderado                           │
│     • Retorno esperado: 6-9% anual                              │
│     • Tolerancia: Media                                          │
│     • Portafolio: 50% acciones, 50% bonos                        │
│                                                                   │
│  3. 🚀 AGRESIVO                                                  │
│     • Prioridad: Maximizar returns                               │
│     • Retorno esperado: 10-15% anual                             │
│     • Tolerancia: Alta                                           │
│     • Portafolio: 90% acciones, 10% bonos                         │
│                                                                   │
│  4. 🛡️ DEFENSIVO                                                 │
│     • Prioridad: Protección extrema                              │
│     • Retorno esperado: 2-4% anual                              │
│     • Tolerancia: Ninguna                                        │
│     • Portafolio: 100% bonos/fixed income                       │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  💡 TIP DE MAURI                                                 │
│  ────────────────────────────────────────────────────────────    │
│  "La mayoría de las personas se consideran más agresivas de      │
│  lo que realmente son. Cuando ves tu portafolio caer 30% en      │
│  una semana, ¿vendes todo o duermes tranquilo? Esa es tu         │
│  verdadera tolerancia al riesgo."                               │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  ACCIÓN A TOMAR                                                  │
│  Al terminar esta lección, toma el quiz para descubrir tu        │
│  perfil real.                                                    │
│  [ → Tomar Quiz de Perfil]                                       │
│                                                                   │
│  TAGS                                                            │
│  [Riesgo] [Perfil] [Cartera]                                     │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  ← Lección anterior              Siguiente lección →   │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  [────────── ✅ MARCAR COMO COMPLETADA ──────────]      │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│   🏠 Home    │    📚 Cursos    │    ❤️ Guardados   │    👤 Perfil │
└─────────────────────────────────────────────────────────────────┘
```

---

### 5.6 QUIZ — Pregunta

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver           QUIZ: PERFIL DE RIESGO                    │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  Pregunta 3 de 5                                                  │
│  ████████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░            │
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│  ¿Qué harías si tu portafolio de $10,000 cae a $7,500 en        │
│  una semana (una caída del 25%)?                                 │
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  A) Vendo todo para evitar perder más                     │    │
│  └─────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  B) Vendo la mitad y espero                              │    │
│  └─────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  C) No hago nada, sigo mi estrategia                     │    │
│  └─────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  D) Compro más a precios bajos                           │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │                  VERIFICAR RESPUESTA                      │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

**QUIZ — Feedback Correcto:**
```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver           QUIZ: PERFIL DE RIESGO                    │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  Pregunta 3 de 5                                                  │
│  ████████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░            │
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│  ✅ ¡Correcto!                                                    │
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│  C) No hago nada, sigo mi estrategia                              │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  💡 Mauri explica:                                               │
│  "Las caídas son parte normal del mercado. Si tu estrategia es   │
│  de largo plazo y tu portafolio está bien diversificado, lo     │
│  mejor es NO actuar. El mercado se recupera."                    │
│                                                                   │
│  📚 Ver lección: "Qué hacer cuando el mercado cae"               │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  [──────────────── SIGUIENTE PREGUNTA → ───────────────]       │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

**QUIZ — Feedback Incorrecto:**
```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver           QUIZ: PERFIL DE RIESGO                    │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  Pregunta 3 de 5                                                  │
│  ████████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░            │
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│  ❌ No del todo...                                               │
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│  Tu respuesta: A) Vendo todo                                      │
│  Respuesta correcta: C) No hago nada                              │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  💡 Mauri explica:                                               │
│  "Vender por pánico es exactamente lo peor que puedes hacer.    │
│  Las caídas temporales son normales y se recuperan. Si vendes,  │
│  pierdes la oportunidad de recuperarte."                        │
│                                                                   │
│  📚 Repasar: Lección 4 "Qué hacer cuando el mercado cae"         │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  [──────────────── SIGUIENTE PREGUNTA → ───────────────]       │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

### 5.7 QUIZ — Resultados

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver                  RESULTADOS                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│              🎯 TU PERFIL: EQUILIBRADO                           │
│                                                                   │
│  ═════════════════════════════════════════════════════════════   │
│                                                                   │
│  Score: 4/5 (80%)                                                │
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │                                                          │    │
│  │                   [GRÁFICO CIRCULAR]                     │    │
│  │                   mostrando asignación                  │    │
│  │                   50% Acciones 50% Bonos                │    │
│  │                                                          │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
│  Lo que esto significa:                                          │
│  • Estás cómodo con volatilidad moderada                        │
│  • Buscas crecimiento pero proteges                              │
│  • Tu horizonte es de 5-10 años                                 │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  PRÓXIMOS PASOS                                                  │
│  [ → Ver curso: Fundamentos]                                    │
│  [ → Comenzar: Lectura de Mercado]                              │
│  [ → Hablar con Mauri por Telegram]                             │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  ¿Te resultó útil este quiz?                                     │
│  [ 👍 Sí]  [ 👎 No]                                             │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

### 5.8 PROGRESS SCREEN

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  MI PROGRESO                                     🔔  [Avatar]│
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ╔═══════════════════════════════════════════════════════════╗   │
│  ║                                                           ║   │
│  ║   🏆  Nivel: Inversionista Principiante                  ║   │
│  ║                                                           ║   │
│  ║   ████████████░░░░░░░░░░░░░░░░  450/1000 XP             ║   │
│  ║                                                           ║   │
│  ╚═══════════════════════════════════════════════════════════╝   │
│                                                                   │
│  ESTADÍSTICAS                                                     │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐                   │
│  │ 📚         │  │ ⏱️         │  │ 🔥         │                   │
│  │ 12/30      │  │ 2h 15m     │  │ 5 días     │                   │
│  │ Lecciones │  │ Tiempo     │  │ Streak     │                   │
│  └────────────┘  └────────────┘  └────────────┘                   │
│  ┌────────────┐                                                 │
│  │ ✅         │                                                 │
│  │ 2/3        │                                                 │
│  │ Cursos     │                                                 │
│  └────────────┘                                                 │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│  CURSOS                                                           │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  📈 Fundamentos de Inversión                             │   │
│  │  ██████████████████░░░░░░░░░░░░░  4/5 (80%)            │   │
│  │  ✅ Certificado obtenido                                  │   │
│  └───────────────────────────────────────────────────────────┘   │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  📊 Lectura de Mercado                                    │   │
│  │  ████████████░░░░░░░░░░░░░░░░░░│  │  ████████████░░░░░░░░░░░░░░░░░░
════════════════════════════════════════════════════════════════════

**Estados del Progress Screen:**

| Estado | Visual |
|--------|--------|
| **Loading** | Skeleton con stats placeholder |
| **Sin progreso** | "Comienza tu primera lección" + CTA |
| **En progreso** | Lecciones y cursos con progreso |
| **Curso completado** | Badge de certificado + confetti |

════════════════════════════════════════════════════════════════════

### 5.9 SAVED SCREEN — Lecciones Guardadas

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  GUARDADOS                                         🔔  [Avatar]│
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  🔍  Buscar en guardados...                                     │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  RECIENTEMENTE GUARDADOS                                         │
│                                                                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  📚 Fundamentos de Inversión                             │  │
│  │  Lección 2: Tipos de ETFs                               │  │
│  │                                                           │  │
│  │  ⏱ 10 min  •  📹 Video                                  │  │
│  │  Guardado hace 2 días                                    │  │
│  │                                                      [→] │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  📚 Fundamentos de Inversión                             │  │
│  │  Lección 1: ¿Qué es un ETF?                             │  │
│  │                                                           │  │
│  │  ⏱ 8 min  •  📹 Video                                    │  │
│  │  Guardado hace 5 días                                    │  │
│  │                                                      [→] │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  TODOS LOS GUARDADOS                                             │
│  Ordenar por: [Más reciente ▼]                                   │
│                                                                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  📊 Lectura de Mercado                                    │  │
│  │  Lección 1: Entender los Gráficos                        │  │
│  │  ⏱ 12 min  •  📹 Video                                    │  │
│  │                                                      [→] │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│   🏠 Home    │    📚 Cursos    │    ❤️ Guardados   │    👤 Perfil │
└─────────────────────────────────────────────────────────────────┘
```

**Estados de Saved Screen:**

| Estado | Visual |
|--------|--------|
| **Loading** | Skeleton cards |
| **Empty** | "Guarda lecciones para ver después" + exploración de cursos |
| **Con guardados** | Lista con filtros |

════════════════════════════════════════════════════════════════════

### 5.10 CERTIFICATE SCREEN — Certificado de Finalización

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  Volver                  CERTIFICADO                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │                                                          │    │
│  │  ════════════════════════════════════════════════════   │    │
│  │                                                          │    │
│  │                    VERTIX ACADEMY                        │    │
│  │                                                          │    │
│  │                   [Logo VERTIX]                          │    │
│  │                                                          │    │
│  │  ════════════════════════════════════════════════════   │    │
│  │                                                          │    │
│  │                                                          │    │
│  │              CERTIFICADO DE FINALIZACIÓN                │    │
│  │                                                          │    │
│  │  ────────────────────────────────────────────────────   │    │
│  │                                                          │    │
│  │                 Otorgado a:                             │    │
│  │                                                          │    │
│  │               [Nombre del Usuario]                      │    │
│  │                                                          │    │
│  │  ────────────────────────────────────────────────────   │    │
│  │                                                          │    │
│  │             Por completar exitosamente:                 │    │
│  │                                                          │    │
│  │        FUNDAMENTOS DE INVERSIÓN                          │    │
│  │                                                          │    │
│  │  ────────────────────────────────────────────────────   │    │
│  │                                                          │    │
│  │             Fecha: 30 de Marzo, 2026                    │    │
│  │                                                          │    │
│  │             ID: VERTIX-2026-FUND-1234                  │    │
│  │                                                          │    │
│  │  [QR Code]                           [Mauri's Signature] │    │
│  │                                                          │    │
│  │  ════════════════════════════════════════════════════   │    │
│  │                                                          │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
│  ACCIONES                                                         │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  [────── ↓ DESCARGAR PDF ───────]                       │    │
│  └─────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  [────── 📤 COMPARTIR ───────────]                       │    │
│  └─────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │  [────── 🔗 VERIFICAR ───────────]                       │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

════════════════════════════════════════════════════════════════════

### 5.11 LEADERBOARD SCREEN — Ranking (Opcional V2)

```
┌─────────────────────────────────────────────────────────────────┐
│  ←  TOP LEARNERS 🏆                                 🔔  [Avatar]│
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  FILTRAR                                                           │
│  [🌍 Global] [🇪🇨 Ecuador] [🇲🇽 México] [🇦🇷 Argentina]          │
│                                                                   │
│  ESTA SEMANA                                                     │
│                                                                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                                                           │  │
│  │  🥇  @JuanCrypto_EC              1,250 XP                 │  │
│  │      [+12 lecciones esta semana]                         │  │
│  │                                                           │  │
│  │  🥈  @MariaInvierte_MX            980 XP                  │  │
│  │      [+10 lecciones esta semana]                         │  │
│  │                                                           │  │
│  │  🥉  @CarlosBolsa_CL              890 XP                 │  │
│  │      [+9 lecciones esta semana]                          │  │
│  │                                                           │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  4.   @PedroTrader_BR                  720 XP                   │
│  5.   @AnaFinanzas_AR                  650 XP                   │
│  6.   @RobertoInversor_MX              590 XP                  │
│  7.   @LuciaWallet_CO                  540 XP                   │
│  8.   @DiegoPortafolio_CL              480 XP                  │
│  9.   @SofiaCoin_EC                    420 XP                   │
│  10.  @AndresBursatil_MX               390 XP                   │
│                                                                   │
│  ────────────────────────────────────────────────────────────   │
│                                                                   │
│  TU POSICIÓN                                                     │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                                                           │  │
│  │  #47 de 1,234 en Ecuador                                  │  │
│  │  180 XP esta semana                                       │  │
│  │  [+2 lecciones esta semana]                               │  │
│  │                                                           │  │
│  │  ═══════════════════════════════════════                  │  │
│  │  ████████░░░░░░░░░░░░░░░░░░░░░░░░░  18% del top         │  │
│  │                                                           │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  [Ver ranking completo →]                                        │
│                                                                   │
├─────────────────────────────────────────────────────────────────┤
│   🏠 Home    │    📚 Cursos    │    ❤️ Guardados   │    👤 Perfil │
└─────────────────────────────────────────────────────────────────┘
```

════════════════════════════════════════════════════════════════════

### 5.12 MODAL: LECCIÓN COMPLETADA

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                   │
│                     ╔═══════════════════╗                       │
│                     ║                   ║                       │
│                     ║   ✅ COMPLETADO    ║                       │
│                     ║                   ║                       │
│                     ╚═══════════════════╝                       │
│                                                                   │
│                                                                   │
│                    🎉 ¡Bien hecho!                                │
│                                                                   │
│                                                                   │
│              Has completado "Perfiles de Riesgo"                │
│                                                                   │
│                                                                   │
│              ┌─────────────────────────────────┐                │
│              │                                 │                │
│              │     +30 XP                      │                │
│              │     ⭐ +5 por racha             │                │
│              │                                 │                │
│              │     🔥 5 días de streak         │                │
│              │                                 │                │
│              └─────────────────────────────────┘                │
│                                                                   │
│              ┌─────────────────────────────────┐                │
│              │                                 │                │
│              │    [SIGUIENTE LECCIÓN →]        │                │
│              │      Diversificación            │                │
│              │                                 │                │
│              └─────────────────────────────────┘                │
│                                                                   │
│              [Volver al curso]                                  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

════════════════════════════════════════════════════════════════════

### 5.13 MODAL: CURSO COMPLETADO + CELEBRACIÓN

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                   │
│                     ╔═══════════════════╗                       │
│                     ║                   ║                       │
│                     ║   🏆 CURSO        ║                       │
│                     ║   COMPLETADO      ║                       │
│                     ║                   ║                       │
│                     ╚═══════════════════╝                       │
│                                                                   │
│                                                                   │
│              ¡Felicidades, [Nombre]!                            │
│                                                                   │
│              Has completado                                       │
│              "Fundamentos de Inversión"                          │
│                                                                   │
│                                                                   │
│              ┌─────────────────────────────────┐                │
│              │                                 │                │
│              │        🏅                        │                │
│              │                                 │                │
│              │   CERTIFICADO OBTENIDO          │                │
│              │                                 │                │
│              │   [Ver certificado →]           │                │
│              │                                 │                │
│              └─────────────────────────────────┘                │
│                                                                   │
│              ┌─────────────────────────────────┐                │
│              │     +100 XP                      │                │
│              │     +50 XP Bonus                 │                │
│              │                                 │                │
│              └─────────────────────────────────┘                │
│                                                                   │
│                                                                   │
│              ┌─────────────────────────────────┐                │
│              │                                 │                │
│              │  [CONTINUAR A LECTURA DE        │                │
│              │       MERCADO →]                 │                │
│              │                                 │                │
│              └─────────────────────────────────┘                │
│                                                                   │
│              [Ver mis cursos]                                    │
│                                                                   │
│                                                                   │
│  💬 CONFETTI ANIMATION EN BACKGROUND                            │
│  🎆 PARTICLES CELEBRATING                                       │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

════════════════════════════════════════════════════════════════════

### 5.14 MODAL: LEVEL UP

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                   │
│                     ╔═══════════════════╗                       │
│                     ║                   ║                       │
│                     ║      ⬆️           ║                       │
│                     ║    LEVEL UP!      ║                       │
│                     ║                   ║                       │
│                     ╚═══════════════════╝                       │
│                                                                   │
│                                                                   │
│              Subiste al nivel 4!                                │
│                                                                   │
│              ┌─────────────────────────────────┐                │
│              │                                 │                │
│              │      🎓                        │                │
│              │   APRENDIZ                     │                │
│              │                                 │                │
│              │   Nivel anterior: 3            │                │
│              │   Nivel actual: 4              │                │
│              │                                 │                │
│              │   XP total: 600                │                │
│              │   Siguiente nivel: 1000 XP    │                │
│              │                                 │                │
│              └─────────────────────────────────┘                │
│                                                                   │
│              Nuevos logros desbloqueados:                        │
│              • Acceso a cursos intermedios                       │
│              • Quiz personalizados                               │
│                                                                   │
│              ┌─────────────────────────────────┐                │
│              │                                 │                │
│              │        [GENIAL!]                │                │
│              │                                 │                │
│              └─────────────────────────────────┘                │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

════════════════════════════════════════════════════════════════════

## 6. ESTADOS DE COMPONENTES

### 6.1 CourseCard — Estados

```
┌─────────────────────────────────────────────────────────────────┐
│                     COURSE CARD — ESTADOS                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  [1] DEFAULT (No iniciado)                                        │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [IMG]  📈 Fundamentos de Inversión                     │  │
│  │         📚 5 lecciones  ⏱ 45 min  🟢 Básico             │  │
│  │         ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  0/5  [→]       │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  [2] IN PROGRESS (En progreso)                                    │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [IMG]  📈 Fundamentos de Inversión                     │  │
│  │         📚 5 lecciones  ⏱ 45 min  🟢 Básico             │  │
│  │         ████████████░░░░░░░░░░░░░░░░░░░░  3/5  [→]       │  │
│  │         🔥 Streak: 5 días                                 │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  [3] COMPLETED (Completado)                                        │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [IMG]  📈 Fundamentos de Inversión                     │  │
│  │         📚 5 lecciones  ⏱ 45 min  🟢 Básico             │  │
│  │         ████████████████████████████  5/5  ✅            │  │
│  │         🏆 Certificado disponible                         │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  [4] LOCKED (Bloqueado — prerrequisito no completado)            │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [IMG]  🎯 Estrategias de Inversión  [🔒]                │  │
│  │         📚 5 lecciones  ⏱ 2 hrs  🔴 Avanzado            │  │
│  │         ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  0/5            │  │
│  │         🔒 Requiere: Lectura de Mercado 🔒                │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  [5] HOVER/PRESSED (Desktop hover, mobile pressed)                │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  (Border dorado, shadowMd, scale 1.02)                    │  │
│  │  [IMG]  📈 Fundamentos de Inversión                     │  │
│  │         ...                                               │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  [6] LOADING (Skeleton)                                           │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  [████]  ████████████████                                │  │
│  │          ████████████████████                             │  │
│  │          ████████████████                                 │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 6.2 LessonTile — Estados

```
┌─────────────────────────────────────────────────────────────────┐
│                     LESSON TILE — ESTADOS                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  [1] NOT STARTED (No iniciada)                                    │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  3.  Perfiles de Riesgo                        12 min  →  │  │
│  │      📹 Video  🟢 Básico                                 │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
│  [2] IN PROGRESS (En progreso — actual)                          │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  3.  🔓 Perfiles de Riesgo [ACTUAL]            12 min      │  │
│  │      📹 Video  🟢 Básico                                 │  │
│  │      ████████░░░░░░░░░░░░░░░░░░░░░░░░░  50%              │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Note: Background ligeramente más claro, badge "ACTUAL"         │
│                                                                   │
│  [3] COMPLETED (Completada)                                       │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  1.  ✅ ¿Qué es un ETF?                         8 min  ⟲  │  │
│  │      📹 Video  🟢 Básico                    Ver de nuevo  │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Note: Checkmark verde, título muted (textTertiary)              │
│                                                                   │
│  [4] LOCKED (Bloqueada)                                           │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  5.  🔒 Cómo empezar                             15 min   │  │
│  │      📹 Video  🟢 Básico                                 │  │
│  │      Completa la lección anterior para desbloquear       │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Note: Candado, título muted, subtítulo de unlock                │
│                                                                   │
│  [5] QUIZ (Tipo quiz)                                             │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  📝 Quiz: Fundamentos                              5 min  │  │
│  │      10 preguntas • Mide tu conocimiento                 │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 6.3 QuizOption — Estados

```
┌─────────────────────────────────────────────────────────────────┐
│                     QUIZ OPTION — ESTADOS                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  [1] DEFAULT (Sin seleccionar)                                    │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  A) Vendo todo para evitar perder más                      │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Border: navy600, Background: transparent                        │
│                                                                   │
│  [2] SELECTED (Seleccionada por usuario)                          │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  B) Vendo la mitad y espero                               │  │
│  │  ──────────────────────────────────────────────────────── │  │
│  │  ✓                                                    │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Border: gold500, Background: navy700 con tint                   │
│                                                                   │
│  [3] CORRECT (Después de verificar — correcta)                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  C) No hago nada, sigo mi estrategia                     │  │
│  │  ──────────────────────────────────────────────────────── │  │
│  │  ✅ Correcto                                              │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Border: success, Background: successLight/10%, check verde       │
│                                                                   │
│  [4] INCORRECT (Después de verificar — incorrecta)                │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  A) Vendo todo para evitar perder más                     │  │
│  │  ──────────────────────────────────────────────────────── │  │
│  │  ❌ Incorrecto                                             │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Border: error, Background: errorLight/10%, X roja                │
│  Strike-through sutil en el texto                                │
│                                                                   │
│  [5] DISABLED (Después de verificar — no era la seleccionada)   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │  D) Compro más a precios bajos                            │  │
│  │  (Muted, no interactive)                                   │  │
│  └───────────────────────────────────────────────────────────┘  │
│  Opacity: 0.5                                                    │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 6.4 ProgressBar — Estados

```
┌─────────────────────────────────────────────────────────────────┐
│                  PROGRESS BAR — VARIANTES                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  [1] DEFAULT (0%)                                                 │
│  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  0%        │
│                                                                   │
│  [2] PARTIAL (Entre 1-99%)                                        │
│  ████████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  45%        │
│                                                                   │
│  [3] COMPLETE (100%)                                             │
│  ████████████████████████████████████████████████████████  100%   │
│  Gradiente: gold → success                                        │
│                                                                   │
│  [4] ANIMATED (Animación de incremento)                           │
│  ████████████→ (con easing animation)                           │
│  Duration: 500ms ease-out                                         │
│                                                                   │
│  VARIANTES DE TAMAÑO:                                              │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  Small: 4px height (inline, chips)                        │   │
│  │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  thin      │   │
│  └───────────────────────────────────────────────────────────┘   │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  Medium: 8px height (cards, default)                      │   │
│  │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░            │   │
│  └───────────────────────────────────────────────────────────┘   │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  Large: 12px height (hero, certificates)                 │   │
│  │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░            │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 6.5 Button — Estados

```
┌─────────────────────────────────────────────────────────────────┐
│                       BUTTON — ESTADOS                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  [1] PRIMARY BUTTON (CTA principal)                              │
│                                                                   │
│  DEFAULT:                                                         │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │                                                         │    │
│  │              [ CONTINUAR LECCIÓN → ]                    │    │
│  │                                                         │    │
│  └─────────────────────────────────────────────────────────┘    │
│  Background: goldGradient, Text: navy, shadowMd                   │
│                                                                   │
│  PRESSED:                                                         │
│  (scale 0.98, shadowSm, brightness -10%)                        │
│                                                                   │
│  DISABLED:                                                        │
│  (opacity 0.5, no shadow, no interactions)                      │
│                                                                   │
│  LOADING:                                                         │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │                    ████ (spinner)                       │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [2] SECONDARY BUTTON                                             │
│                                                                   │
│  DEFAULT:                                                         │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │                                                         │    │
│  │              [ VOLVER AL CURSO ]                        │    │
│  │                                                         │    │
│  └─────────────────────────────────────────────────────────┘    │
│  Background: transparent, Border: gold500, Text: gold            │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [3] ICON BUTTON                                                  │
│                                                                   │
│  DEFAULT:                                                         │
│  ┌────┐                                                          │
│  │ 🔔 │  44x44px, border-radius: 22px                          │
│  └────┘                                                          │
│  Background: transparent, Icon: textSecondary                     │
│                                                                   │
│  PRESSED:                                                         │
│  Background: navy600                                               │
│                                                                   │
│  WITH NOTIFICATION:                                               │
│  ┌────┐                                                          │
│  │ 🔔 │ + roño rojo con número                                  │
│  └────┘                                                          │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

════════════════════════════════════════════════════════════════════

## 7. SISTEMA DE ANIMACIONES

### 7.1 Animation Tokens

```dart
// ═══════════════════════════════════════════════════════════
// VERTIX ACADEMY — ANIMATION SYSTEM
// ═══════════════════════════════════════════════════════════

// DURATIONS
const Duration durationInstant = Duration(milliseconds: 0);
const Duration durationFast = Duration(milliseconds: 150);
const Duration durationNormal = Duration(milliseconds: 300);
const Duration durationSlow = Duration(milliseconds: 500);
const Duration durationCelebration = Duration(milliseconds: 800);
const Duration durationConfetti = Duration(milliseconds: 2000);

// CURVES
const Curve curveDefault = Curves.easeInOut;
const Curve curveEnter = Curves.easeOut;
const Curve curveExit = Curves.easeIn;
const Curve curveBounce = Curves.elasticOut;
const Curve curveSnap = Curves.easeOutBack;

// STAGGER DELAYS (para listas animadas)
const Duration staggerShort = Duration(milliseconds: 50);
const Duration staggerNormal = Duration(milliseconds: 100);
const Duration staggerLong = Duration(milliseconds: 150);
```

### 7.2 Micro-animaciones de Feedback

```
┌─────────────────────────────────────────────────────────────────┐
│              FEEDBACK ANIMATIONS — SPECIFICATIONS               │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  [1] CHECKMARK ANIMATION (Lección completada)                    │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Al marcar lección como completada                      │
│  Duration: 600ms total                                            │
│                                                                   │
│  Secuencia:                                                       │
│  1. (0-200ms) Círculo se expande desde 0 a 1 (scale)             │
│     Curve: easeOutBack                                            │
│  2. (100-300ms) Checkmark aparece con draw animation             │
│     Curve: easeOut                                                │
│     Icon: ✅ (stroke animation)                                   │
│  3. (200-500ms) Shake sutil de celebración                       │
│     Rotation: -5° → 5° → 0°                                       │
│     Duration per shake: 100ms                                     │
│  4. (300-600ms) XP badge sube y fade out                         │
│     "+30 XP" float up 20px, opacity 1→0                          │
│                                                                   │
│  Sound: (opcional) soft "pop" or "ding"                          │
│  Haptic: medium impact                                           │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [2] PROGRESS BAR ANIMATION                                       │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Cambio de porcentaje de progreso                       │
│  Duration: 500ms                                                  │
│  Curve: easeOutCubic                                              │
│                                                                   │
│  El fill de la barra crece desde el valor anterior               │
│  al nuevo valor con interpolación suave.                         │
│                                                                   │
│  Si llega a 100%:                                                 │
│  - Flash de color (gold → success → gold)                         │
│  - Pulse animation en el porcentaje                               │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [3] XP GAIN ANIMATION                                            │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Ganar XP por cualquier acción                           │
│  Duration: 1000ms total                                           │
│                                                                   │
│  Secuencia:                                                       │
│  1. Badge "+XX XP" aparece cerca del trigger                      │
│  2. (0-400ms) Float upward 30px mientras fade in                   │
│  3. (400-700ms) Pausa en el aire                                 │
│  4. (700-1000ms) Fly toward XP counter en header, fade out        │
│                                                                   │
│  Color: xpGold (#FFD700) con glow sutil                          │
│  Font: fontMono, fontBold, textMd                                │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [4] STREAK FIRE ANIMATION                                        │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Incremento de streak                                    │
│  Duration: loop continuo (cuando está activo)                    │
│                                                                   │
│  Loop animation ( flame icon):                                    │
│  - Scale: 1.0 → 1.1 → 1.0 (1s loop)                               │
│  - Rotation: -2° → 2° → -2° (0.8s loop)                          │
│  - Color shift: gold500 → streakOrange → gold500                 │
│                                                                   │
│  Si streak se rompe (0):                                          │
│  - Llama se extingue (scale 1→0, opacity 1→0)                     │
│  - 500ms                                                          │
│  - Icon cambia a "💤" (dormido)                                   │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [5] LEVEL UP ANIMATION                                           │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Al alcanzar nuevo nivel                                 │
│  Duration: 1500ms total                                           │
│                                                                   │
│  Secuencia:                                                       │
│  1. (0-300ms) Screen se oscurece (overlay fade in)               │
│  2. (200-600ms) Modal entra desde abajo con bounce                │
│  3. (400-800ms) Número de nivel hace count-up animation          │
│  4. (600-1000ms) Badge/icon aparece con scale + glow             │
│  5. (800-1200ms) Partículas doradas alrededor                     │
│  6. (1200-1500ms) Botón "Genial!" pulse                           │
│  7. Tap → (0-300ms) Modal sale hacia abajo, overlay fade out     │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [6] QUIZ CORRECT ANSWER ANIMATION                                │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Respuesta correcta verificada                           │
│  Duration: 500ms                                                  │
│                                                                   │
│  1. (0-150ms) Borde de opción se pone verde                       │
│  2. (100-300ms) Fondo verde fade in                              │
│  3. (150-350ms) Checkmark aparece con bounce                      │
│  4. (300-500ms) "+5 XP" aparece y float up                       │
│  5. Haptic: light impact                                          │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [7] QUIZ INCORRECT ANSWER ANIMATION                              │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Respuesta incorrecta verificada                         │
│  Duration: 500ms                                                  │
│                                                                   │
│  1. (0-150ms) Borde de opción se pone rojo                        │
│  2. (100-300ms) Fondo rojo fade in                                │
│  3. (150-350ms) X aparece                                          │
│  4. (300-500ms) Shake horizontal (3x)                              │
│  5. Correct answer se highlight (border verde)                    │
│  6. Haptic: error pattern (3 short bursts)                        │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [8] CONFETTI CELEBRATION                                         │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Curso completado, level up, achievement unlock         │
│  Duration: 2000ms                                                 │
│                                                                   │
│  Partículas: 50-100                                               │
│  Colores: confettiColors (gold, success, pink, blue, purple)     │
│  Physics: Gravity simulation, random velocity, rotation          │
│                                                                   │
│  Emisión: Desde arriba de la pantalla                             │
│  Pattern: Burst uniforme o directed hacia el centro              │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [9] SKELETON SHIMMER                                             │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Trigger: Loading state                                           │
│  Duration: continuous loop                                        │
│                                                                   │
│  Gradient: navy800 → navy700 → navy800                            │
│  Direction: Left to right                                         │
│  Duration per cycle: 1500ms                                      │
│                                                                   │
│  Áreas con skeleton:                                             │
│  - Course cards                                                   │
│  - Lesson tiles                                                   │
│  - Progress stats                                                 │
│  - Video thumbnail placeholder                                    │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [10] MODAL/BOTTOM SHEET ENTER                                    │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Modal (center):                                                  │
│  - Scale: 0.95 → 1.0 (200ms, easeOutBack)                        │
│  - Opacity: 0 → 1 (200ms)                                        │
│  - Overlay: backgroundOverlay fade in (200ms)                     │
│                                                                   │
│  Bottom Sheet:                                                    │
│  - TranslateY: screenHeight → finalPosition (300ms, easeOut)     │
│  - Overlay: backgroundOverlay fade in (200ms)                    │
│  - Handle bar aparece con fade (150ms delay)                      │
│                                                                   │
│  Modal/Bottom Sheet Exit:                                         │
│  - Reverse de enter, 150ms (más rápido que enter)                 │
│  - Curve: easeIn                                                  │
│                                                                   │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  [11] PAGE TRANSITIONS                                            │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Screen → Screen:                                                 │
│  - Push: New screen slide from right (300ms)                      │
│  - Pop: Old screen slide to right (250ms)                        │
│  - Curve: easeInOut                                               │
│                                                                   │
│  Modal → Screen:                                                  │
│  - Modal dismiss: slide down + fade (250ms)                      │
│  - Background screen stays in place                              │
│                                                                   │
│  Tab navigation:                                                 │
│  - Crossfade entre tabs (200ms)                                   │
│  - No slide (más fluido)                                          │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 7.3 Motion Principles

```
┌─────────────────────────────────────────────────────────────────┐
│                   MOTION DESIGN PRINCIPLES                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  1. PURPOSEFUL                                                    │
│     Cada animación debe comunicar algo:                          │
│     - Progreso (bar growing)                                     │
│     - Confirmación (checkmark)                                  │
│     - Error (shake, red)                                         │
│     - Reward (confetti, XP float)                                │
│     Nunca animar solo por "verse cool"                           │
│                                                                   │
│  2. QUICK                                                         │
│     Micro-interactions│     Micro-interactions deben ser ≤ 300ms                         │
│     Feedback inmediato: ≤ 100ms                                  │
│     Evitar delays antes de animaciones                           │
│                                                                   │
│  3. NATURAL                                                       │
│     Usar physics-based cuando sea posible:                        │
│     - Bounce para elementos que "llegan"                        │
│     - Ease-out para entradas                                     │
│     - Ease-in para salidas                                       │
│     - Gravity para partículas                                     │
│                                                                   │
│  4. ACCESSIBLE                                                   │
│     - Reducir/eliminar movimiento si prefers-reduced-motion      │
│     - Mantener elementos persistentes visibles durante transicion│
│     - No depender solo de color para comunicar estado            │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 8. COMPONENTES UI — ESPECIFICACIONES COMPLETAS

### 8.1 CourseCard Component

```dart
// ═══════════════════════════════════════════════════════════
// COURSE CARD COMPONENT
// ═══════════════════════════════════════════════════════════

class CourseCard extends StatelessWidget {
  final Course course;
  final CourseProgress? progress;
  final VoidCallback? onTap;
  
  // Visual Properties
  // - Width: Full width - 32px (screen padding)
  // - Height: Auto (content-based)
  // - Border radius: 16px
  // - Background: backgroundCard
  // - Shadow: shadowSm
  // - Padding: 16px
  
  // States:
  // - Default: Navy border
  // - Hover/Pressed: Gold border, shadowMd, scale 1.02
  // - Completed: Success accent, checkmark badge
  // - Locked: Opacity 0.6, lock icon overlay
  
  // Layout:
  // ┌─────────────────────────────────────────────┐
  // │ [IMAGE]    │ Title                           │
  // │  80x80     │ Subtitle                        │
  // │  rounded   │ Meta: lessons, time, level      │
  // │            │ Progress bar                    │
  // │            │ Status badges                  │
  // └─────────────────────────────────────────────┘
}
```

**Especificaciones visuales:**

| Property | Value |
|----------|-------|
| Width | screenWidth - 32px |
| Image size | 80x80px |
| Image border radius | 12px |
| Card border radius | 16px |
| Card padding | 16px |
| Gap between elements | 12px |
| Progress bar height | 8px |
| Shadow | shadowSm (4px blur, 0, 2 offset) |

---

### 8.2 LessonTile Component

```dart
// ═══════════════════════════════════════════════════════════
// LESSON TILE COMPONENT
// ═══════════════════════════════════════════════════════════

class LessonTile extends StatelessWidget {
  final Lesson lesson;
  final LessonProgress? progress;
  final bool isLocked;
  final VoidCallback? onTap;
  
  // Height: 72px
  // Border radius: 12px
  // Background: isCurrent ? navy700 : navy800
  
  // Layout:
  // ┌─────────────────────────────────────────────┐
  // │ # │ Title                      │ Time │ → │
  // │   │ Type icon + Level badge     │      │   │
  // │   │ [Progress bar if in progress]        │   │
  // └─────────────────────────────────────────────┘
}
```

**Estados visuales:**

| Estado | Background | Title Color | Border | Extra |
|--------|------------|-------------|--------|-------|
| Not Started | navy800 | textPrimary | none | — |
| In Progress | navy700 | textPrimary | gold500 left (3px) | "ACTUAL" badge |
| Completed | navy800 | textTertiary | none | ✅ checkmark |
| Locked | navy800 | textTertiary | none | 🔒 overlay, opacity 0.6 |

---

### 8.3 VideoPlayerPlaceholder Component

```dart
// ═══════════════════════════════════════════════════════════
// VIDEO PLAYER PLACEHOLDER
// ═══════════════════════════════════════════════════════════

class VideoPlayerPlaceholder extends StatelessWidget {
  final String thumbnailUrl;
  final Duration duration;
  final Duration watchedTime;
  final VoidCallback? onTap;
  
  // Aspect ratio: 16:9
  // Border radius: 16px
  // Background: Thumbnail image with overlay gradient
  
  // Layout:
  // ┌─────────────────────────────────────────────┐
  // │                                             │
  // │            [VIDEO THUMBNAIL]                │
  // │                                             │
  // │         ┌───────────────────┐               │
  // │         │     ▶️            │               │
  // │         │   Play button     │               │
  // │         └───────────────────┘               │
  // │                                             │
  // │  ─────────────────────────────────────────  │
  // │  Progress: ████████░░░░░░░░░░░░░░░░░░  │
  // │  10:23 / 12:00                             │
  // └─────────────────────────────────────────────┘
}
```

**Controles de video:**

| Control | Posición | Acción |
|---------|----------|--------|
| Play/Pause | Center | Toggle playback |
| Progress bar | Bottom | Scrub, show time |
| Time display | Bottom left | Current / Total |
| Volume | Bottom left | Toggle mute |
| Playback speed | Bottom center | 1x, 1.5x, 2x |
| Subtitles | Bottom right | Toggle CC |
| Settings | Bottom right | Quality, fullscreen |
| Fullscreen | Top right | Toggle mode |

---

### 8.4 QuizOption Component

```dart
// ═══════════════════════════════════════════════════════════
// QUIZ OPTION COMPONENT
// ═══════════════════════════════════════════════════════════

class QuizOption extends StatelessWidget {
  final String text;
  final String prefixLetter; // A, B, C, D
  final bool isSelected;
  final QuizOptionState state; // .default, .selected, .correct, .incorrect, .disabled
  final VoidCallback? onTap;
}

// Height: ~72px (auto)
// Border radius: 12px
// Border: 2px
// Padding: 16px

// States según tabla en sección 6.3
```

---

### 8.5 ProgressRing Component

```dart
// ═══════════════════════════════════════════════════════════
// PROGRESS RING COMPONENT (para stats)
// ═══════════════════════════════════════════════════════════

class ProgressRing extends StatelessWidget {
  final double progress; // 0.0 - 1.0
  final double size; // default 64px
  final double strokeWidth; // default 6px
  final Color? progressColor; // default gold500
  final Color? backgroundColor; // default navy600
  final Widget? center; // Content in center
}

// Usage:
// ┌─────────────┐
// │    ┌───┐    │
// │    │75%│    │
// │    └───┘    │
// │   (ring)   │
// └─────────────┘
```

---

### 8.6 CertificateBadge Component

```dart
// ═══════════════════════════════════════════════════════════
// CERTIFICATE BADGE COMPONENT
// ═══════════════════════════════════════════════════════════

class CertificateBadge extends StatelessWidget {
  final String courseName;
  final DateTime issuedDate;
  final String verificationCode;
  final VoidCallback? onShare;
  final VoidCallback? onDownload;
  
  // Diseño tipo certificado pequeño
  // - Aspect ratio: 1.4:1 (landscape)
  // - Max width: 280px
  // - Border: gold gradient
  // - Background: gradient navy
  // - Logo VERTIX top center
  // - Course name center
  // - Date + code bottom
}
```

---

### 8.7 XPBadge Component

```dart
// ═══════════════════════════════════════════════════════════
// XP BADGE COMPONENT
// ═══════════════════════════════════════════════════════════

class XPBadge extends StatelessWidget {
  final int xp;
  final XPBadgeSize size; // .small, .medium, .large
  
  // Colores:
  // Background: xpGold con 20% opacity
  // Border: xpGold
  // Text: xpGold
  
  // Tamaños:
  // Small: 24px height, textSm, inline uso
  // Medium: 32px height, textMd, lists
  // Large: 48px height, textLg, modals
}
```

---

### 8.8 StreakBadge Component

```dart
// ═══════════════════════════════════════════════════════════
// STREAK BADGE COMPONENT
// ═══════════════════════════════════════════════════════════

class StreakBadge extends StatelessWidget {
  final int days;
  final bool isActive; // true = fire, false = dormant
  final VoidCallback? onTap;
  
  // Cuando isActive:
  // - Icon: 🔥 con animación de llama
  // - Glow: fireGlow shadow
  // - Color: streakOrange → gold gradient
  
  // Cuando isDormant:
  // - Icon: 💤
  // - Sin glow
  // - Color: textTertiary
}
```

---

### 8.9 LevelBadge Component

```dart
// ═══════════════════════════════════════════════════════════
// LEVEL BADGE COMPONENT
// ═══════════════════════════════════════════════════════════

class LevelBadge extends StatelessWidget {
  final AcademyLevel level;
  final bool showXp; // Mostrar XP actual / siguiente
  
  // Diseño:
  // - Pill shape, border radius 20px
  // - Background: level color con 20% opacity
  // - Border: level color
  // - Icon según nivel (🏆, 🎓, ⭐, etc.)
  // - Text: nivel actual
  // - Subtext: XP progress opcional
}
```

---

### 8.10 CtaBanner Component

```dart
// ═══════════════════════════════════════════════════════════
// CTA BANNER COMPONENT (para CTAs en lecciones)
// ═══════════════════════════════════════════════════════════

class CtaBanner extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final CtaType type; // .primary, .secondary
  final VoidCallback? onTap;
  final VoidCallback? onDismiss; // X para cerrar
  
  // Diseño:
  // - Background: gradient de navy a navy700
  // - Border: goldGradient top (2px)
  // - Padding: 20px
  // - Shadow: shadowMd
  // - Corner radius: 16px
  // - Max width: screenWidth - 32px
}
```

---

## 9. SISTEMA DE GAMIFICACIÓN

### 9.1 XP System

```
┌─────────────────────────────────────────────────────────────────┐
│                    XP REWARDS TABLE                              │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ACTION                              XP REWARD   NOTES          │
│  ─────────────────────────────────────────────────────────────   │
│                                                                   │
│  Completar lección video                 +20    Ver >90% del   │
│  Completar lección texto                 +15    Scroll al final │
│  Completar quiz (cualquier score)        +30    —               │
│  Quiz score 100% (perfecto)              +50    Bonus           │
│  Completar curso                        +100    —               │
│  Compartir lección                      +5    Por share       │
│  Primer login diario (streak)           +10    —               │
│  Completar perfil (quiz riesgo)          +20    —               │
│  Certificado generado                    +25    —               │
│  Referir amigo (que completa 1 lección)  +50    V2               │
│                                                                   │
│  PENALTIES (restar XP):                                           │
│  ─────────────────────────────────────────────────────────────   │
│  Racha rompida                         -50%    Del total streak │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 9.2 Level System

```
┌─────────────────────────────────────────────────────────────────┐
│                    LEVEL PROGRESSION                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  LEVEL │ NAME                    │ XP REQUIRED │ UNLOCKS        │
│  ──────┼─────────────────────────┼─────────────┼─────────────   │
│     0  │ Observador              │      0      │ Lecciones basic│
│     1  │ Curioso                  │    100      │ Guardar, quiz │
│     2  │ Inversionista Principiante│    300      │ Talleres      │
│     3  │ Aprendiz                 │    600      │ Cursos inter. │
│     4  │ Inversionista Intermedio │  1,000      │ Estrategias   │
│     5  │ Trader en Desarrollo     │  1,500      │ Badges        │
│     6  │ Inversionista Avanzado   │  2,500      │ Leaderboard   │
│     7  │ Experto en Portafolios   │  4,000      │ Certs premium │
│     8  │ Maestro Financiero        │  6,000      │ Comunidad VIP │
│     9  │ Gurú de la Inversión      │ 10,000      │ Mentor match  │
│                                                                   │
│  NOTES:                                                          │
│  - XP es acumulativo (no se pierde al subir nivel)              │
│  - Cada nivel tiene badge único con icon                         │
│  - Nivel se muestra en header y profile                         │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 9.3 Streak System

```
┌─────────────────────────────────────────────────────────────────┐
│                    STREAK SYSTEM                                 │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  DEFINICIÓN:                                                      │
│  - Contador de días CONSECUTIVOS con al menos 1 lección        │
│  - Se resetea a 0 si no hay actividad en 24h (medianoche UTC)  │
│                                                                   │
│  MILESTONES:                                                      │
│  - 3 días: +1 bonus XP por lección                             │
│  - 7 días: Badge "Semana perfecta"                              │
│  - 14 días: +2 bonus XP por lección                            │
│  - 30 días: Badge "Mes de fuego" + certificado especial         │
│  - 100 días: Legend badge                                       │
│                                                                   │
│  STREAK SAFE (V2):                                                │
│  - 1 streak freeze por mes (protege 1 día sin actividad)         │
│  - Se gana con 7 días perfectos previos                          │
│                                                                   │
│  STREAK DISPLAY:                                                 │
│  🔥 5 días — Con animación de llama cuando está activo        │
│  💤 0 días — Cuando se rompió la racha                         │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 9.4 Achievement Badges

```
┌─────────────────────────────────────────────────────────────────┐
│                    ACHIEVEMENT SYSTEM                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  BADGE              │ CRITERIA                    │ ICON        │
│  ──────────────────┼─────────────────────────────┼───────────  │
│  Primeros Pasos     │ Completar 1 lección          │ 👶          │
│  El Camino Inicia   │ Completar 1 curso           │ 🚀          │
│  Lect voraz         │ Completar 5 lecciones        │ 📚          │
│  completionist       │ Completar 3 cursos          │ 🏆          │
│  Quiz Master         │ 10 quizzes con 80%+         │ 🧠          │
│  Perfect Score       │ 5 quizzes con 100%          │ 💯          │
│  Dedicado            │ 7 días seguidos              │ 💪          │
│  Mes de Fuego        │ 30 días seguidos             │ 🔥          │
│  Leyenda             │ 100 días seguidos            │ 👑          │
│  Explorador          │ Ver 3 tipos de cursos       │ 🗺️         │
│  Empezando           │ Perfil completado           │ 📝          │
│  Certificado         │ 1 certificado                │ 🎓          │
│  Coleccionista       │ 5 certificados               │ 🏅          │
│  Guía Amiga          │ Compartir 10 lecciones       │ 🤝          │
│  Mentor              │ Referir 3 amigos             │ 🌟          │
│                                                                   │
│  BADGE TIERS:                                                     │
│  Bronze: Primeros logros (fáciles)                              │
│  Silver: Logros intermedios                                      │
│  Gold: Logros difíciles/completistas                            │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 9.5 Leaderboard (V2)

```
┌─────────────────────────────────────────────────────────────────┐
│                    LEADERBOARD SYSTEM                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  PERIODS:                                                        │
│  - Daily: Top learners de hoy                                    │
│  - Weekly: Top learners de esta semana (RESET Mondays)          │
│  - Monthly: Top learners del mes                                │
│  - All-time: Top overall                                         │
│                                                                   │
│  RANKING DISPLAY:                                                │
│  1. 🥇 @username — XP — [lecciones count]                        │
│  2. 🥈 @username — XP — [lecciones count]                        │
│  3. 🥉 @username — XP — [lecciones count]                        │
│  ...                                                             │
│  47. [Tu posición] — @username — XP — [lecciones]               │
│                                                                   │
│  FILTERS:                                                        │
│  - Global (todos)                                               │
│  - Por país (🇪🇨, 🇲🇽, 🇨🇴, etc.)                               │
│  - Por curso                                                    │
│                                                                   │
│  REWARDS (V2):                                                   │
│  - Top 10 weekly: Badge especial en profile                     │
│  - Top 1 monthly: 1-on-1 con Mauri (raffle si hay empate)       │
│                                                                   │
│  PRIVACY:                                                        │
│  - Usuarios pueden ocultar su nombre (anonymous mode)            │
│  - Leaderboard es opt-in                                         │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 10. ACCESSIBILITY (A11Y)

### 10.1 Color Contrast

```
┌─────────────────────────────────────────────────────────────────┐
│                    CONTRAST REQUIREMENTS                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  TEXT TYPE           │ MIN RATIO │ OUR VALUES                   │
│  ────────────────────┼───────────┼────────────────────────────  │
│  Normal text (<18px) │   4.5:1   │ textPrimary/bg: 21:1 ✓     │
│  Large text (≥18px)  │    3:1    │ textLg/bg: 21:1 ✓         │
│  UI components       │    3:1    │ gold500/navy: 7:1 ✓       │
│  Focus indicators    │    3:1    │ gold400/navy: 6:1 ✓       │
│                                                                   │
│  NEVER USE:                                                        │
│  - textTertiary on background for important info                │
│  - error alone (always with icon + text)                        │
│  - success alone (always with icon)                              │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 10.2 Touch Targets

```
┌─────────────────────────────────────────────────────────────────┐
│                    TOUCH TARGETS                                 │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  MINIMUM: 44x44px (Apple) / 48x48dp (Material)                  │
│  RECOMMENDED: 48x48px minimum                                    │
│                                                                   │
│  Our implementation:                                             │
│  - Buttons: 56px height (exceeds minimum)                       │
│  - List items: 56-64px height                                   │
│  - Icon buttons: 44x44px with 48px hitbox                       │
│  - Checkboxes: 24x24px visual, 44px+ touch area                │
│  - Quiz options: full-width tap area                             │
│                                                                   │
│  SPACING BETWEEN TOUCH TARGETS:                                 │
│  Minimum: 8px                                                    │
│  Recommended: 12px+                                              │
│  Our implementation: 12px between lesson tiles                  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 10.3 Screen Reader Support

```dart
// ═══════════════════════════════════════════════════════════
// SEMANTIC LABELS
// ═══════════════════════════════════════════════════════════

// Course Card
Semantics(
  label: 'Curso Fundamentos de Inversión, 4 de 5 lecciones completadas',
  hint: 'Toca dos veces para abrir',
  button: true,
);

// Lesson Tile
Semantics(
  label: 'Lección 3, Perfiles de Riesgo, en progreso, 12 minutos',
  hint: 'Toca dos veces para continuar',
  button: true,
);

// Quiz Option  
Semantics(
  label: 'Opción A: Vendo todo para evitar perder más',
  selected: isSelected,
  hint: 'Toca dos veces para seleccionar',
  button: true,
);

// Progress Bar
Semantics(
  label: 'Progreso del curso: 80 por ciento',
  value: 80,
  maxValue: 100,
);

// XP Badge
Semantics(
  label: '450 puntos de experiencia',
  readableLevel: 'Nivel 3, Aprendiz',
);
```

### 10.4 Video Accessibility

```
┌─────────────────────────────────────────────────────────────────┐
│                    VIDEO ACCESSIBILITY                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  SUBTÍTULOS (CC):                                                │
│  - Toggle en controles de video                                  │
│  - Default: ON para contenido en español                         │
│  - Estilo: Font size mínimo 16px, background semi-transparente  │
│  - Posición: Bottom 10% del video                               │
│                                                                   │
│  TRANSCRIPCIONES:                                                 │
│  - Link debajo del video: "Ver transcripción completa"           │
│  - Modal con texto completo de la lección                       │
│  - Búsqueda dentro de transcripción                             │
│  - Highlight del texto actual sincronizado con video             │
│                                                                   │
│  VELOCIDAD DE VIDEO:                                             │
│  - Opciones: 0.5x, 0.75x, 1x, 1.25x, 1.5x, 2x                   │
│  - Default: 1x                                                   │
│  - Persistencia: Guardar preferencia del usuario                 │
│                                                                   │
│  AUDIO DESCRIPTION (V2):                                         │
│  - Para lecciones importantes, audio description track          │
│  - Describe gráficos, datos en pantalla                          │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 10.5 Reduced Motion

```dart
// ═══════════════════════════════════════════════════════════
// REDUCED MOTION SUPPORT
// ═══════════════════════════════════════════════════════════

// Check preference
final prefersReducedMotion = MediaQuery.of(context).reduceMotion;

// If true, replace:
// - Checkmark animation → instant check
// - Progress bar → instant update (no animation)
// - XP float → static "+30 XP" badge
// - Confetti → simple fade-in celebration
// - Level up modal → no animation, just show
// - Page transitions → instant (no slide)

// Keep functional (no animation means no info loss):
// - Touch feedback (ripple) — importante para a11y
// - Focus indicators
// - Loading states
```

### 10.6 Text Scaling

```
┌─────────────────────────────────────────────────────────────────┐
│                    TEXT SCALING SUPPORT                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  Soportar hasta 200% text size sin breaking layout                │
│                                                                   │
│  TEXT OVERFLOW STRATEGIES:                                       │
│  - Titles: Ellipsis después de 2 líneas                         │
│  - Body: Scroll si necesario                                     │
│  - Buttons: Min width para evitar truncation                     │
│  - Chips/Tags: Max width con ellipsis                             │
│                                                                   │
│  TESTING:                                                        │
│  - Probar con Accessibility Inspector (iOS)                     │
│  - Probar con TalkBack (Android)                                │
│  - Probar con 200% zoom en Settings                              │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 11. PATRONES DE INTERACCIÓN MÓVIL

### 11.1 Gesture Support

```
┌─────────────────────────────────────────────────────────────────┐
│                    GESTURE INTERACTIONS                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  VIDEO PLAYER:                                                   │
│  - Tap center: Play/Pause                                       │
│  - Double tap left: Rewind 10s                                   │
│  - Double tap right: Forward 10s                                 │
│  - Horizontal swipe: Seek through video                          │
│  - Pinch: Zoom (if applicable)                                    │
│  - Long press: Show playback speed options                       │
│                                                                   │
│  LESSON LIST:                                                    │
│  - Vertical scroll: Navigate lessons                             │
│  - Pull down: Refresh (if applicable)                            │
│  - Long press on lesson: Quick actions (save, share)              │
│                                                                   │
│  QUIZ:                                                           │
│  - Tap option: Select                                           │
│  - Swipe up on completed quiz: View results                      │
│                                                                   │
│  CARDS:                                                          │
│  - Tap: Open detail                                             │
│  - Long press: Show options menu (share, save)                    │
│                                                                   │
│  HORIZONTAL LISTS:                                               │
│  - Horizontal swipe: Scroll through items                       │
│  - Edge swipe: Navigate back (iOS)                               │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 11.2 Pull to Refresh

```
┌─────────────────────────────────────────────────────────────────┐
│                    PULL TO REFRESH                                │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  LOCATIONS:                                                      │
│  - Academy Home: Pull down on content                           │
│  - Courses List: Pull down on content                           │
│  - Saved lessons: Pull down on content                          │
│  - Leaderboard: Pull down on content                            │
│                                                                   │
│  IMPLEMENTATION:                                                 │
│  - Trigger threshold: 80px pull                                 │
│  - Indicator: VERTIX logo or custom spinner                     │
│  - Color: gold500 spinner                                        │
│  - Action: Refresh progress, sync user data                     │
│  - Success: Show "Actualizado" toast                             │
│  - Failure: Show error, allow retry                              │
│                                                                   │
│  DO NOT USE:                                                     │
│  - Video lesson screen (would conflict with seek)                │
│  - Quiz screen (would conflict with scroll answers)              │
│  - Progress screen stats (use refresh button instead)           │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 11.3 Swipe Back Navigation

```
┌─────────────────────────────────────────────────────────────────┐
│                    SWIPE BACK (iOS STYLE)                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ENABLED:                                                        │
│  - All screens except: Video player (conflicts with seek)       │
│  - Quiz questions (conflicts with answer selection)             │
│  - Modal sheets (use dismiss gesture instead)                    │
│                                                                   │
│  BEHAVIOR:                                                       │
│  - Swipe from left edge: Go back                                │
│  - Progress indicator shows swipe progress                       │
│  - Threshold: 30% of screen width to commit                      │
│  - Below threshold: Spring back                                  │
│  - Above threshold: Complete navigation                          │
│                                                                   │
│  ANDROID:                                                        │
│  - Use system back button                                       │
│  - On Android 10+: Gesture navigation supported                │
│  - No conflict with app gestures (proper edge exclusion zones)  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 11.4 Bottom Sheet Patterns

```
┌─────────────────────────────────────────────────────────────────┐
│                    BOTTOM SHEET PATTERNS                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  USE FOR:                                                        │
│  - Lesson options (share, save, report)                          │
│  - Course options (share, certificate)                           │
│  - Video speed selector                                          │
│  - Quiz results detailed breakdown                               │
│  - Filter options (courses, leaderboard)                          │
│                                                                   │
│  SPECS:                                                          │
│  - Corner radius: 24px top corners                               │
│  - Handle bar: 40px width, 4px height, centered, navy500         │
│  - Max height: 70% of screen                                    │
│  - Background: backgroundElevated                                │
│  - Shadow: shadowLg (only top)                                   │
│  - Padding bottom: 34px (safe area)                             │
│                                                                   │
│  ANIMATION:                                                      │
│  - Enter: slide up 300ms easeOut                                │
│  - Exit: slide down 200ms easeIn                                │
│  - Dismissible: drag down past threshold                         │
│                                                                   │
│  CONTENT:                                                        │
│  - Always title at top (what's in the sheet)                    │
│  - Actions as list tiles or buttons                             │
│  - Close button or tap outside to dismiss                        │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 11.5 Empty States

```
┌─────────────────────────────────────────────────────────────────┐
│                    EMPTY STATE PATTERNS                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  SAVED EMPTY:                                                    │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │                                                              │   │
│  │                    ❤️                                      │   │
│  │                                                              │   │
│  │            No tienes guardados                              │   │
│  │                                                              │   │
│  │     Guarda lecciones para verlas después                    │   │
│  │                                                              │   │
│  │     [Explorar cursos →]                                     │   │
│  │                                                              │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│  PROGRESS EMPTY (new user):                                      │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │                                                              │   │
│  │                   🚀                                         │   │
│  │                                                              │   │
│  │         ¡Empieza tu viaje inversionista!                    │   │
│  │                                                              │   │
│  │     Completa lecciones, gana XP y conviértete              │   │
│  │     en un inversionista inteligente.                         │   │
│  │                                                              │   │
│  │     [Empezar primer curso →]                                │   │
│  │                                                              │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│  SEARCH NO RESULTS:                                              │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │                                                              │   │
│  │                   🔍                                       │   │
│  │                                                              │   │
│  │          No encontramos resultados                          │   │
│  │                                                              │   │
│  │     Intenta con otras palabras o explora                   │   │
│  │     nuestros cursos                                         │   │
│  │                                                              │   │
│  │     [Ver todos los cursos →]                                │   │
│  │                                                              │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 11.6 Error States

```
┌─────────────────────────────────────────────────────────────────┐
│                    ERROR STATE PATTERNS                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  GENERIC ERROR:                                                  │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │                                                              │   │
│  │                   ⚠️                                       │   │
│  │                                                              │   │
│  │           Algo salió mal                                   │   │
│  │                                                              │   │
│  │     No pudimos cargar este contenido.                        │   │
│  │     Por favor intenta de nuevo.                             │   │
│  │                                                              │   │
│  │     [Reintentar]                                            │   │
│  │                                                              │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│  NO INTERNET:                                                    │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │                                                              │   │
│  │                   📡                                       │   │
│  │                                                              │   │
│  │           Sin conexión a internet                          │   │
│  │                                                              │   │
│  │     Verifica tu conexión y vuelve a intentarlo.             │   │
│  │     Tu progreso se guardará cuando恢复正常                  │   │
│  │                                                              │   │
│  │     [Reintentar cuando tenga conexión]                      │   │
│  │                                                              │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│  VIDEO LOAD ERROR:                                               │
│  ┌───────────────────────────────────────────────────────────┐   │
│  │  ┌─────────────────────────────────────────────────────┐   │   │
│  │  │                                                      │   │   │
│  │  │              ⚠️ Error al cargar video               │   │   │
│  │  │                                                      │   │   │
│  │  │              [Reintentar]                             │   │   │
│  │  │                                                      │   │   │
│  │  │              [Ver transcripción]                     │   │   │
│  │  │                                                      │   │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 12. MICROCOPY Y TONE OF VOICE

### 12.1 Principios de Copy

```
┌─────────────────────────────────────────────────────────────────┐
│                    TONE OF VOICE PRINCIPLES                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  1. CONFIDENT BUT NOT ARROGANT                                   │
│     "Aprende a invertir" no "Te enseñamos a invertir"           │
│                                                                   │
│  2. DIRECT AND ACTIONABLE                                        │
│     "Empieza aquí" no "Si deseas comenzar, puedes hacer clic"    │
│                                                                   │
│  3. ENCOURAGING WITHOUT BEING CHEESY                             │
│     "¡Bien hecho!" no "¡Eres increíblemente asombroso!"         │
│                                                                   │
│  4. USE "TÚ" NOT "USTED"                                         │
│     Target audience es peers, no formal                          │
│                                                                   │
│  5. SPANISH NATIVE                                              │
│     No translated-from-English feel                              │
│     "Invierte" no "Realiza inversiones"                          │
│                                                                   │
│  6. MAURI'S VOICE                                                │
│     Como si Mauri estuviera hablando                              │
│     "Mauri te explica" en tips                                    │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 12.2 Copy por Escenario

```
┌─────────────────────────────────────────────────────────────────┐
│                    MICROCOPY EXAMPLES                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  LEISON COMPLETE:                                                │
│  Good: "¡Listo! Continúa con la siguiente lección"              │
│  Bad: "Has completado exitosamente esta lección educativa"       │
│                                                                   │
│  QUIZ CORRECT:                                                    │
│  Good: "¡Exacto! Mauri te explica: [reason]"                   │
│  Bad: "Respuesta correcta. El mercado se recupera."             │
│                                                                   │
│  QUIZ INCORRECT:                                                 │
│  Good: "Casi... La respuesta correcta es [X]"                  │
│  Bad: "Incorrecto. Por favor estudie más."                     │
│                                                                   │
│  STREAK LOST:                                                    │
│  Good: "Se rompió tu racha 😔 Pero mañana puedes empezar de nuevo"│
│  Bad: "Su racha de 5 días ha finalizado."                      │
│                                                                   │
│  LEVEL UP:                                                       │
│  Good: "¡Subiste de nivel! Ahora eres [Nombre]"                │
│  Bad: "Felicidades, ha alcanzado el nivel 4."                  │
│                                                                   │
│  COURSE COMPLETE:                                                │
│  Good: "¡Felicidades! Tienes las bases para invertir"          │
│  Bad: "Ha completado el curso Fundamentos de Inversión."        │
│                                                                   │
│  CTA TELEGRAM:                                                   │
│  Good: "¿Listo para la siguiente level? Mauri puede guiarte"    │
│  Bad: "Para más información, contacte a nuestro equipo"         │
│                                                                   │
│  LOCKED CONTENT:                                                 │
│  Good: "Completa [lección] para desbloquear"                   │
│  Bad: "Contenido bloqueado. Requiere prerrequisito."           │
│                                                                   │
│  ERROR:                                                          │
│  Good: "No pudimos cargar. ¿Retry?"                              │
│  Bad: "Error de conexión. Contacte soporte técnico."            │
│                                                                   │
│  LOADING:                                                        │
│  Good: (no text, just skeleton)                                  │
│  Bad: "Cargando contenido, por favor espere..."                 │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 12.3 Labels y Buttons

```
┌─────────────────────────────────────────────────────────────────┐
│                    COMMON COPY LABELS                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  NAVIGATION:                                                     │
│  - "Volver" (back)                                              │
│  - "Cerrar" (close modal)                                        │
│  - "Cancelar"│  NAVIGATION:                                                     │
│  - "Volver" (back)                                              │
│  - "Cerrar" (close modal)                                        │
│  - "Cancelar"                                                     │
│  - "Explorar cursos"                                             │
│  - "Ver todo"                                                    │
│                                                                   │
│  BUTTONS:                                                        │
│  - "Continuar" (primary CTA)                                     │
│  - "Empezar" (iniciar algo nuevo)                               │
│  - "Reintentar" (error states)                                  │
│  - "Guardar" (favorite)                                         │
│  - "Compartir"                                                   │
│  - "Descargar" (certificado)                                      │
│  - "Ver certificado"                                             │
│  - "Contactar a Mauri"                                           │
│  - "Tomar quiz"                                                 │
│  - "Siguiente" / "Anterior"                                     │
│  - "Marcar como completada"                                      │
│                                                                   │
│  SECTIONS:                                                       │
│  - "Tu progreso"                                                 │
│  - "Continuar"                                                   │
│  - "Cursos"                                                      │
│  - "Lecciones recientes"                                         │
│  - "Guardados"                                                   │
│  - "Talleres destacados"                                         │
│  - "Quiz rápido"                                                 │
│  - "Mi progreso"                                                 │
│  - "Top learners"                                                │
│                                                                   │
│  BADGES:                                                         │
│  - "Básico" / "Intermedio" / "Avanzado"                        │
│  - "Gratis" (si hay contenido premium en V2)                   │
│  - "Nuevo" (curso nuevo, badge temporal)                        │
│  - "ACTUAL" (lección en progreso)                               │
│  - "COMPLETADO" / "BLOQUEADO"                                   │
│                                                                   │
│  STATS:                                                          │
│  - "XP" (no traducir)                                           │
│  - "streak" (no traducir)                                       │
│  - "Lecciones completadas"                                       │
│  - "Cursos completados"                                          │
│  - "Tiempo de aprendizaje"                                       │
│  - "Nivel"                                                       │
│                                                                   │
│  TIME FORMATS:                                                   │
│  - "Hace 2 minutos"                                              │
│  - "Hace 1 hora"                                                │
│  - "Hace 3 días"                                                │
│  - "Hace 1 semana"                                              │
│  - "Hoy"                                                        │
│  - "Ayer"                                                       │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 13. CHECKLIST DE IMPLEMENTACIÓN

### 13.1 Pre-Launch (MVP)

```
┌─────────────────────────────────────────────────────────────────┐
│                    PRE-LAUNCH CHECKLIST                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  DESIGN SYSTEM:                                                  │
│  □ Colors implemented in theme                                    │
│  □ Typography styles defined                                     │
│  □ Spacing tokens configured                                     │
│  □ Shadows/elevation defined                                     │
│  □ Animations implemented (or stubbed)                          │
│  □ All states for each component done                           │
│                                                                   │
│  CORE COMPONENTS:                                                │
│  □ CourseCard (all states)                                       │
│  □ LessonTile (all states)                                       │
│  □ VideoPlayerPlaceholder                                       │
│  □ QuizOption (all states)                                       │
│  □ ProgressBar (all sizes)                                       │
│  □ ProgressRing                                                 │
│  □ XPBadge                                                      │
│  □ StreakBadge                                                  │
│  □ LevelBadge                                                   │
│  □ CertificateBadge                                              │
│  □ CtaBanner                                                    │
│  □ BottomSheet base                                              │
│                                                                   │
│  SCREENS:                                                        │
│  □ AcademyHome (all states)                                      │
│  □ CoursesList (with filters)                                    │
│  □ CourseDetail (all lesson states)                             │
│  □ LessonVideo (with controls)                                  │
│  □ LessonText                                                   │
│  □ QuizQuestion (with feedback)                                  │
│  □ QuizResults                                                  │
│  □ ProgressScreen                                                │
│  □ SavedScreen                                                  │
│  □ CertificateScreen                                             │
│                                                                   │
│  NAVIGATION:                                                     │
│  □ Bottom nav bar implemented                                   │
│  □ Screen transitions working                                    │
│  □ Deep links configured                                         │
│  □ Back navigation working                                       │
│  □ Modal presentation correct                                    │
│                                                                   │
│  DATA INTEGRATION:                                               │
│  □ Course data loads correctly                                   │
│  □ Progress tracking functional                                  │
│  □ XP awarded correctly                                          │
│  □ Streak calculated correctly                                   │
│  □ Saved lessons persist                                        │
│  □ Quiz scores calculated correctly                              │
│                                                                   │
│  ANIMATIONS:                                                     │
│  □ Checkmark animation complete                                  │
│  □ Progress bar animation                                        │
│  □ XP float animation                                            │
│  □ Level up modal animation                                      │
│  □ Confetti celebration                                          │
│  □ Skeleton shimmer                                              │
│  □ Reduced motion variants                                       │
│                                                                   │
│  ACCESSIBILITY:                                                  │
│  □ Color contrast ratios verified                                │
│  □ Touch targets minimum 44px                                   │
│  □ Semantic labels on all interactive elements                  │
│  □ Video subtitles toggle working                               │
│  □ Transcripts accessible                                        │
│  □ Video speed options working                                   │
│  □ Text scaling supported (up to 200%)                          │
│                                                                   │
│  ERROR HANDLING:                                                 │
│  □ Empty states designed for all lists                         │
│  □ Error states with retry for all screens                     │
│  □ Loading skeletons shown                                      │
│  □ Offline handling graceful                                     │
│  □ Video error state with fallback                              │
│                                                                   │
│  GAMIFICATION:                                                   │
│  □ XP system wired up                                           │
│  □ Level progression functional                                 │
│  □ Streak tracking correct                                      │
│  □ Achievement badges display                                    │
│  □ Celebration animations trigger correctly                      │
│                                                                   │
│  QUIZZES:                                                        │
│  □ All quiz types working (single/multiple choice)              │
│  □ Feedback displays correctly                                  │
│  □ Score calculation correct                                    │
│  □ Results screen with recommendations                         │
│  □ Profile quiz persists result                                 │
│                                                                   │
│  LEAD GEN:                                                       │
│  □ CTAs in lessons (post-video)                                 │
│  □ CTAs after course completion                                  │
│  □ CTAs after quiz completion                                    │
│  □ Telegram deep link working                                    │
│  □ Lead events tracked                                           │
│                                                                   │
│  PERFORMANCE:                                                    │
│  □ Images optimized and lazy loaded                              │
│  □ Videos load with placeholder first                            │
│  □ List scrolling 60fps                                          │
│  □ Animations don't cause jank                                   │
│  □ App bundle size under limit                                  │
│                                                                   │
│  TESTING:                                                        │
│  □ Unit tests for business logic                                │
│  □ Widget tests for all components                               │
│  □ Integration tests for critical flows                          │
│  □ QA sign-off on all screens                                   │
│  □ Accessibility audit passed                                    │
│  □ Beta testing on real devices                                  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 13.2 Post-Launch V2 Features

```
┌─────────────────────────────────────────────────────────────────┐
│                    V2 FEATURES BACKLOG                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  LEAD BOARD:                                                    │
│  □ Leaderboard screen                                           │
│  □ Weekly/monthly/all-time tabs                                  │
│  □ Country filters                                              │
│  □ Privacy controls (anonymous mode)                             │
│  □ Top learner rewards                                          │
│                                                                   │
│  OFFLINE:                                                        │
│  □ Download lessons for offline                                 │
│  □ Manage downloads (delete, storage info)                       │
│  □ Offline progress sync                                         │
│  □ Offline certificates accessible                               │
│                                                                   │
│  NOTIFICATIONS:                                                  │
│  □ Streak reminders                                             │
│  □ Re-engagement for inactive users                             │
│  □ New content alerts                                           │
│  □ Quiz/achievement celebrations                                 │
│  □ Notification preferences                                      │
│                                                                   │
│  COMMUNITY:                                                     │
│  □ Comments on lessons                                          │
│  □ Discussion threads per course                                 │
│  □ Share progress to stories (screenshot)                       │
│  □ Community badges                                             │
│                                                                   │
│  ADVANCED QUIZZES:                                              │
│  □ Matching questions                                           │
│  □ Ordering questions                                           │
│  □ Interactive charts in quizzes                                 │
│  □ Timed quizzes option                                         │
│  □ Quiz retry with new questions                                │
│                                                                   │
│  PERSONALIZATION:                                                │
│  □ Personalized recommendations based on profile                 │
│  □ "Continue where you left off" smart                          │
│  □ Bookmarks/notations on lessons                              │
│  □ Learning path visualization                                   │
│  □ "What to watch next" suggestions                             │
│                                                                   │
│  ANALYTICS:                                                     │
│  □ Dashboard for content performance                             │
│  □ Funnel visualization (start → complete)                     │
│  │ Quiz completion rate                                         │
│  │ Time per lesson distribution                                 │
│  │ Drop-off points identification                               │
│  □ A/B testing framework for CTAs                              │
│  □ NPS survey integration                                       │
│                                                                   │
│  CERTIFICATES:                                                  │
│  □ PDF generation with proper layout                            │
│  □ QR verification working                                      │
│  □ Share to LinkedIn                                            │
│  □ Printable version                                             │
│  □ Certificates for achievements                                │
│                                                                   │
│  CONTENT MANAGEMENT:                                             │
│  □ CMS for adding new courses                                   │
│  □ Draft/publish workflow                                       │
│  □ Content versioning                                            │
│  □ A/B testing content variations                                │
│  □ Analytics per lesson                                          │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## APPENDIX A: Quick Reference — Animation Durations

```
┌─────────────────────────────────────────────────────────────────┐
│                 ANIMATION QUICK REFERENCE                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  MICRO (feedback, < 200ms):                                      │
│  - Button press: 100ms                                           │
│  - Checkmark appear: 200ms                                      │
│  - Ripple: 300ms                                                 │
│  - Toggle switch: 200ms                                          │
│                                                                   │
│  STANDARD (200-500ms):                                          │
│  - Card hover/press: 150ms                                      │
│  - Progress bar: 500ms                                           │
│  - Modal enter: 300ms                                           │
│  - Page transition: 300ms                                        │
│  - Bottom sheet: 300ms                                           │
│  - Skeleton shimmer: 1500ms loop                                │
│                                                                   │
│  CELEBRATION (500-2000ms):                                      │
│  - XP float: 1000ms                                              │
│  - Level up modal: 1500ms                                       │
│  - Confetti: 2000ms                                             │
│  - Certificate reveal: 800ms                                    │
│                                                                   │
│  CURVES:                                                        │
│  - easeOut: Entradas, expansión                                │
│  - easeIn: Salidas, colapso                                     │
│  - easeInOut: Transiciones suaves                              │
│  - easeOutBack: Overshoot suave (botones, modals)              │
│  - elasticOut: Spring physics (level up)                        │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## APPENDIX B: Color Hex Reference

```
┌─────────────────────────────────────────────────────────────────┐
│                 COLOR HEX QUICK REFERENCE                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  NAVY FAMILY:                                                   │
│  navy900: #0A1628                                               │
│  navy800: #152238                                               │
│  navy700: #1E3A5F                                               │
│  navy600: #2B5278                                               │
│  navy500: #3D6A99                                               │
│                                                                   │
│  GOLD FAMILY:                                                   │
│  gold500: #D4A84B (primary)                                     │
│  gold400: #E5C06E (lighter)                                     │
│  gold300: #F0D590 (highlight)                                   │
│  gold600: #B8923A (darker)                                      │
│  gold700: #9C7A30 (darkest)                                     │
│                                                                   │
│  SEMANTIC:                                                      │
│  success: #22C55E                                               │
│  successLight: #86EFAC                                           │
│  warning: #F59E0B                                               │
│  warningLight: #FCD34D                                           │
│  error: #EF4444                                                 │
│  errorLight: #FCA5A5                                             │
│  info: #3B82F6                                                  │
│                                                                   │
│  GAMIFICATION:                                                  │
│  xpGold: #FFD700                                                │
│  streakOrange: #FF6B35                                          │
│  levelPurple: #8B5CF6                                           │
│  confettiPink: #EC4899                                          │
│  confettiBlue: #06B6D4                                          │
│                                                                   │
│  TEXT:                                                          │
│  textPrimary: #FFFFFF                                            │
│  textSecondary: #B4BCC8                                         │
│  textTertiary: #6B7280                                          │
│  textOnGold: #0A1628                                            │
│                                                                   │
│  BACKGROUND:                                                    │
│  backgroundDark: #0A1628                                         │
│  backgroundCard: #152238                                         │
│  backgroundElevated: #1E3A5F                                    │
│  backgroundInput: #2B3744                                        │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## APPENDIX C: Screen Resolution Reference

```
┌─────────────────────────────────────────────────────────────────┐
│              SCREEN RESOLUTIONS TO TEST                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  iOS:                                                           │
│  - iPhone SE (1st gen): 320x568                                 │
│  - iPhone 8: 375x667                                            │
│  - iPhone 12/13/14: 390x844 (target)                           │
│  - iPhone 12 Pro Max: 428x926                                   │
│  - iPad Mini: 768x1024                                           │
│  - iPad Pro 11": 834x1194                                       │
│  - iPad Pro 12.9": 1024x1366                                   │
│                                                                   │
│  ANDROID:                                                       │
│  - Pixel 3a: 412x732                                             │
│  - Pixel 4a: 393x851                                             │
│  - Pixel 6: 412x915                                              │
│  - Samsung Galaxy S21: 360x800                                  │
│  - Samsung Galaxy S22 Ultra: 480x1024                           │
│  - Redmi Note 10: 394x884                                        │
│  - Various Android tablets: 800x1280+                           │
│                                                                   │
│  TESTING PRIORITY:                                              │
│  1. iPhone 12/13/14 size (target)                               │
│  2. Smaller phones (SE, Pixel 3a)                               │
│  3. Larger phones (Pro Max, S22 Ultra)                          │
│  4. Tablets (optional for MVP)                                 │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

**Documento creado por:** Subagent (UX/UI Design Lead)  
**Para:** VERTIX — Mauri Esp  
**Fecha:** 2026-03-30  
**Versión:** 1.0  
**Estado:** Listo para implementación  

**Archivos relacionados:**
- `SPEC_ACADEMIA.md` — Especificación de producto y funcionalidades
- `UX_ACADEMIA.md` — Este documento — Diseño de UX/UI y sistema de diseño

**Próximos pasos:**
1. Review del documento por Mauri
2. Feedback e iteraciones
3. Handoff al equipo de desarrollo
4. Implementación usando los specs de este documento
