# SPEC.md — Academia de Inversión VERTIX

**Versión:** 1.0  
**Fecha:** 2026-03-30  
**Autor:** Product Manager (Subagent)  
**Proyecto:** VERTIX — Módulo Academia de Inversión  

---

## TABLA DE CONTENIDOS

1. [Concept & Vision](#1-concept--vision)
2. [User Stories](#2-user-stories)
3. [Estructura de Contenido](#3-estructura-de-contenido)
4. [Pantallas Completas](#4-pantallas-completas)
5. [Features y Funcionalidades](#5-features-y-funcionalidades)
6. [Content Models (Dart)](#6-content-models-dart)
7. [Lead Nurturing](#7-lead-nurturing)
8. [Technical Approach](#8-technical-approach)
9. [MVP Scope](#9-mvp-scope)
10. [Roadmap de Contenido](#10-roadmap-de-contenido)

---

## 1. CONCEPT & VISION

### 1.1 ¿Por qué una Academia dentro de VERTIX?

La Academia de Inversión es el **motor de atracción de leads** para VERTIX. No es un curso más de inversión — es la herramienta que convierte a Mauri en la autoridad indiscutible del coaching de inversión en español para Latinoamérica.

**La realidad del mercado hispanohablante:**
- Millones de personas quieren invertir pero no saben por dónde empezar
- El contenido disponible en YouTube es fragmentado, contradictorio, y en inglés en su mayoría
- Los cursos existentes o son demasiado académicos (universitarios) o son demasiado agresivos (traders)
- No existe un recurso que hable el idioma del inversionista latino, con su contexto, sus brokers disponibles, sus limitaciones fiscales

**La Academia resuelve esto creando:**
1. Un camino estructurado desde cero hasta inversión real
2. Contenido que se siente personal (la voz de Mauri)
3. Progreso visible que genera compromiso emocional
4. Un funnel que naturalmente lleva al usuario hacia los servicios pagos de VERTIX

### 1.2 ¿Qué problema resuelve?

| Problema del Usuario | Cómo la Academia lo resuelve |
|---------------------|------------------------------|
| "No sé por dónde empezar a invertir" | Curso "Fundamentos" con ruta clara |
| "Todo está en inglés y es confuse" | Contenido 100% en español con ejemplos locales |
| "No tengo dinero para un coach" | Contenido gratuito de alto valor |
| "No sé si puedo confiar en alguien que me enseñe" | Mauri demuestra conocimiento a través del contenido |
| "Ya vi videos pero no he invertido nada" | Lecciones cortas con acción clara al final |
| "No sé cuál es mi perfil de riesgo" | Quiz de perfil con recomendación personalizada |
| "¿Cuánto necesito para empezar?" | Lecciones con números concretos y locales |

### 1.3 ¿Cómo genera valor para VERTIX?

#### Lead Generation (Primario)
La Academia es un **imán de leads cualificados**. Cada usuario que consume contenido educativo y completa quizzes es alguien que:

- Ya invertirá (solo necesita guía)
- Ya tiene disposición a aprender (open to coaching)
- Ya está pensando en dinero (pre-sale)
- Conoce a Mauri antes de contactar (warm lead)

**Métricas objetivo:**
- 20% de usuarios que terminan un curso se contactan por Telegram
- 10% de esos se convierten en clientes
- CAC (Costo de Adquisición de Cliente): ~$0 (contenido orgánico)

#### Revenue (Secundario en MVP, Primario en V2+)
La Academia no busca generar revenue directo en el MVP. El modelo de monetización evoluciona:

| Fase | Modelo | Descripción |
|------|--------|-------------|
| MVP | Lead Generation | Academia gratuita → clients coaching |
| V2 | Freemium | Lecciones básicas gratis, avanzadas pagas |
| V3 | Suscripción | Membresía mensual con contenido exclusivo |
| V4 | Certificación | Certificados profesionales para empresas |

### 1.4 Diferenciador vs Competencia

| Competencia | VERTIX Academia | Ventaja Competitiva |
|-------------|-----------------|---------------------|
| **YouTube (Darren Schulise, etc.)** | Contenido en español, ruta estructurada, progreso | Español + Estructura + Mauri personal |
| **Udemy / Domestika** | Más corto, más específico, sin comunidad | Foco en Latam + Integración Telegram |
| **Blogs financieros (InvertirenBolsa, etc.)** | Interactivo con quizzes, progreso visible | Gamificación + Quiz + Progreso |
| **其他 cursos en español** | Contexto Latam, brokers locales, voz auténtica | Mauri = autoridad local |
| **Apps como Fin一堂** | Más gamificado, más móvil-first | Integración con coaching 1:1 |

**Diferenciador principal:** La Academia no es un curso — es el **primer paso del viaje del cliente con Mauri**. El usuario que termina la Academia ya conoce, confía y quiere trabajar con Mauri. No necesita "venderle" nada.

### 1.5 Visión de la Academia

> *"Cada lección te acerca a tu primera inversión real. Y cuando estés listo, Mauri estará ahí para guiarte."*

La Academia transmite:
- **Confianza:** Contenido de calidad profesional
- **Simplicidad:** Nada de jerga innecesaria
- **Progreso:** Cada lección es un logro
- **Comunidad:** No estás solo, hay miles como tú
- **Credibilidad:** Mauri sabe de lo que habla

---

## 2. USER STORIES

### 2.1 User Stories — Formato Standard

---

**US-001: Usuario nuevo que quiere aprender desde cero**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-001 |
| **Como** | Usuario nuevo |
| **Quiero** | Aprender a invertir desde cero |
| **Para** | No perder dinero por ignorancia y empezar a hacer crecer mi dinero |
| **Criterios de aceptación** | 1) Puedo ver todos los cursos disponibles 2) El sistema me sugiere empezar por "Fundamentos" 3) Las lecciones son comprensibles sin conocimiento previo 4) Cada lección tiene ~5 minutos máximo 5) Puedo guardar mi progreso |
| **Estado felicidad** | "Finalmente entendí cómo funciona invertir" |

---

**US-002: Usuario que conoce algo pero quiere profundizar**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-002 |
| **Como** | Usuario con conocimiento básico |
| **Quiero** | Profundizar en temas específicos (perfil de riesgo, diversificación) |
| **Para** | Tomar mejores decisiones con mi dinero |
| **Criterios de aceptación** | 1) Puedo saltar directamente a lecciones avanzadas 2) El contenido va más allá de lo superficial 3) Hay ejemplos reales de portafolios 4) Puedo ver qué lecciones son para mí (nivel intermedio/avanzado) |
| **Estado felicidad** | "Ahora entiendo conceptos que antes me confundían" |

---

**US-003: Usuario que toma un quiz**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-003 |
| **Como** | Usuario |
| **Quiero** | Tomar un quiz para evaluar mi conocimiento |
| **Para** | Saber qué tan preparado estoy y qué debo aprender |
| **Criterios de aceptación** | 1) Puedo ver una lista de quizzes disponibles 2) El quiz tiene entre 5-10 preguntas 3) Obtengo feedback inmediato por pregunta 4) Al final veo mi score y recomendaciones 5) El quiz me sugiere lecciones basadas en mis errores |
| **Estado felicidad** | "Wow, descubrí que no sabía tanto como pensaba — y sé exactamente qué estudiar ahora" |

---

**US-004: Usuario que quiere guardar contenido**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-004 |
| **Como** | Usuario |
| **Quiero** | Guardar/favoritear lecciones para ver después |
| **Para** | No perder contenido importante y poder volver fácil |
| **Criterios de aceptación** | 1) Puedo dar "heart" a cualquier lección 2) Puedo ver todos mis guardados en una sección 3) El contenido guardado persiste entre sesiones 4) Puedo quitar guardados fácilmente |
| **Estado felicidad** | "Encontré la lección perfecta y la guardé para cuando la necesite" |

---

**US-005: Usuario que comparte una lección**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-005 |
| **Como** | Usuario |
| **Quiero** | Compartir una lección con amigos/familia |
| **Para** | Ayudar a otros a aprender y posicionarme como alguien que sabe |
| **Criterios de aceptación** | 1) Botón de "compartir" visible en cada lección 2) Genera link o imagen optimizada 3) El link abre la lección directamente en la app 4) Incluye marca de Mauri/VERTIX |
| **Estado felicidad** | "Mi amigo también empezó a invertir gracias a lo que le compartí" |

---

**US-006: Usuario que termina un módulo y pasa al siguiente**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-006 |
| **Como** | Usuario |
| **Quiero** | Ver mi progreso y continuar al siguiente módulo |
| **Para** | Sentir que avanzo y mantener motivación |
| **Criterios de aceptación** | 1) Al terminar una lección veo "Lección completada ✓" 2) Muestra progreso del curso (X/Y lecciones) 3) Botón claro para "Siguiente lección" 4) Si es última lección, muestra resumen del módulo + CTA |
| **Estado felicidad** | "Ya terminé el módulo 1, vamos por el 2" |

---

**US-007: Usuario que vuelve a ver contenido**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-007 |
| **Como** | Usuario que ya vio una lección |
| **Quiero** | Volver a ver una lección fácilmente |
| **Para** | Repasar conceptos importantes |
| **Criterios de aceptación** | 1) Lección marcada como "ya vista" 2) Puedo acceder desde "Mi Progreso" 3) El video/text vuelve al inicio 4) No pierdo mi lugar en otras lecciones |
| **Estado felicidad** | "Quería repasar lo de diversificación y lo encontré en 2 clicks" |

---

**US-008: Lead que se convierte en cliente**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-008 |
| **Como** | Lead |
| **Quiero** | Contratar los servicios de Mauri después de la Academia |
| **Para** | Tener guía personalizada con mi dinero |
| **Criterios de aceptación** | 1) Al terminar un curso veo CTA claro hacia servicios 2) Puedo agendar consulta desde la app 3) El link a Telegram está siempre accesible 4) El proceso de contacto toma menos de 30 segundos |
| **Estado felicidad** | "Ya tengo mi portafolio con la guía de Mauri" |

---

**US-009: Usuario que busca una lección específica**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-009 |
| **Como** | Usuario con necesidad específica |
| **Quiero** | Buscar por tema/palabra clave |
| **Para** | Encontrar rápido lo que necesito sin navegar todo |
| **Criterios de aceptación** | 1) Search bar visible en Home de Academia 2) Búsqueda por título, tag, o tema 3) Resultados instantáneos 4) Filtros por tipo (video/text/quiz) |
| **Estado felicidad** | "Busqué 'ETF' y encontré 5 lecciones relacionadas" |

---

