# 🚀 VERTIX App

Aplicación SaaS de VERTIX - Gestión empresarial integral para agencias y consultoras.

## 📋 Descripción

VERTIX es una aplicación móvil construida con Flutter que proporciona herramientas de gestión empresarial, incluyendo:

- 📊 Dashboard con métricas clave
- 👥 Gestión de clientes
- 📱 Aplicaciones (apps) personalizables
- 📚 Academia de formación
- 📞 Contactos y CRM
- 💰 Recursos y herramientas

## ✨ Características

- 🎨 **UI Moderna** - Diseño Material 3 con tema oscuro
- 📱 **Multi-plataforma** - iOS y Android
- ⚡ **Rápido** - Construido con Flutter
- 🔄 **En tiempo real** - Sincronización de datos
- 🔐 **Seguro** - Autenticación y permisos

## 🛠️ Tecnologías

- **Flutter** - Framework UI
- **Dart** - Lenguaje de programación
- **Provider** - Gestión de estado
- **Material 3** - Sistema de diseño

## 📦 Instalación

### Requisitos

- Flutter SDK 3.x
- Android Studio / Xcode
- Android SDK 34+

### Desarrollo

```bash
# Clonar el repositorio
git clone https://github.com/nickmaukan/vertix-app.git
cd vertix-app

# Instalar dependencias
flutter pub get

# Ejecutar en modo desarrollo
flutter run

# Build debug APK
flutter build apk --debug

# Build release APK
flutter build apk --release
```

## 🏗️ Estructura del Proyecto

```
lib/
├── main.dart              # Punto de entrada
├── models/                # Modelos de datos
├── providers/             # Estado global
├── screens/               # Pantallas principales
│   ├── home_screen.dart
│   ├── academy_screen.dart
│   ├── recursos_screen.dart
│   └── contact_screen.dart
├── widgets/               # Componentes reutilizables
└── services/             # Servicios API
```

## 📱 Screenshots

> _(Agregar screenshots del app)_

## 🔧 Configuración

### Variables de Entorno

Crear `.env` en la raíz:

```env
API_URL=https://api.vertix.app
API_KEY=your_api_key
```

### Android

El APK se genera en:
```
build/app/outputs/flutter-apk/app-release.apk
```

## 🤝 Contribuir

1. Fork el repositorio
2. Crear branch (`git checkout -b feature/nueva-funcion`)
3. Commit cambios (`git commit -am 'Agregar nueva función'`)
4. Push al branch (`git push origin feature/nueva-funcion`)
5. Crear Pull Request

## 📄 Licencia

MIT License - Ver archivo [LICENSE](LICENSE)

## 👨‍💻 Autor

**Mauri Esp** - [@Maukanx](https://t.me/Maukanx)

## 🔗 Enlaces

- 🌐 [VERTIX Website](https://vertix.app)
- 📱 [Google Play Store](https://play.google.com)
- 📧 Soporte: soporte@vertix.app
