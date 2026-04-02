# VERTIX App — Especificación

## 1. Concept & Vision

App móvil de Vertix para coaching de inversión vía Telegram. La app presenta el servicio de manera profesional y facilita el primer contacto por Telegram. Diseño premium, financiero, confiable — el usuario debe sentir que está tratando con expertos.

## 2. Design Language

### Aesthetic Direction
Fintech premium latino — limpio, profesional, navy/dorado. Inspiración: apps de wealth management pero con calidez latina.

### Color Palette
- Primary: `#0F2A4A` (Navy profundo)
- Secondary: `#D4AF37` (Dorado)
- Accent: `#1E88E5` (Azul brillante)
- Background: `#FFFFFF`
- Surface: `#F8FAFC`
- Text Primary: `#1A1A2E`
- Text Secondary: `#64748B`
- Success: `#10B981`
- Error: `#EF4444`

### Typography
- Headings: Inter Bold (Google Fonts)
- Body: Inter Regular
- Accent/Numbers: Inter SemiBold

### Spatial System
- Base unit: 8px
- Padding: 16px, 24px, 32px
- Card radius: 16px
- Button radius: 12px

## 3. Layout & Structure

### Pantallas
1. **Splash Screen** — Logo + tagline
2. **Home** — Hero, Trust Bar, Planes, Perfiles, CTA
3. **Planes** — Detalle de 4 planes
4. **Perfiles** — 4 perfiles de riesgo
5. **FAQ** — Preguntas frecuentes
6. **Contacto** — CTA Telegram + email

### Navegación
- Bottom Navigation Bar con 4 tabs: Inicio, Planes, Perfiles, Contacto

## 4. Features & Interactions

### Core Features
- Scroll through landing content
- View pricing plans
- View investment profiles
- FAQ accordion
- CTA: Abrir Telegram con mensaje predefinido
- Compartir app

### Interactions
- Tap en plan → expandir detalles
- Tap en FAQ → accordion
- Tap en CTA Telegram → abrir app con mensaje
- Pull to refresh en listas

## 5. Component Inventory

### AppBar
- Logo izquierda
- Título centro
- Share botón derecha

### Hero Section
- Headline grande
- Subtitle
- Badge "vía Telegram"
- CTA button

### Trust Bar
- 4 métricas en grid
- Iconos + números + labels

### Plan Card
- Nombre plan
- Precio
- Lista features
- CTA button

### Profile Card  
- Nombre perfil
- Range retorno
- Descripción
- Tags

### FAQ Item
- Pregunta clickeable
- Respuesta expandible

### Bottom Nav
- 4 iconos
- Labels
- Activo/inactivo states

## 6. Technical Approach

### Stack
- Flutter 3.24.0
- Dart 3.5.0
- StatefulWidget + Provider para estado
- Material Design 3

### Dependencies
- google_fonts: ^6.1.0
- url_launcher: ^6.2.5
- share_plus: ^8.0.3

### Architecture
```
lib/
  main.dart
  theme/
    app_theme.dart
  screens/
    home_screen.dart
    plans_screen.dart
    profiles_screen.dart
    contact_screen.dart
  widgets/
    hero_section.dart
    trust_bar.dart
    plan_card.dart
    profile_card.dart
    faq_item.dart
    bottom_nav.dart
```

## 7. Content

### Planes
1. **Entrada** — $20 | Consulta inicial
2. **Fundación** — $350 | Portafolio completo
3. **Seguimiento** — $149/mes | Soporte continuo
4. **Performance** — 0% + 15% fee sobre ganancias

### Perfiles
1. **Conservador** — Preservación de capital
2. **Equilibrado** — Crecimiento moderado
3. **Agresivo** — Maximizar returns
4. **Defensivo** — Protección extrema

### FAQ Topics
- ¿Cómo empiezo?
- ¿Qué broker uso?
- ¿Cuánto dinero necesito?
- ¿Estás regulado?
- ¿Qué incluye el seguimiento?