**US-010: Usuario que ve su progreso general**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-010 |
| **Como** | Usuario |
| **Quiero** | Ver mi progreso total en la Academia |
| **Para** | Sentirme orgulloso de lo achieved y ver qué falta |
| **Criterios de aceptación** | 1) Dashboard con % de completitud total 2) Lecciones completadas vs totales 3) Cursos completados vs totales 4) Streak de días consecutivos 5) Tiempo total invertido aprendiendo |
| **Estado felicidad** | "Llevo 12 lecciones completadas y 3 cursos terminados" |

---

**US-011: Usuario que comparte su logro**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-011 |
| **Como** | Usuario orgulloso |
| **Quiero** | Compartir que completé un curso |
| **Para** | Mostrar a others que estoy aprendiendo y motivarlos |
| **Criterios de aceptación** | 1) Al completar curso recibo "Certificado" 2) Puedo compartir certificado como imagen 3) El share incluye nombre del curso + logo VERTIX 4) Link vuelve a la Academia |
| **Estado felicidad** | "Compartí mi certificado de Fundamentos en mis stories" |

---

**US-012: Usuario que consume contenido en modo offline**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-012 |
| **Como** | Usuario con mala conexión |
| **Quiero** | Descargar lecciones para ver sin internet |
| **Para** | Aprender en el metro, bus, o zonas sin cobertura |
| **Criterios de aceptación** | 1) Puedo descargar lecciones específicas 2) Contenido descargado accesible sin internet 3) Indicador claro de qué está descargado 4) Gestión de almacenamiento (borrar descargas) |
| **Estado felicidad** | "Descargué las lecciones del curso para mi vuelo" |

---

**US-013: Usuario que recibe recomendación personalizada**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-013 |
| **Como** | Usuario |
| **Quiero** | Recibir sugerencias de qué ver basado en mi perfil/progreso |
| **Para** | No perder tiempo en contenido irrelevante para mí |
| **Criterios de aceptación** | 1) Si tomé quiz de perfil, veo lecciones recomendadas para mi perfil 2) Si ya completé un curso, veo "Siguiente paso recomendado" 3) Las recomendaciones son contextuales y no genéricas |
| **Estado felicidad** | "La app me recomendó exactamente lo que necesitaba ver después del quiz" |

---

**US-014: Usuario que interactúa con comunidad**

| Campo | Descripción |
|-------|-------------|
| **ID** | US-014 |
| **Como** | Usuario |
| **Quiero** | Ver cómo van otros estudiantes y sentirme parte de una comunidad |
| **Para** | Mantenerme motivado y saber que no estoy solo |
| **Criterios de aceptación** | 1) Ver "Top learners" esta semana 2) Ver cuántos han completado el mismo curso 3) Ver actividad recent (X personas completaron Y lección) 4) Rankings opcionales por país |
| **Estado felicidad** | "Soy top 10 en Ecuador, a seguir aprendiendo" |

---

## 3. ESTRUCTURA DE CONTENIDO

### 3.1 Jerarquía Completa

```
ACADEMIA DE INVERSIÓN VERTIX
│
├── 🏠 HOME DE ACADEMIA
│   ├── Header con progreso total
│   ├── Continuar donde dejaste
│   ├── Lecciones guardadas
│   ├── Explorar cursos
│   └── Top learners (opcional V2)
│
├── 📚 CURSOS
│   │
│   ├── CURSO: Fundamentos de Inversión
│   │   ├── META: "Tu primera inversión en 30 días"
│   │   ├── DURACIÓN: ~2 horas total
│   │   ├── ICON: 📈
│   │   │
│   │   ├── Lección 1: ¿Qué es un ETF? (Video - 8 min)
│   │   │   ├── ¿Qué es un ETF?
│   │   │   ├── Por qué los ETFs son perfectos para empezar
│   │   │   └── Ejemplos de ETFs populares (SPY, QQQ, VOO)
│   │   │
│   │   ├── Lección 2: Tipos de ETFs (Video - 10 min)
│   │   │   ├── ETFs de índices (S&P 500, Nasdaq)
│   │   │   ├── ETFs sectoriales (tech, healthcare, energy)
│   │   │   ├── ETFs de bonos (fixed income)
│   │   │   └── ETFs de dividendos
│   │   │
│   │   ├── Lección 3: Perfiles de Riesgo (Video - 12 min)
│   │   │   ├── Qué es el perfil de riesgo
│   │   │   ├── 4 perfiles: Conservador, Equilibrado, Agresivo, Defensivo
│   │   │   ├── Cómo identificar tu perfil
│   │   │   └── Quiz: ¿Cuál es mi perfil? → Integrado
│   │   │
│   │   ├── Lección 4: Diversificación (Video - 10 min)
│   │   │   ├── Qué es diversificar y por qué importa
│   │   │   ├── La regla del 60/40
│   │   │   ├── Asset allocation por perfil
│   │   │   └── Rebalanceo básico
│   │   │
│   │   ├── Lección 5: Cómo empezar (Video - 15 min)
│   │   │   ├── Cuánto dinero necesitas realmente
│   │   │   ├── Elegir broker (Interactive Brokers, DEGIRO, etc.)
│   │   │   ├── Crear tu primera orden
│   │   │   └── Checklist práctico
│   │   │
│   │   └── QUIZ: Módulo Fundamentos
│   │       ├── 10 preguntas
│   │       └── Feedback por pregunta + Recomendación final
│   │
│   ├── CURSO: Lectura de Mercado
│   │   ├── META: "Entiende los gráficos y toma mejores decisiones"
│   │   ├── DURACIÓN: ~3 horas total
│   │   ├── PRERREQUISITO: Fundamentos
│   │   ├── ICON: 📊
│   │   │
│   │   ├── Lección 1: Entender los Gráficos (Video - 12 min)
│   │   │   ├── Partes de un gráfico (velas japonesas)
│   │   │   ├── Timeframes (diario, semanal, mensual)
│   │   │   └── Qué busca cada timeframe
│   │   │
│   │   ├── Lección 2: Soportes y Resistencias (Video - 15 min)
│   │   │   ├── Qué son y cómo identificarlos
│   │   │   ├── Practicando con ejemplos reales
│   │   │   └── Por qué importan para entrar/salir
│   │   │
│   │   ├── Lección 3: Indicadores Básicos (Video - 18 min)
│   │   │   ├── Medias móviles (SMA, EMA)
│   │   │   ├── RSI (Índice de Fuerza Relativa)
│   │   │   ├── MACD
│   │   │   └── Cómo combinarlos sin complicarse
│   │   │
│   │   ├── Lección 4: Tendencias (Video - 12 min)
│   │   │   ├── Identificar tendencia alcista/bajista
│   │   │   ├── Higher highs vs lower highs
│   │   │   └── No fighting the trend
│   │   │
│   │   ├── Lección 5: Lectura de Noticias (Video - 10 min)
│   │   │   ├── Qué news mueven el mercado
│   │   │   ├── Dólar, tasas de interés, inflación
│   │   │   └── No react — analiza
│   │   │
│   │   ├── Lección 6: Putting it Together (Video - 20 min)
│   │   │   ├── Análisis completo de un activo
│   │   │   ├── Ejercicio guiado paso a paso
│   │   │   └── Tu turn: analiza un activo
│   │   │
│   │   └── QUIZ: Módulo Lectura de Mercado
│   │       ├── 12 preguntas con gráficos reales
│   │       └── Feedback detallado
│   │
│   ├── CURSO: Estrategias de Inversión
│   │   ├── META: "Estrategias probadas para hacer crecer tu dinero"
│   │   ├── DURACIÓN: ~4 horas total
│   │   ├── PRERREQUISITO: Lectura de Mercado
│   │   ├── ICON: 🎯
│   │   │
│   │   ├── Lección 1: Buy & Hold (Video - 15 min)
│   │   │   ├── La estrategia de Warren Buffett
│   │   │   ├── Por qué funciona a largo plazo
│   │   │   ├── Qué activos comprar y mantener
│   │   │   └── Dollar cost averaging
│   │   │
│   │   ├── Lección 2: Inversión por Dividendos (Video - 15 min)
│   │   │   ├── Qué son los dividendos
│   │   │   ├── Dividends aristocrats
│   │   │   ├── Portafolio de dividendos paso a paso
│   │   │   └── Reinvestir vs cobrar
│   │   │
│   │   ├── Lección 3: Value Investing (Video - 18 min)
│   │   │   ├── Buscar empresas subvaloradas
│   │   │   ├── Ratios básicos (P/E, P/B, Debt/Equity)
│   │   │   ├── Margen de seguridad
│   │   │   └── Ejemplos prácticos
│   │   │
│   │   ├── Lección 4: Growth Investing (Video - 15 min)
│   │   │   ├── Encontrar el próximo Microsoft
│   │   │   ├── Métricas de growth (Revenue growth, margins)
│   │   │   ├── Cuándo vender una growth stock
│   │   │   └── El riesgo de overpaying
│   │   │
│   │   ├── Lección 5: Asignación de Activos (Video - 20 min)
│   │   │   ├── Portafolio por edad
│   │   │   ├── Portafolio por objetivo
│   │   │   ├── Rebalanceo estratégico
│   │   │   └── Ejemplo: Portafolio $10K, $50K, $100K
│   │   │
│   │   └── QUIZ: Módulo Estrategias
│   │       ├── 15 preguntas escenario
│   │       └── Análisis de portafolios simulados
│   │
│   ├── CURSO: Psicología del Dinero (V2)
│   │   ├── Lección 1: Sesgos Cognitivos
│   │   ├── Lección 2: FOMO y Greed
│   │   ├── Lección 3: Loss Aversion
│   │   ├── Lección 4: Disciplina y Sistema
│   │   └── Lección 5: Meditation Financiero
│   │
│   └── CURSO: Impuestos y Aspectos Legales (V2)
│       ├── Lección 1: Cómo declaran tus inversiones
│       ├── Lección 2: Double taxation
│       ├── Lección 3: ISR y Forex
│       └── Lección 4: Best practices para Latam
│
├── 📝 LECCIONES SINGULARES (Talleres)
│   ├── TALLER: ¿Qué es el S&P 500? (Video - 5 min)
│   ├── TALLER: ETFs vs Fondos Mutuos (Video - 8 min)
│   ├── TALLER: Cómo leer tu estado de cuenta (Video - 10 min)
│   ├── TALLER: Dollar Cost Averaging en la práctica (Video - 7 min)
│   ├── TALLER: Primeros $1,000 invertidos (Video - 12 min)
│   ├── TALLER: Inflation y tu portafolio (Video - 8 min)
│   ├── TALLER: Qué hacer cuando el mercado cae (Video - 10 min)
│   └── TALLER: Breakfast with Dividends (Video - 15 min)
│
└── 🧪 QUIZZES
    ├── QUIZ: ¿Cuál es tu perfil de riesgo? (5 min)
    ├── QUIZ: Fundamentos — Test tu conocimiento (10 preguntas)
    ├── QUIZ: Lectura de Mercado — ¿你能 leer los charts? (12 preguntas)
    ├── QUIZ: Estrategias — ¿Cuál es tu estilo? (10 preguntas)
    └── QUIZ: Anual — ¿Cuánto aprendiste este año? (25 preguntas)
```

