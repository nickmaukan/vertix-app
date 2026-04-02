# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

VERTIX is a Flutter SaaS app for investment coaching via Telegram. It provides portfolio management, a simulator for projected returns, an academy for learning, and resource downloads.

## Build Commands

```bash
flutter pub get              # Install dependencies
flutter run                  # Run in development
flutter build apk --debug    # Debug APK (primary build target)
flutter build apk --release  # Release APK
```

## Architecture

**State Management**: Provider with ChangeNotifier. Four main providers:
- `NavigationProvider` — controls bottom nav tab index
- `PortfolioProvider` — mock portfolio data, positions, recommendations
- `AcademiaProvider` — course and lesson progress
- `RecursosProvider` — downloadable resources

**Navigation**: Single `MainNavigation` widget with `IndexedStack` for 6 tabs:
1. HomeScreen (landing with hero, features, pricing preview)
2. SimuladorScreen (investment simulator)
3. DashboardScreen (portfolio overview)
4. AcademiaScreen (courses)
5. RecursosScreen (downloads)
6. ContactScreen

**Theme**: `AppTheme` class defines all design tokens (colors, spacing, radius). Uses Google Fonts Inter.

**Key Models**:
- `Portfolio` — contains positions, recommendations, profile type, total value
- `Position` — ticker, shares, current price, cost basis, asset class
- `Recommendation` — investment advice with status (pendiente/completada)
- `ProfileType` — risk profile (conservador, moderado, agresivo, etc.)
- `AssetClass` — etf, accion, bono, etc.

**Data**: Mock data pattern — services return hardcoded demo data (e.g., `Portfolio.mock()`). No real API integration.

**Academy**: Separate theme in `AcademiaTheme`, separate provider in `providers/academia/academia_provider.dart`, with `Curso` and `Leccion` models.

## Language

Spanish neutral (no voseo) for UI text. Code in English.