### 3.2 Taxonomía de Contenido

| Tipo | Descripción | Duración Típica | Formato |
|------|-------------|-----------------|---------|
| **Curso** | Serie de lecciones con flujo lógica | 2-4 horas | Múltiples lecciones |
| **Módulo** | Subsección de un curso | 15-45 min | Lecciones + Quiz |
| **Lección** | Unidad atómica de contenido | 5-20 min | Video o Texto |
| **Taller** | Lección singular independiente | 5-15 min | Video o Texto |
| **Quiz** | Evaluación de conocimiento | 3-10 min | Preguntas interactivas |

### 3.3 Niveles de Dificultad

| Nivel | Descripción | Audiencia |
|-------|-------------|-----------|
| **Básico** | Conceptos fundamentales, sin jerga | Nunca ha invertido |
| **Intermedio** | Aplicación práctica, ejemplos reales | Ya invierte o sabe teoría |
| **Avanzado** | Estrategias, optimización, casos complejos | Inversionista activo |

---

## 4. PANTALLAS COMPLETAS

### 4.1 Pantalla: Home de Academia

```
┌─────────────────────────────────────────┐
│ ← atrás            ACADEMIA        🔍   │
├─────────────────────────────────────────┤
│                                         │
│  👋 ¡Hola, [Nombre]!                    │
│                                         │
│  ╭─────────────────────────────────────╮│
│  │  Tu progreso                         ││
│  │  ████████░░░░░░░░  4/12 lecciones    ││
│  │  2 cursos completados                ││
│  ╰─────────────────────────────────────╯│
│                                         │
│  CONTINUAR                              │
│  ┌─────────────────────────────────────┐│
│  │ 📚 Fundamentos de Inversión         ││
│  │ Lección 3: Perfiles de Riesgo       ││
│  │ ████████░░░░░░░░░░░░ 3/5 completada ││
│  │                         Continuar → ││
│  └─────────────────────────────────────┘│
│                                         │
│  TUS GUARDADOS                          │
│  ┌────────┐ ┌────────┐ ┌────────┐       │
│  │ ❤️     │ │ ❤️     │ │ ❤️     │       │
│  │ ETF    │ │ S&P500 │ │ Broker │       │
│  └────────┘ └────────┘ └────────┘       │
│                                         │
│  EXPLORAR CURSOS                        │
│  ┌─────────────────────────────────────┐│
│  │ 📈 Fundamentos de Inversión         ││
│  │ 5 lecciones • 45 min • Básico      ││
│  │ ████████████░░░░░ 4/5               ││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ 📊 Lectura de Mercado                ││
│  │ 6 lecciones • 1.5 hrs • Intermedio  ││
│  │ ░░░░░░░░░░░░░░░░░░ 0/6              ││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ 🎯 Estrategias de Inversión           ││
│  │ 5 lecciones • 2 hrs • Avanzado      ││
│  │ 🔒 Requiere: Lectura de Mercado     ││
│  └─────────────────────────────────────┘│
│                                         │
│  TALLERES DESTACADOS                    │
│  ┌───────────────┐ ┌───────────────┐    │
│  │ 📝 S&P 500     │ │ 📝 Dividendos │    │
│  │ 5 min         │ │ 15 min        │    │
│  └───────────────┘ └───────────────┘    │
│                                         │
├─────────────────────────────────────────┤
│  🏠 Home  📚 Cursos  ❤️ Guardados  👤    │
└─────────────────────────────────────────┘
```

**Estados de la pantalla:**
- **Loading:** Skeleton con placeholders
- **Empty (nuevo usuario):** "¡Empieza tu viaje! → Explorar cursos"
- **Empty (sin guardados):** "Guarda lecciones para ver después"
- **Error:** "No pudimos cargar. ¿Retry?"

---

### 4.2 Pantalla: Lista de Cursos

```
┌─────────────────────────────────────────┐
│ ← atrás            CURSOS          🔍   │
├─────────────────────────────────────────┤
│                                         │
│  Todos los cursos                       │
│  ┌─────────────────────────────────────┐│
│  │ [IMAGEN]                             ││
│  │ 📈 Fundamentos de Inversión         ││
│  │                                      ││
│  │ "Tu primera inversión en 30 días"    ││
│  │                                      ││
│  │ 📚 5 lecciones  ⏱ 45 min  🟢 Básico ││
│  │ ████████████░░░░░ 4/5               ││
│  │ ✅ Certificado al completar          ││
│  │                          Ver →      ││
│  └─────────────────────────────────────┘│
│                                         │
│  ┌─────────────────────────────────────┐│
│  │ [IMAGEN]                             ││
│  │ 📊 Lectura de Mercado                ││
│  │                                      ││
│  │ "Entiende los gráficos y toma        ││
│  │  mejores decisiones"                 ││
│  │                                      ││
│  │ 📚 6 lecciones  ⏱ 1.5 hrs  🟡 Inter ││
│  │ 🔒 Requiere: Fundamentos             ││
│  │                          Ver →      ││
│  └─────────────────────────────────────┘│
│                                         │
│  ┌─────────────────────────────────────┐│
│  │ [IMAGEN]                             ││
│  │ 🎯 Estrategias de Inversión           ││
│  │                                      ││
│  │ "Estrategias probadas para hacer      ││
│  │  crecer tu dinero"                  ││
│  │                                      ││
│  │ 📚 5 lecciones  ⏱ 2 hrs  🔴 Avanzado││
│  │ 🔒 Requiere: Lectura de Mercado     ││
│  └─────────────────────────────────────┘│
│                                         │
│  FILTRAR                                │
│  [Todos] [Básico] [Intermedio] [Avanzado]│
│                                         │
├─────────────────────────────────────────┤
│  🏠 Home  📚 Cursos  ❤️ Guardados  👤    │
└─────────────────────────────────────────┘
```

**Elementos interactivos:**
- Tap en curso → Ir a detalle del curso
- Chip de filtro → Filtrar por nivel
- Search → Buscar por nombre/tema

---

### 4.3 Pantalla: Detalle de Curso

```
┌─────────────────────────────────────────┐
│ ← atrás         FUNDAMENTOS         ⋮   │
├─────────────────────────────────────────┤
│                                         │
│  📈 Fundamentos de Inversión            │
│  ┌─────────────────────────────────────┐│
│  │ [IMAGEN DEL CURSO - Mauri video     ││
│  │  or grafica con portafolio]         ││
│  │                                      ││
│  │  "Tu primera inversión en 30 días"  ││
│  └─────────────────────────────────────┘│
│                                         │
│  ⭐ 4.9 (328 reseñas)                   │
│                                         │
│  ════════════════════════════════════   │
│  SOBRE ESTE CURSO                       │
│  ════════════════════════════════════   │
│  Este curso te llevará desde cero       │
│  hasta tu primera inversión real.       │
│  Aprenderás qué son los ETFs, cómo      │
│  identificar tu perfil de riesgo,      │
│  y cómo diversificar tu dinero.         │
│                                         │
│  Al terminar podrás:                     │
│  ✅ Entender cómo funcionan los ETFs    │
│  ✅ Identificar tu perfil de riesgo     │
│  ✅ Crear un portafolio diversificado    │
│  ✅ Hacer tu primera inversión          │
│                                         │
│  ═══════════════════════════════════   │
│  CONTENIDO (5 lecciones)                │
│  ═══════════════════════════════════   │
│                                         │
│  1. ✅ ¿Qué es un ETF?           8 min  │
│  2. ✅ Tipos de ETFs              10 min│
│  3. 🔓 Perfiles de Riesgo        12 min ││
│  4. 🔒 Diversificación            10 min ││
│  5. 🔒 Cómo empezar              15 min ││
│                                         │
│  ┌─────────────────────────────────────┐│
│  │ 📝 Quiz: Fundamentos          5 min ││
│  └─────────────────────────────────────┘│
│                                         │
│  ═══════════════════════════════════   │
│  ESTADÍSTICAS                           │
│  ═══════════════════════════════════   │
│  👥 1,234 estudiantes                   │
│  📚 89% de satisfacción                 │
│  ⏱ 45 min contenido total               │
│                                         │
│  ┌─────────────────────────────────────┐│
│  │     CONTINUAR Lección 3 →           ││
│  │     Perfiles de Riesgo              ││
│  └─────────────────────────────────────┘│
│                                         │
├─────────────────────────────────────────┤
│  🏠 Home  📚 Cursos  ❤️ Guardados  👤    │
└─────────────────────────────────────────┘
```

**Leyenda de estados:**
- ✅ = Completada
- 🔓 = Desbloqueada (disponible)
- 🔒 = Bloqueada (prerrequisito no completado)

**Elementos interactivos:**
- Tap en lección → Ir a lección
- Tap en ⋮ → Compartir curso, Reportar problema
- Tap en Quiz → Ir al quiz
- CTA button → Continuar donde dejó / Empezar curso

---

### 4.4 Pantalla: Lección (Video)

```
┌─────────────────────────────────────────┐
│ ← atrás    LECCIÓN 3/5         ❤️  📤   │
├─────────────────────────────────────────┤
│                                         │
│  📚 Fundamentos de Inversión             │
│  Lección 3: Perfiles de Riesgo         │
│                                         │
│  ┌─────────────────────────────────────┐│
│  │                                      ││
│  │                                      ││
│  │         [VIDEO PLAYER]               ││
│  │                                      ││
│  │         ▶️  [10:23 / 12:00]          ││
│  │                                      ││
│  │  ──●─────────────────────           ││
│  │                                      ││
│  └─────────────────────────────────────┘│
│                                         │
│  ⏱ 12 min  •  🟢 Básico  •  📹 Video    │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  SOBRE ESTA LECCIÓN                     │
│  En esta lección aprenderás qué es      │
│  tu perfil de riesgo y cómo encontrar   │
│  el tuyo. Los 4 perfiles principales    │
│  son: Conservador, Equilibrado,         │
│  Agresivo y Defensivo.                  │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  📌 LO QUE APRENDERÁS                   │
│  • Qué es el perfil de riesgo           │
│  • Los 4 tipos de perfil                 │
│  • Cómo identificar el tuyo             │
│  • Qué portafolio corresponde a cada    │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  TAGS                                   │
│  [Riesgo] [Perfil] [Cartera]            │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  ┌─────────────────────────────────────┐│
│  │     ← Lección anterior   Siguiente →││
│  └─────────────────────────────────────┘│
│                                         │
│  ┌─────────────────────────────────────┐│
│  │
### 4.5 Pantalla: Lección (Texto)

```
┌─────────────────────────────────────────┐
│ ← atrás    LECCIÓN 3/5         ❤️  📤   │
├─────────────────────────────────────────┤
│                                         │
│  📚 Fundamentos de Inversión             │
│  Lección 3: Perfiles de Riesgo         │
│                                         │
│  ⏱ 12 min  •  🟢 Básico  •  📝 Texto   │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  ¿Qué es un Perfil de Riesgo?          │
│                                         │
│  Tu perfil de riesgo define cuánto      │
│  dinero estás dispuesto a perder para   │
│  ganar un retorno mayor. No es solo     │
│  sobre cuánto puedes perder — es sobre  │
│  cuánto estás dispuesto a VER perder    │
│  sin entrar en pánico.                  │
│                                         │
│  Los 4 Perfiles Principales             │
│                                         │
│  1. 🐢 CONSERVADOR                       │
│     • Prioridad: Preservar capital      │
│     • Retorno esperado: 4-6% anual       │
│     • Tolerancia: Baja a volatilidad    │
│     • Portafolio: 80% bonos, 20% ações  │
│                                         │
│  2. ⚖️ EQUILIBRADO                       │
│     • Prioridad: Crecimiento moderado    │
│     • Retorno esperado: 6-9% anual       │
│     • Tolerancia: Media                  │
│     • Portafolio: 50% acciones, 50% bonos│
│                                         │
│  3. 🚀 AGRESIVO                         │
│     • Prioridad: Maximizar returns       │
│     • Retorno esperado: 10-15% anual     │
│     • Tolerancia: Alta                   │
│     • Portafolio: 90% ações, 10% bonos  │
│                                         │
│  4. 🛡️ DEFENSIVO                        │
│     • Prioridad: Protección extrema      │
│     • Retorno esperado: 2-4% anual       │
│     • Tolerancia: Ninguna               │
│     • Portafolio: 100% bonos/fixed      │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  💡 Tip de Mauri                        │
│  "La mayoría de las personas se         │
│  consideran más agresivas de lo que      │
│  realmente son. Cuando ves tu portafolio │
│  caer 30% en una semana, ¿vendes todo   │
│  o duermes tranquilo? Esa es tu         │
│  verdadera tolerancia al riesgo."        │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  ACCIÓN TOMAR                           │
│  Al terminar esta lección, toma el     │
│  quiz para descubrir tu perfil real.    │
│  [ → Tomar Quiz de Perfil]              │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  TAGS                                   │
│  [Riesgo] [Perfil] [Cartera]            │
│                                         │
│  ┌─────────────────────────────────────┐│
│  │     ← Lección anterior   Siguiente →││
│  └─────────────────────────────────────┘│
│                                         │
├─────────────────────────────────────────┤
│  🏠 Home  📚 Cursos  ❤️ Guardados  👤    │
└─────────────────────────────────────────┘
```

---

### 4.6 Pantalla: Quiz

```
┌─────────────────────────────────────────┐
│ ← atrás     QUIZ: PERFIL DE RIESGO      │
├─────────────────────────────────────────┤
│                                         │
│  Pregunta 3 de 5                        │
│  ████████░░░░░░░░░░░░░░░░░░            │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  ¿Qué harías si tu portafolio de       │
│  $10,000 cae a $7,500 en una semana     │
│  (una caída del 25%)?                   │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  ┌─────────────────────────────────────┐│
│  │ A) Vendo todo para evitar perder más││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ B) Vendo la mitad y espero         ││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ C) No hago nada, sigo mi estrategia ││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ D) Compro más a precios bajos       ││
│  └─────────────────────────────────────┘│
│                                         │
│  ┌─────────────────────────────────────┐│
│  │           VERIFICAR                  ││
│  └─────────────────────────────────────┘│
│                                         │
└─────────────────────────────────────────┘
```

**Después de responder (feedback):**

```
┌─────────────────────────────────────────┐
│ ← atrás     QUIZ: PERFIL DE RIESGO      │
├─────────────────────────────────────────┤
│                                         │
│  Pregunta 3 de 5                        │
│  ████████░░░░░░░░░░░░░░░░░░            │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  ✅ ¡Correcto!                          │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  C) No hago nada, sigo mi estrategia    │
│                                         │
│  ────────────────────────────────────   │
│                                         │
│  💡 Mauri explica:                      │
│  "Las caídas son parte normal del       │
│  mercado. Si tu estrategia es de largo   │
│  plazo y tu portafolio está bien         │
│  diversificado, lo mejor es NO actuar.  │
│  El mercado se recupera — historia lo   │
│  demuestra."                             │
│                                         │
│  📚 Ver lección: "Qué hacer cuando      │
│     el mercado cae" (Taller)            │
│                                         │
│  ────────────────────────────────────   │
│                                         │
│  [Siguiente Pregunta →]                │
│                                         │
└─────────────────────────────────────────┘
```

**Pantalla de resultados del quiz:**

```
┌─────────────────────────────────────────┐
│ ← atrás        RESULTADOS                │
├─────────────────────────────────────────┤
│                                         │
│  ════════════════════════════════════   │
│                                         │
│        🎯 TU PERFIL: EQUILIBRADO        │
│                                         │
│  ════════════════════════════════════   │
│                                         │
│  Score: 4/5 (80%)                       │
│                                         │
│  ┌─────────────────────────────────────┐│
│  │                                      ││
│  │      [GRÁFICO CIRCULAR]             ││
│  │      mostrando asignación            ││
│  │      50% Acciones 50% Bonos          ││
│  │                                      ││
│  └─────────────────────────────────────┘│
│                                         │
│  Lo que esto significa:                 │
│  • Estás cómodo con volatilidad moderada│
│  • Buscas crecimiento pero proteges     │
│  • Tu horizonte es de 5-10 años        │
│                                         │
│  ────────────────────────────────────   │
│                                         │
│  PRÓXIMOS PASOS                         │
│  [ → Ver curso: Fundamentos]            │
│  [ → Comenzar: Lectura de Mercado]      │
│  [ → Hablar con Mauri por Telegram]     │
│                                         │
│  ────────────────────────────────────   │
│                                         │
│  ¿Te resultó útil este quiz?             │
│  [ 👍 Sí]  [ 👎 No]                     │
│                                         │
└─────────────────────────────────────────┘
```

---

### 4.7 Pantalla: Progreso

```
┌─────────────────────────────────────────┐
│ ← atrás        MI PROGRESO              │
├─────────────────────────────────────────┤
│                                         │
│  ╔═══════════════════════════════════╗  │
│  ║                                    ║  │
│  ║   🏆  Nivel: Inversionista        ║  │
│  ║       Principiante                ║  │
│  ║                                    ║  │
│  ║   ████████░░░░░░░░  450/1000 XP   ║  │
│  ║                                    ║  │
│  ╚═══════════════════════════════════╝  │
│                                         │
│  ESTADÍSTICAS                           │
│  ┌────────────┐  ┌────────────┐          │
│  │ 📚         │  │ ⏱️         │          │
│  │ 12/30      │  │ 2h 15m     │          │
│  │ Lecciones │  │ Tiempo     │          │
│  └────────────┘  └────────────┘          │
│  ┌────────────┐  ┌────────────┐          │
│  │ ✅         │  │ 🔥         │          │
│  │ 2/3        │  │ 5 días     │          │
│  │ Cursos     │  │ Streak     │          │
│  └────────────┘  └────────────┘          │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  CURSOS                                 │
│  ┌─────────────────────────────────────┐│
│  │ 📈 Fundamentos de Inversión        ││
│  │ ████████████░░░░░ 4/5              ││
│  │ ✅ Certificado obtenido             ││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ 📊 Lectura de Mercado               ││
│  │ ████████░░░░░░░░ 3/6              ││
│  │ En progreso                         ││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ 🎯 Estrategias de Inversión          ││
│  │ ░░░░░░░░░░░░░░░░░░ 0/5            ││
│  │ 🔒 Bloqueado                         ││
│  └─────────────────────────────────────┘│
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  ÚLTIMA ACTIVIDAD                       │
│  Hace 2 días • Lección 3 de Lectura     │
│                                         │
│  ┌─────────────────────────────────────┐│
│  │   🔥 ¡Sigue tu racha!               ││
│  │   Completa una lección para         ││
│  │   mantener tu streak de 5 días    ││
│  └─────────────────────────────────────┘│
│                                         │
├─────────────────────────────────────────┤
│  🏠 Home  📚 Cursos  ❤️ Guardados  👤  │
└─────────────────────────────────────────┘
```

**Sistema de XP y Niveles:**

| Nivel | Nombre | XP Requerido |
|-------|--------|-------------|
| 1 | Observador | 0 |
| 2 | Curioso | 100 |
| 3 | Inversionista Principiante | 300 |
| 4 | Aprendiz | 600 |
| 5 | Inversionista Intermedio | 1000 |
| 6 | Trader en Desarrollo | 1500 |
| 7 | Inversionista Avanzado | 2500 |
| 8 | Experto en Portafolios | 4000 |
| 9 | Maestro Financiero | 6000 |
| 10 | Gurú de la Inversión | 10000 |

---

### 4.8 Pantalla: Leaderboard (Opcional V2)

```
┌─────────────────────────────────────────┐
│ ← atrás      TOP LEARNERS 🏆           │
├─────────────────────────────────────────┤
│                                         │
│  FILTRAR                                 │
│  [🌍 Global] [🇪🇨 Ecuador] [🇲🇽 México] │
│                                         │
│  ESTA SEMANA                            │
│                                         │
│  🥇 @JuanCrypto_EC     1,250 XP         │
│     [+12 lecciones esta semana]          │
│                                         │
│  🥈 @MariaInvierte     980 XP           │
│     [+10 lecciones esta semana]          │
│                                         │
│  🥉 @CarlosBolsaCL     890 XP           │
│     [+9 lecciones esta semana]           │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  4.  @PedroTrader        720 XP         │
│  5.  @AnaFinanzasAR      650 XP         │
│  6.  @RobertoInversor    590 XP         │
│  7.  @LuciaWallet        540 XP         │
│  8.  @DiegoPortafolio    480 XP         │
│  9.  @SofiaCoin          420 XP         │
│  10. @AndresBursatil     390 XP         │
│                                         │
│  ─────────────────────────────────────  │
│                                         │
│  TU POSICIÓN                             │
│  #47 de 1,234 en Ecuador                │
│  180 XP esta semana                     │
│  [+2 lecciones esta semana]              │
│                                         │
│  [Ver ranking completo →]               │
│                                         │
├─────────────────────────────────────────┤
│  🏠 Home  📚 Cursos  ❤️ Guardados  👤    │
└─────────────────────────────────────────┘
```

---

## 5. FEATURES Y FUNCIONALIDADES

### 5.1 Progreso de Aprendizaje

#### Sistema de Tracking
- Cada lección puede estar en estado: **No iniciada**, **En progreso**, **Completada**
- El progreso se guarda automáticamente cuando el usuario llega al 90% del contenido
- Para videos: se marca completa al ver >90% del video
- Para texto: se marca completa al hacer scroll hasta el final + click en "Marcar como leída"
- Para quiz: se marca completa al terminar el quiz (sin importar score)

#### Visualización
- Barra de progreso por curso: `████████░░░░ 4/5`
- Porcentaje general de completitud
- Tiempo total invertido (calculado basándose en tiempo real vs estimado)

#### Persistencia
- El progreso se sincroniza con Firebase Auth (usuario logueado)
- Usuarios anonymous tienen progreso local (se migra al loguearse)

### 5.2 Guardar/Favoritear Lecciones

| Acción | Comportamiento |
|--------|---------------|
| Tap en ❤️ | Lección se guarda en "Mis Guardados" |
| Toast: "Guardado en favoritos" | Confirmación visual |
| Tap en ❤️ de lección guardada | Quita de guardados |
| Toast: "Eliminado de favoritos" | Confirmación |
| Guardados persisten entre sesiones | Sincronizado con usuario |

#### Uso de Guardados
- Acceder desde bottom nav → ❤️
- Ordenados por más reciente primero
- Búsqueda dentro de guardados
- Compartir lección guardada

### 5.3 Compartir Lecciones

#### Opciones de Share
1. **Link directo:** `vertix.app/academia/leccion/etf-basico`
2. **Imagen:** Genera imagen con título + logo + QR
3. **Texto:** "Mira esta lección de Mauri: [título] [link]"

#### Contenido del Share
- Siempre incluye branding VERTIX
- Link acortado o deep link a la app
- Si el usuario comparte, también se registra (para métricas)

### 5.4 Certificados de Finalización

| Elemento | Detalle |
|----------|---------|
| **Trigger** | Completar todas las lecciones + quiz de un curso |
| **Diseño** | PDF con logo VERTIX, nombre del curso, fecha, nombre del usuario, firma de Mauri (digital) |
| **Campos** | Nombre completo del usuario, curso completado, fecha, ID del certificado |
| **Verificación** | QR code que linking a verificación online |
| **Compartir** | Descargar PDF, compartir como imagen, LinkedIn, Twitter |
| **Privacidad** | El usuario elige si su nombre aparece en el leaderboard de certificados |

### 5.5 Quizzes con Feedback

#### Tipos de Preguntas
1. **Opción múltiple (single answer)** — Selecciona A, B, C, o D
2. **Opción múltiple (multiple answers)** — Selecciona todas las que apliquen
3. **Matching** — Relacionar conceptos (ej: perfil con descripción)
4. **Ordenamiento** — Ordenar pasos (ej: orden de una inversión)
5. **Slider/Rating** — Tolerance al riesgo (ej: ¿Cuánto caerían tus inversiones antes de vender?)

#### Feedback por Pregunta
- **Correcto:** "✅ ¡Exacto! Mauri te explica: [explicación corta]"
- **Incorrecto:** "❌ No del todo. La respuesta correcta es [X]. Mauri explica: [explicación]"
- Explicación de 2-3 líneas máximo

#### Feedback Final
- Score con porcentaje
- Tiempo tomado
- Comparación con otros usuarios (anónimo)
- Lecciones recomendadas basadas en errores
- CTA hacia siguiente paso

### 5.6 Duración Estimada de Lecciones

| Tipo | Duración | Variación |
|------|----------|-----------|
| Video | 5-20 min | Promedio 10 min |
| Texto | 3-8 min | Lectura rápida |
| Quiz | 3-10 min | Depende de preguntas |

**Cómo se muestra:**
- Icono de reloj + minutos: `⏱ 10 min`
- En listas de lecciones
- En detalle de curso
- En notifications/reminders

### 5.7 Sistema de Gamificación

| Elemento | Descripción | XP |
|----------|-------------|-----|
| **Completar lección video** | Ver >90% | +20 XP |
| **Completar lección texto** | Scroll + confirmar | +15 XP |
| **Completar quiz** | Terminar quiz | +30 XP |
| **Score 100% en quiz** | Perfect score | +50 XP bonus |
| **Completar curso** | Todas lecciones + quiz | +100 XP |
| **Compartir lección** | Cada share | +5 XP |
| **Primer login diario** | Daily streak | +10 XP |

### 5.8 Offline Support

| Contenido | Disponible Offline | Condición |
|-----------|-------------------|----------|
| Progreso | ✅ Sí | Sincronizado al reconectar |
| Lecciones guardadas | ✅ Sí | Usuario marca para descargar |
| Videos | ⚠️ Opcional | Descarga manual (wifi only default) |
| Certificados | ✅ Sí | Guardados en dispositivo |
| Leaderboard | ❌ No | Requiere conexión |
| Quiz results | ⚠️ Parcial | Intento se guarda, sync después |

---

## 6. CONTENT MODELS (Dart)

### 6.1 Modelos Base

```dart
/// Tipo de lección
enum LessonType {
  video,
  text,
  quiz,
  workshop,
}

/// Tipo de contenido de curso
enum CourseType {
  course,     // Curso con múltiples lecciones
  workshop,   // Lección singular independiente
  quiz,       // Quiz standalone
}

/// Nivel de dificultad
enum DifficultyLevel {
  basic,      // Básico
  intermediate, // Intermedio
  advanced,  // Avanzado
}

/// Estado de progreso del usuario en una lección
enum LessonStatus {
  notStarted,
  inProgress,
  completed,
}

/// Modelo de una Lección
class Lesson {
  final String id;
  final String title;
  final String description;
  final LessonType type;
  final Duration estimatedTime;
  final String content; // URL del video, texto markdown, o JSON del quiz
  final List<String> tags;
  final int order;
  final String? prerequisiteLessonId;
  final bool isFree; // Lecciones preview gratuitas

  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.estimatedTime,
    required this.content,
    this.tags = const [],
    required this.order,
    this.prerequisiteLessonId,
    this.isFree = false,
  });

  Lesson copyWith({
    String? id,
    String? title,
    String? description,
    LessonType? type,
    Duration? estimatedTime,
    String? content,
    List<String>? tags,
    int? order,
    String? prerequisiteLessonId,
    bool? isFree,
  }) {
    return Lesson(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      estimatedTime: estimatedTime ?? this.estimatedTime,
      content: content ?? this.content,
      tags: tags ?? this.tags,
      order: order ?? this.order,
      prerequisiteLessonId: prerequisiteLessonId ?? this.prerequisiteLessonId,
      isFree: isFree ?? this.isFree,
    );
  }
}

/// Quiz específico para una lección o módulo
class Quiz {
  final String id;
  final String title;
  final String? description;
  final List<QuizQuestion> questions;
  final int passingScore; // Porcentaje para pasar (default 70)
  final String? relatedLessonId;
  final Duration? timeLimit; // Opcional, null = sin límite

  const Quiz({
    required this.id,
    required this.title,
    this.description,
    required this.questions,
    this.passingScore = 70,
    this.relatedLessonId,
    this.timeLimit,
  });
}

/// Pregunta de quiz
class QuizQuestion {
  final String id;
  final String question;
  final QuestionType type;
  final List<QuizOption> options;
  final int? correctOptionIndex; // null para respuestas abiertas
  final String explanation; // Feedback al responder
  final String? relatedLessonId; // Lección para estudiar si falla

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.type,
    required this.options,
    this.correctOptionIndex,
    required this.explanation,
    this.relatedLessonId,
  });
}

/// Tipo de pregunta
enum QuestionType {
  singleChoice,
  multipleChoice,
  matching,
  ordering,
  openAnswer,
}

/// Opción de pregunta
class QuizOption {
  final String id;
  final String text;
  final String? imageUrl;

  const QuizOption({
    required this.id,
    required this.text,
    this.imageUrl,
  });
}

/// Resultado de quiz del usuario
class QuizResult {
  final String id;
  final String quizId;
  final String oderId;
  final int score;
  final int totalQuestions;
  final Duration timeTaken;
  final List<QuizAnswer> answers;
  final DateTime completedAt;

  const QuizResult({
    required this.id,
    required this.quizId,
    required this.oderId,
    required this.score,
    required this.totalQuestions,
    required this.timeTaken,
    required this.answers,
    required this.completedAt,
  });
}

/// Respuesta individual del usuario
class QuizAnswer {
  final String questionId;
  final List<int> selectedOptionIndices;
  final bool isCorrect;

  const QuizAnswer({
    required this.questionId,
    required this.selectedOptionIndices,
    required this.isCorrect,
  });
}
```

### 6.2 Modelos de Curso

```dart
/// Modelo de Curso
class Course {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String? longDescription;
  final CourseType type;
  final DifficultyLevel level;
  final Duration estimatedTotalTime;
  final String imageUrl;
  final String? videoIntroUrl; // Video intro del curso
  final List<Lesson> lessons;
  final Quiz? finalQuiz;
  final String? prerequisiteCourseId;
  final bool isFree; // Curso gratuito (siempre) o freemium
  final List<String> instructorIds;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    this.longDescription,
    required this.type,
    required this.level,
    required this.estimatedTotalTime,
    required this.imageUrl,
    this.videoIntroUrl,
    required this.lessons,
    this.finalQuiz,
    this.prerequisiteCourseId,
    this.isFree = true,
    this.instructorIds = const [],
    required this.createdAt,
    this.updatedAt,
  });

  /// Número de lecciones del curso
  int get lessonCount => lessons.length;

  /// Duración total calculada de lecciones
  Duration get totalLessonsDuration {
    return lessons.fold(
      Duration.zero,
      (total, lesson) => total + lesson.estimatedTime,
    );
  }
}

/// Taller (lección singular)
class Workshop {
  final String id;
  final String title;
  final String description;
  final LessonType type; // Usually video or text
  final Duration estimatedTime;
  final String content; // URL or markdown
  final List<String> tags;
  final String imageUrl;
  final bool isFree;
  final String instructorId;

  const Workshop({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.estimatedTime,
    required this.content,
    this.tags = const [],
    required this.imageUrl,
    this.isFree = true,
    required this.instructorId,
  });
}
```

### 6.3 Modelos de Usuario y Progreso

```dart
/// Perfil de riesgo del usuario
enum RiskProfile {
  conservative,
  balanced,
  aggressive,
  defensive,
}

/// Perfil del usuario en la Academia
class AcademyProfile {
  final String oderId;
  final String displayName;
  final String? avatarUrl;
  final RiskProfile? riskProfile;
  final int totalXp;
  final AcademyLevel level;
  final DateTime joinedAt;
  final List<String> savedLessonIds;
  final List<String> completedLessonIds;
  final List<String> completedCourseIds;
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastActivityAt;

  const AcademyProfile({
    required this.oderId,
    required this.displayName,
    this.avatarUrl,
    this.riskProfile,
    this.totalXp = 0,
    this.level = AcademyLevel.observer,
    required this.joinedAt,
    this.savedLessonIds = const [],
    this.completedLessonIds = const [],
    this.completedCourseIds = const [],
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastActivityAt,
  });
}

/// Nivel del academy
enum AcademyLevel {
  observer(0, 'Observador', 0),
  curious(1, 'Curioso', 100),
  beginnerInvestor(2, 'Inversionista Principiante', 300),
  apprentice(3, 'Aprendiz', 600),
  intermediateInvestor(4, 'Inversionista Intermedio', 1000),
  developingTrader(5, 'Trader en Desarrollo', 1500),
  advancedInvestor(6, 'Inversionista Avanzado', 2500),
  portfolioExpert(7, 'Experto en Portafolios', 4000),
  financialMaster(8, 'Maestro Financiero', 6000),
  investmentGuru(9, 'Gurú de la Inversión', 10000);

  final int level;
  final String displayName;
  final int xpRequired;

  const AcademyLevel(this.level, this.displayName, this.xpRequired);

  /// Calcular nivel basado en XP
  static AcademyLevel fromXp(int xp) {
    return AcademyLevel.values.reversed.firstWhere(
      (level) => xp >= level.xpRequired,
      orElse: () => AcademyLevel.observer,
    );
  }
}

/// Progreso del usuario en una lección
class LessonProgress {
  final String id;
  final String oderId;
  final String lessonId;
  final LessonStatus status;
  final Duration watchedTime; // Para videos
  final double scrollProgress; // Para texto (0.0 - 1.0)
  final DateTime startedAt;
  final DateTime? completedAt;

  const LessonProgress({
    required this.id,
    required this.oderId,
    required this.lessonId,
    this.status = LessonStatus.notStarted,
    this.watchedTime = Duration.zero,
    this.scrollProgress = 0.0,
    required this.startedAt,
    this.completedAt,
  });
}

/// Progreso del usuario en un curso
class CourseProgress {
  final String id;
  final String oderId;
  final String courseId;
  final int completedLessons;
  final int totalLessons;
  final QuizResult? finalQuizResult;
  final bool isCompleted;
  final DateTime startedAt;
  final DateTime? completedAt;
  final String? certificateUrl;

  const CourseProgress({
    required this.id,
    required this.oderId,
    required this.courseId,
    this.completedLessons = 0,
    required this.totalLessons,
    this.finalQuizResult,
    this.isCompleted = false,
    required this.startedAt,
    this.completedAt,
    this.certificateUrl,
  });

  double get completionPercentage {
    if (totalLessons == 0) return 0.0;
    return (completedLessons / totalLessons) * 100;
  }
}

/// Certificado de finalización
class Certificate {
  final String id;
  final String oderId;
  final String courseId;
  final String courseName;
  final String holderName;
  final DateTime issuedAt;
  final String verificationCode;
  final String? pdfUrl;
  final String? imageUrl;

  const Certificate({
    required this.id,
    required this.oderId,
    required this.courseId,
    required this.courseName,
    required this.holderName,
    required this.issuedAt,
    required this.verificationCode,
    this.pdfUrl,
    this.imageUrl,
  });
}
```

### 6.4 Modelos de Lead Nurturing

```dart
/// Evento de lead en el funnel
class LeadEvent {
  final String id;
  final String oderId;
  final LeadEventType type;
  final String? relatedContentId;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;

  const LeadEvent({
    required this.id,
    required this.oderId,
    required this.type,
    this.relatedContentId,
    this.metadata,
    required this.createdAt,
  });
}

/// Tipos de eventos de lead
enum LeadEventType {
  academyStarted,
  lessonViewed,
  lessonCompleted,
  quizStarted,
  quizCompleted,
  courseStarted,
  courseCompleted,
  certificateGenerated,
  ctaClicked, // Telegram CTA
  profileCompleted, // Tomó quiz de riesgo
  savedLesson, // Guardó una lección
  sharedLesson, // Compartió una lección
  downgradeDetected, // Usuario dejó de actividad
  reengagementSent, // Se envió notificación de re-engagement
}

/// CTA en el contenido
class ContentCta {
  final String id;
  final String title;
  final String subtitle;
  final CtaType type;
  final String action; // Deep link, URL, Telegram handle
  final String? courseId; // Para CTAs específicos de curso
  final int triggerLessonIndex; // Después de qué lección aparece

  const ContentCta({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.action,
    this.courseId,
    this.triggerLessonIndex = 0,
  });
}

/// Tipos de CTA
enum CtaType {
  telegram,        // Abre Telegram con mensaje
  course,          // Va a un curso específico
  consultation,    // Página de consulta
  quiz,           // Va a un quiz
  external,       // Link externo
}
```

---

## 7. LEAD NURTURING

### 7.1 El Funnel de la Academia → Cliente

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         FUNNEL DE CONVERSIÓN                            │
└─────────────────────────────────────────────────────────────────────────┘

TOFU (Top of Funnel) — CONCIENCIA
│
├── Usuario descubre Academia
│   ├── Por Telegram (mensaje de Mauri)
│   ├── Por recomendación de amigo
│   ├── Por contenido compartido
│   └── Por búsqueda orgánica
│
├── Usuario entra a Academia
│   ├── Ve Home con progreso en 0
│   ├── Ve "Continuar" vacío
│   └── Ve cursos disponibles
│
└── Estado: Visitante anónimo o basic user

MOFU (Middle of Funnel) — CONSIDERACIÓN
│
├── Usuario inicia primer curso
│   ├── Completa 1-2 lecciones
│   ├── Guarda alguna lección
│   └── Empieza a familiarizarse con Mauri
│
├── Usuario toma Quiz de Perfil
│   ├── Descubre su perfil de riesgo
│   ├── Recibe recomendaciones personalizadas
│   └── Proporciona email (opcional)
│
├── Usuario completa primer curso
│   ├── Obtiene certificado
│   ├── Ve CTA hacia servicios
│   └── Sigue con siguiente curso
│
└── Estado: Lead tibio (conoce a Mauri, aún no ha contratado)

BOFU (Bottom of Funnel) — DECISIÓN
│
├── Usuario termina 2+ cursos
│   ├── Ya tiene conocimiento sólido
│   ├── Ya confío en Mauri
│   └── Busca cómo contratar
│
├── Usuario interactúa con CTAs
│   ├── Clic en "Hablar con Mauri"
│   ├── Abre Telegram con mensaje predefinido
│   └── Mensaje: "Hola, hice el curso de Fundamentos
│       y quiero saber más sobre el Plan Foundation"
│
└── Estado: Lead quente — listo para conversion

CONVERSIÓN
│
├── Usuario contacta por Telegram
├── Mauri o su equipo responde
├── Se agenda llamada/consulta
├── Se presenta propuesta
└── Usuario contrata (Plan Foundation, Performance, etc.)

POST-VENTA
├── Usuario se convierte en cliente VERTIX
├── Accede a contenido premium (V2)
├── Sigue en Academia (mantiene engagement)
└── Potencial para upsell o referidos
```

### 7.2 CTAs Dentro de las Lecciones

#### CTA Posición 1: Final de Cada Lección (No intrusive)
```
┌─────────────────────────────────────┐
│ 💡 ¿Listo para dar el siguiente paso?│
│                                     │
│ Mauri puede ayudarte a crear tu     │
│ portafolio personalizado.            │
│                                     │
│ [ → Hablar con Mauri por Telegram ] │
│                                     │
│ o continúa con la siguiente lección │
└─────────────────────────────────────┘
```

#### CTA Posición 2: Al Completar un Módulo
```
┌─────────────────────────────────────┐
│ 🎉 ¡Módulo completado!              │
│                                     │
│ Has aprendido los fundamentos.      │
│ ¿Listo para ponerlo en práctica?   │
│                                     │
│ [ → Agenda consulta gratuita ]     │
│                                     │
│ o continúa al siguiente módulo     │
└─────────────────────────────────────┘
```

#### CTA Posición 3: Al Completar un Curso
```
┌─────────────────────────────────────┐
│ 🏆 ¡Curso completado!                │
│                                     │
│ Ahora tienes las bases para         │
│ empezar a invertir.                 │
│                                     │
│ Para crear tu portafolio con        │
│ guía personalizada:                │
│                                     │
│ [ → Contactar a Mauri ]            │
│                                     │
│ [ → Descargar certificado ]        │
└─────────────────────────────────────┘
```

#### CTA Posición 4: Quiz de Perfil (Al Final)
```
┌─────────────────────────────────────┐
│ 📊 Basado en tus respuestas...     │
│                                     │
│ Tu perfil es EQUILIBRADO            │
│                                     │
│ Mauri recomienda [estrategia]      │
│ para alguien como tú.              │
│                                     │
│ [ → Recebir guía personalizada ]   │
│                                     │
│ [ → Ver lecciones para tu perfil ] │
└─────────────────────────────────────┘
```

### 7.3 Trigger Points para CTAs

| Trigger | Condición | CTA Mostrado |
|---------|-----------|-------------|
| Fin de lección 1 | Siempre | "Siguiente lección" + sutil CTA |
| Fin de lección 3 | Si usuario guarda lecciones | CTA hacia servicios |
| Completar curso | Siempre | CTA fuerte + certificado |
| Quiz perfil completado | Siempre | CTA personalizado según perfil |
| 5+ lecciones completadas | Si no ha visto CTA servicios | Recordatorio suave |
| Strike broken (3 días sin actividad) | Re-engagement email/push | "Te extrañamos, continua donde estás" |
| 80% de quiz incorrecto | Si score < 50% | "Mauri puede explicarte esto" |

### 7.4 Mensajes Predefinidos para Telegram

```
Opción 1: Contacto general
"Hola Mauri, estoy aprendiendo inversión en la Academia de VERTIX y quiero saber más sobre cómo puedes ayudarme."

Opción 2: Después de quiz de perfil
"Hola Mauri, hice el quiz de perfil y salí [PERFIL]. Me gustaría una guía personalizada."

Opción 3: Después de curso completado
"Hola, completé el curso de [NOMBRE] en la Academia y estoy listo para crear mi portafolio. ¿Podemos hablar?"

Opción 4: Pregunta específica
"Hola, tengo una pregunta sobre [TEMA] que vi en la Academia."
```

### 7.5 Lead Scoring

Basado en engagement, podemos puntuar leads:

| Acción | Puntos |
|--------|--------|
| Completar perfil (quiz riesgo) | +20 |
| Ver >50% de lección | +5 |
| Completar lección | +10 |
| Guardar lección | +3 |
| Compartir lección | +5 |
| Completar quiz | +15 |
| Completar curso | +50 |
| Click en CTA Telegram | +100 |

| Score | Segmento | Acción |
|-------|----------|--------|
| 0-30 | Cold | Nurturing con contenido |
| 31-100 | Warm | Seq emails con CTAs |
| 101-200 | Hot | Outreach personal |
| 201+ | Very Hot | Priority outreach |

---

## 8. TECHNICAL APPROACH

### 8.1 Stack Tecnológico

```
┌─────────────────────────────────────────────────────────────┐
│                        FRONTEND                             │
│                         Flutter 3.x                         │
│              (iOS, Android, Web, macOS, Windows)            │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                     BACKEND / SERVICES                       │
├─────────────────────────────────────────────────────────────┤
│  Firebase Auth          │ Autenticación de usuarios         │
│  Firebase Firestore     │ Base de datos (users, progress)  │
│  Firebase Storage       │ Videos, imágenes, PDFs            │
│  Cloud Functions        │ Lógica de negocio, CTAs, emails  │
│  Firebase Hosting       │ App web (opcional)              │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      CONTENT LAYER                           │
├─────────────────────────────────────────────────────────────┤
│  CMS (Contentful o Strapi) │ Gestión de cursos/lecciones   │
│  Video Hosting            │ YouTube embebido o Mux         │
│  CDN                      │ CloudFlare para assets          │
└─────────────────────────────────────────────────────────────┘
```

### 8.2 Arquitectura de Carpetas (Flutter)

```
lib/
├── main.dart
├── app.dart
│
├── academy/
│   ├── academy.dart                 # Pantalla principal
│   ├── academy_home_screen.dart
│   ├── courses_screen.dart
│   ├── course_detail_screen.dart
│   ├── lesson_screen.dart
│   ├── quiz_screen.dart
│   ├── progress_screen.dart
│   ├── leaderboard_screen.dart
│   └── saved_screen.dart
│
├── models/
│   ├── lesson.dart
│   ├── course.dart
│   ├── quiz.dart
│   ├── user_progress.dart
│   ├── certificate.dart
│   └── lead_event.dart
│
├── repositories/
│   ├── course_repository.dart
│   ├── progress_repository.dart
│   └── user_repository.dart
│
├── services/
│   ├── academy_service.dart         # Lógica de negocio
│   ├── progress_service.dart       # Tracking de progreso
│   ├── gamification_service.dart   # XP, niveles
│   ├── notification_service.dart   # Re-engagement
│   ├── deep_link_service.dart      # Manejo de links
│   └── analytics_service.dart      # Tracking de eventos
│
├── widgets/
│   ├── lesson_card.dart
│   ├── course_card.dart
│   ├── progress_bar.dart
│   ├── quiz_question.dart
│   ├── certificate_view.dart
│   ├── cta_banner.dart
│   ├── leaderboard_item.dart
│   └── gamification_badge.dart
│
├── theme/
│   └── academy_theme.dart          # Colores específicos
│
└── config/
    ├── routes.dart
    ├── constants.dart              # XP por acción, niveles
    └── deep_links.dart
```

### 8.3 Content Storage Strategy

```
┌─────────────────────────────────────────────────────────────┐
│                      CONTENT STRUCTURE                       │
└─────────────────────────────────────────────────────────────┘

Firestore Structure:
├── users/
│   └── {oderId}/
│       ├── profile/
│       │   ├── displayName
│       │   ├── email
│       │   ├── riskProfile
│       │   ├── totalXp
│       │   └── level
│       ├── progress/
│       │   └── {courseId}/
│       │       ├── completedLessons: []
│       │       ├── currentLesson: string
│       │       ├── quizResults: []
│       │       ├── startedAt: timestamp
│       │       └── completedAt: timestamp?
│       ├── saved/
│       │   └── lessonIds: []
│       └── events/
│           └── [{type, contentId, timestamp}]
│
├── courses/
│   └── {courseId}/
│       ├── meta/
│       │   ├── title, description, level
│       │   ├── imageUrl, videoIntroUrl
│       │   └── prerequisiteCourseId
│       └── lessons/
│           └── [{lessonId, order}]
│
├── lessons/
│   └── {lessonId}/
│       ├── title, description, type
│       ├── estimatedMinutes
│       ├── contentUrl          # Video URL o Markdown
│       ├── tags: []
│       └── isFree: boolean
│
├── quizzes/
│   └── {quizId}/
│       ├── title
│       ├── questions: [{
│       │     text,
│       │     options: [],
│       │     correctIndex,
│       │     explanation
│       │   }]
│       └── passingScore
│
├── certificates/
│   └── {certId}/
│       ├── oderId
│       ├── courseId
│       ├── issuedAt
│       └── verificationCode
│
└── leaderboard/
    └── weekly/
        └── [{rank, oderId, xp, country}]
```

### 8.4 Video Hosting Strategy

| Opción | Pros | Cons | Recomendación |
|--------|------|------|---------------|
| **YouTube embebido** | Gratis, CDN global, familiar | Ads competivas, no premium feel | ✅ MVP |
| **Vimeo** | Sin ads, más profesional | $$, limitado embeds | V2 si hay budget |
| **Mux** | Optimizado para devs, analytics | Nuevo, pricing por uso | V2+ |
| **Firebase Storage + Stream** | Control total, barato | Engineering effort | V3 |

**Para MVP:**
- Usar YouTube embebido con `youtube_player_flutter` o `webview_flutter`
- Videos en canal de Mauri (o VERTIX)
- No monetizar videos (sin ads)
- Marcar como "no listados" para nopol públicos en YouTube

### 8.5 Progress Tracking

```dart
/// Service para tracking de progreso
class ProgressService {
  /// Marca lección como vista (incrementa viewedTime para videos)
  Future<void> trackLessonProgress({
    required String oderId,
    required String lessonId,
    Duration watchedTime,
    double scrollProgress,
  });

  /// Marca lección como completada
  Future<void> markLessonCompleted({
    required String oderId,
    required String lessonId,
  });

  /// Check si lección está desbloqueada (prerrequisitos)
  Future<bool> isLessonUnlocked({
    required String oderId,
    required String lessonId,
  });

  /// Get progreso de curso para usuario
  Future<CourseProgress> getCourseProgress({
    required String oderId,
    required String courseId,
  });

  /// Get todas las lecciones completadas por usuario
  Future<List<String>> getCompletedLessons(String oderId);

  /// Get streak actual
  Future<int> getCurrentStreak(String oderId);

  /// Award XP a usuario
  Future<void> awardXp({
    required String oderId,
    required int xp,
    required XpReason reason,
  });
}
```

### 8.6 Offline Support

```
┌─────────────────────────────────────────────────────────────┐
│                      OFFLINE STRATEGY                      │
└─────────────────────────────────────────────────────────────┘

LEVEL 1: Basic Offline (MVP)
├── Progreso se guarda localmente (SharedPreferences/Isar)
├── Al reconectar, sincroniza con Firestore
├── Conflict resolution: Last-write-wins con timestamp
└── Lecciones NO offline por defecto

LEVEL 2: Downloadable Content (V2)
├── Usuario puede marcar lección para download
├── Videos se descargan en Firebase Storage local
├── Imágenes se cachean automáticamente
├── Storage management en Settings
└── "¿Descargar para offline?" prompt

LEVEL 3: Full Offline (V2+)
├── Todo contenido descargable
├── Progress offline se sincroniza después
├── Certificados accesibles offline
└── Búsqueda local funciona offline
```

### 8.7 Deep Linking

```
┌─────────────────────────────────────────────────────────────┐
│                       DEEP LINKS                            │
└─────────────────────────────────────────────────────────────┘

vertix.app/academia                          → Home de Academia
vertix.app/academia/curso/{courseId}         → Detalle de curso
vertix.app/academia/leccion/{lessonId}       → Lección específica
vertix.app/academia/quiz/{quizId}            → Quiz específico
vertix.app/academia/progreso                 → Mi progreso
vertix.app/academia/certificado/{certId}     → Certificado
vertix.app/academia/leaderboard              → Leaderboard

Para Firebase Dynamic Links:
academy://vertix.app/lesson/{id}
academy://vertix.app/course/{id}
academy://vertix.app/quiz/{id}
```

### 8.8 Analytics y Eventos

```dart
/// Eventos a trackear
enum AcademyEvent {
  // Navegación
  academyOpened,
  courseViewed,
  lessonViewed,
  lessonCompleted,
  quizStarted,
  quizCompleted,
  progressViewed,

  // Engagement
  lessonSaved,
  lessonShared,
  certificateViewed,
  certificateDownloaded,

  // CTAs
  ctaClicked,
  telegramOpened,

  // Gamificación
  levelUp,
  streakMilestone,

  // Errores
  videoLoadFailed,
  quizSubmitFailed,
}

/// Properties por evento
Map<String, dynamic> eventProperties = {
  'courseId': string,
  'lessonId': string,
  'quizId': string,
  'lessonType': 'video' | 'text',
  'timeSpent': duration,
  'quizScore': number,
  'ctaType': string,
  // etc.
};
```

---

## 9. MVP SCOPE

### 9.1 V1 — Launch (Semanas 1-6)

**Objetivo:** Primeros 100 estudiantes, validar funnel, iterar en contenido.

#### Incluido ✅

| Feature | Descripción |
|---------|-------------|
| Home de Academia | Progreso general, continuar, cursos destacados |
| Lista de Cursos | Ver todos los cursos disponibles |
| Detalle de Curso | Info + lecciones + progreso |
| Lección Video | Video player con controles básicos |
| Lección Texto | Renderizado de markdown |
| Progreso por Lección | Completado automático (90% video) |
| Guardar Lecciones | Favorite con ❤️ |
| Share Lección | Link + imagen |
| Quiz con Feedback | 5 quizzes (1 por curso + perfil) |
| Progreso Total | Dashboard con XP + streak |
| CTAs a Telegram | Post-lección + post-curso |
| Auth Basic | Firebase Auth (email o Telegram) |

#### NO Incluido ❌

| Feature | Pospuesto a |
|---------|-------------|
| Certificados | V2 |
| Leaderboard | V2 |
| Offline download | V2 |
| Filtros de búsqueda | V2 |
| Notificaciones push | V2 |
| Multi-idioma | V2 |
| Lecciones avanzadas (Psicología, Impuestos) | V2 |
| Gamificación completa (niveles visuales) | V2 |
| Lecciones de texto mejoradas (interactivas) | V2 |
| Deep linking complejo | V2 |

### 9.2 V2 — Engagement (Semanas 7-12)

| Feature | Descripción |
|---------|-------------|
| Certificados | PDF con verificación QR |
| Leaderboard | Rankings semanales/globales |
| Offline Download | Videos para ver sin internet |
| Notificaciones | Re-engagement, streak reminders |
| Más cursos | Psicología, Impuestos |
| Talleres | Lecciones singulares destacadas |
| Búsqueda | Filtros por tags, tipo, nivel |
| Gamificación | Niveles visuales, badges, streak animations |

### 9.3 V3 — Monetization (Mes 4+)

| Feature | Descripción |
|---------|-------------|
| Freemium | Lecciones básicas gratis, premium pagadas |
| Cursos exclusivos | Contenido solo para miembros |
| Certificados profesionales | Para empresas |
| Comunidad | Foro/discusión por curso |

---

## 10. ROADMAP DE CONTENIDO

### Fase 1: Foundation (Mes 1-2)

| Contenido | Estado | Notas |
|-----------|--------|-------|
| Fundamentos de Inversión | ✅ Listo para grabar | 5 lecciones + 1 quiz |
| Lectura de Mercado | 🔨 En producción | 6 lecciones + 1 quiz |
| Estrategias de Inversión | 📋 Outline listo | 5 lecciones + 1 quiz |
| Taller: ¿Qué es el S&P 500? | ✅ Listo para grabar | 5 min |
| Taller: ETFs vs Fondos Mutuos | 🔨 En producción | 8 min |
| Taller: Cómo leer tu estado de cuenta | 📋 Outline listo | 10 min |

### Fase 2: Expansion (Mes 3-4)

| Contenido | Estado |
|-----------|--------|
| Psicología del Dinero (5 lecciones) | 📋 Plan |
| Impuestos y Aspectos Legales (4 lecciones) | 📋 Plan |
| Taller: Primeros $1,000 invertidos | 📋 Plan |
| Taller: Dollar Cost Averaging | 📋 Plan |
| Taller: Qué hacer cuando el mercado cae | 📋 Plan |
| Taller: Breakfast with Dividends | 📋 Plan |

### Fase 3: Advanced (Mes 5-6)

| Contenido | Estado |
|-----------|--------|
| Curso: Portafolio Paso a Paso ($10K, $50K, $100K) | 📋 Plan |
| Curso: ETFs Sectoriales Profundo | 📋 Plan |
| Curso: Análisis Fundamental | 📋 Plan |
| Quiz: Anual de Conocimiento | 📋 Plan |

---

## APPENDIX A: Ejemplo de Quiz Completo

### Quiz: ¿Cuál es tu Perfil de Riesgo?

```json
{
  "id": "quiz-risk-profile",
  "title": "¿Cuál es tu Perfil de Riesgo?",
  "description": "Descubre qué tipo de inversionista eres y qué estrategia te conviene.",
  "timeLimit": null,
  "passingScore": 0,
  "questions": [
    {
      "id": "q1",
      "question": "¿Cuánto tiempo planeas mantener tu inversión antes de necesitar el dinero?",
      "type": "singleChoice",
      "options": [
        {"id": "a", "text": "Menos de 1 año"},
        {"id": "b", "text": "1-3 años"},
        {"id": "c", "text": "3-7 años"},
        {"id": "d", "text": "Más de 7 años"}
      ],
      "correctOptionIndex": null,
      "explanation": "El horizonte de tiempo es clave para definir tu estrategia. A mayor tiempo, más riesgo puedes tomar."
    },
    {
      "id": "q2",
      "question": "Si tu inversión de $10,000 perdiera $2,500 en una semana (25%), ¿qué harías?",
      "type": "singleChoice",
      "options": [
        {"id": "a", "text": "Vendo todo inmediatamente para evitar perder más"},
        {"id": "b", "text": "Vendo la mitad y espero a ver qué pasa"},
        {"id": "c", "text": "No hago nada, sigo mi plan original"},
        {"id": "d", "text": "Compro más a estos precios reducidos"}
      ],
      "correctOptionIndex": null,
      "explanation": "Las caídas temporales son normales. Si tu portafolio está bien diversificado, usualmente lo mejor es no actuar por pánico."
    },
    {
      "id": "q3",
      "question": "¿Qué describe mejor tus objetivos de inversión?",
      "type": "singleChoice",
      "options": [
        {"id": "a", "text": "Preservar mi capital, no quiero perder nada"},
        {"id": "b", "text": "Un crecimiento moderado, estoy dispuesto a ver波动 pequeña"},
        {"id": "c", "text": "Maximizar returns, puedo tolerar pérdidas significativas"},
        {"id": "d", "text": "Protección extrema, invierto solo en lo más seguro"}
      ],
      "correctOptionIndex": null,
      "explanation": "Tus objetivos definen tu estrategia. No hay respuesta correcta — depende de tu situación y preferencias."
    },
    {
      "id": "q4",
      "question": "¿Has invertido dinero antes en bolsa, fondos, o ETFs?",
      "type": "singleChoice",
      "options": [
        {"id": "a", "text": "No, nunca he invertido"},
        {"id": "b", "text": "Sí, pero hace más de 2 años"},
        {"id": "c", "text": "Sí, actualmente tengo inversiones"},
        {"id": "d", "text": "He invertido múltiples veces y me considero experimentado"}
      ],
      "correctOptionIndex": null,
      "explanation": "La experiencia previa influye en tu perfil, pero no lo define todo. Lo importante es tu tolerancia actual al riesgo."
    },
    {
      "id": "q5",
      "question": "¿Cuál es tu principal fuente de ingresos?",
      "type": "singleChoice",
      "options": [
        {"id": "a", "text": "Trabajo dependent (empleado con salario fijo)"},
        {"id": "b", "text": "Trabajo independiente o freelance variable"},
        {"id": "c", "text": "Tengo mi negocio o varias fuentes de ingreso"},
        {"id": "d", "text": "Soy jubilado/pensionado"}
      ],
      "correctOptionIndex": null,
      "explanation": "La estabilidad de tus ingresos afecta cuánto riesgo puedes tomar con inversiones."
    }
  ]
}
```

**Cálculo del perfil según respuestas:**

| Respuesta | Conservador | Equilibrado | Agresivo | Defensivo |
|-----------|--------------|-------------|----------|-----------|
| Q1: a | +2 | +1 | 0 | +1 |
| Q1: b | +1 | +2 | +1 | 0 |
| Q1: c | 0 | +1 | +2 | 0 |
| Q1: d | 0 | 0 | +2 | 0 |
| Q2: a | +2 | 0 | 0 | 0 |
| Q2: b | +1 | +1 | 0 | 0 |
| Q2: c | 0 | +1 | +1 | 0 |
| Q2: d | 0 | 0 | +2 | 0 |
| Q3: a | +2 | 0 | 0 | +1 |
| Q3: b | 0 | +2 | 0 | 0 |
| Q3: c | 0 | 0 | +2 | 0 |
| Q3: d | 0 | 0 | 0 | +2 |
| Q4: a | +1 | +1 | 0 | 0 |
| Q4: b | 0 | +1 | +1 | 0 |
| Q4: c | 0 | +1 | +1 | 0 |
| Q4: d | 0 | 0 | +2 | 0 |
| Q5: a | +1 | +1 | 0 | +1 |
| Q5: b | 0 | +1 | +1 | 0 |
| Q5: c | 0 | 0 | +2 | 0 |
| Q5: d | +1 | +1 | 0 | +1 |

**Resultado:** El perfil con mayor puntaje total gana. En caso de empate, se toma el más conservador por defecto.

---

## APPENDIX B: Checklist de Producción de Contenido

### Para Cada Lección Video:

- [ ] Outline aprobado por PM
- [ ] Script escrito (timestamps incluidos)
- [ ] Grabación de video (Mauri o screencast)
- [ ] Video editado (intros, Outros, graphics)
- [ ] Thumbnail diseñado
- [ ] Subtítulos en español (SRT)
- [ ] Subtítulos en inglés (opcional V2)
- [ ] Upload a YouTube (no listado)
- [ ]Metadata en CMS (título, descripción, tags)
- [ ] QA: Ver video en app
- [ ] Link en la base de datos de lecciones

### Para Cada Lección Texto:

- [ ] Outline aprobado por PM
- [ ] Contenido escrito en Markdown
- [ ] Revisión de estilo y tono
- [ ] Imágenes/gráficos creados
- [ ] QA: Renderizado en app
- [ ] Metadata en CMS

### Para Cada Quiz:

- [ ] Outline de preguntas aprobado
- [ ] Preguntas escritas (5-15 según quiz)
- [ ] Respuestas correctas verificadas
- [ ] Explicaciones escritas (tono de Mauri)
- [ ] Feedback final diseñado
- [ ] Integración en CMS
- [ ] QA: Flujo completo en app
- [ ] Verificación de scoring

---

## APPENDIX C: Métricas de Éxito

### North Star Metric
**"Usuarios que completan su primera lección + contactan por Telegram dentro de 7 días"**

### KPIs por Fase

| Métrica | Target V1 | Target V2 |
|---------|-----------|-----------|
| Estudiantes que inician Academia | 500 | 5,000 |
| Lecciones completadas/estudiante | 3 | 8 |
| Tasa de completitud de curso | 20% | 35% |
| Quiz completados/estudiante | 1 | 3 |
| Leads que contactan por Telegram | 10% | 15% |
| Tasa de conversión a cliente | 5% | 8% |
| NPS (Net Promoter Score) | 40+ | 50+ |
| DAU/MAU ratio | 20% | 30% |

---

**Documento creado por:** Subagent (PM Simulation)  
**Para:** VERTIX — Mauri Esp  
**Fecha:** 2026-03-30  
**Versión:** 1.0  
**Estado:** Listo para review
