# TimerKator - Aplicación Flutter

Aplicación de gestión de vacaciones y días festivos desarrollada con Flutter.

## Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versión 3.9.2 o superior)
- [Node.js](https://nodejs.org/) (para el backend)
- [Git](https://git-scm.com/)
- Android Studio o Xcode (para emuladores)
- Visual Studio Code (recomendado)

## Configuración del Backend

Esta aplicación requiere un servidor backend Express/Node.js para funcionar correctamente.

### 1. Clonar el repositorio del backend

```bash
git clone https://github.com/mawelCaballero/express-nodejs.git
cd express-nodejs
```

### 2. Instalar dependencias del backend

```bash
npm install
```

### 3. Configurar variables de entorno

Crea un archivo `.env` en la raíz del proyecto backend con las variables necesarias (consulta con el equipo de desarrollo).

### 4. Iniciar el servidor backend

```bash
npm run dev
```

El servidor debería estar corriendo en `http://localhost:3000`

**IMPORTANTE:** El backend debe estar corriendo antes de iniciar la aplicación Flutter.

## Configuración de la Aplicación Flutter

### 1. Clonar el repositorio

```bash
git clone <url-del-repositorio>
cd flutter_application_1
```

### 2. Instalar dependencias de Flutter

```bash
flutter pub get
```

### 3. Añadir assets

Asegúrate de tener la imagen `timerkator.png` en la carpeta:
```
assets/images/timerkator.png
```

### 4. Configurar emulador

#### Para Android (usando Android Studio):
```bash
# Listar emuladores disponibles
flutter emulators

# Iniciar un emulador
flutter emulators --launch <emulator_id>
```

#### Para iOS (solo macOS):
```bash
# Abrir simulador
open -a Simulator
```

### 5. Ejecutar la aplicación

#### Opción 1: Desde la terminal
```bash
flutter run
```

#### Opción 2: Desde VS Code
- Presiona `F5` o usa el botón "Run"
- Selecciona el dispositivo/emulador

### 6. Hot Reload durante el desarrollo

Una vez que la aplicación está corriendo:
- Presiona `r` en la terminal para hot reload
- Presiona `R` para hot restart
- Presiona `q` para salir

## Configuración Específica para Android Emulator

Si estás usando el emulador de Android, la aplicación está configurada para conectarse al backend usando la IP `10.0.2.2` en lugar de `localhost`.

**Archivo:** `lib/services/auth_service.dart`
```dart
static const String baseUrl = 'http://10.0.2.2:3000/v1';
```

### Para otros entornos:

- **iOS Simulator:** Usa `http://localhost:3000/v1`
- **Dispositivo físico:** Usa la IP local de tu máquina (ej: `http://192.168.1.X:3000/v1`)
- **Chrome/Web:** Usa `http://localhost:3000/v1`

## Estructura del Proyecto

```
lib/
├── main.dart                      # Punto de entrada de la aplicación
├── screens/
│   ├── login_screen.dart          # Pantalla de login
│   ├── home_screen.dart           # Pantalla principal con navegación
│   ├── estadisticas_screen.dart   # Pantalla de estadísticas
│   ├── datos_personales_screen.dart # Pantalla de datos personales
│   └── calendario_screen.dart     # Pantalla de calendario
└── services/
    └── auth_service.dart          # Servicio de autenticación y API

assets/
└── images/
    └── timerkator.png             # Logo/imagen de fondo
```

## Funcionalidades

### Autenticación
- Login con email y password
- Validación de credenciales mediante API
- Token de acceso JWT

### Estadísticas
- Días de vacaciones totales
- Días disfrutados
- Public holidays
- Sick leaves

### Navegación
- Bottom Navigation Bar con 3 secciones:
  - Estadísticas
  - Datos Personales
  - Calendario
- Botón de logout siempre disponible

## Endpoints de la API

La aplicación consume los siguientes endpoints:

- `POST /v1/auth/login` - Autenticación de usuario
- `GET /v1/users/{userId}/settings` - Configuración del usuario
- `GET /v1/users/{userId}/calendar/{year}` - Calendario del año

## Solución de Problemas

### Error de conexión con el backend

1. Verifica que el backend esté corriendo en `http://localhost:3000`
2. Comprueba que estás usando la URL correcta según tu plataforma
3. Revisa los logs del backend para ver si hay errores

### Error al cargar la imagen

1. Verifica que la imagen existe en `assets/images/timerkator.png`
2. Ejecuta `flutter pub get` después de añadir assets
3. Haz un hot restart (`R`) en lugar de hot reload (`r`)

### Problemas con dependencias

```bash
# Limpiar caché y reinstalar
flutter clean
flutter pub get
```

## Colores del Tema

- Color principal: `#0056b3`
- AppBar: `#047584`
- Foreground: Blanco

## Desarrollo

Para contribuir al proyecto:

1. Crea una nueva rama desde `main`
2. Realiza tus cambios
3. Asegúrate de que todo funciona correctamente
4. Crea un Pull Request

## Recursos Adicionales

- [Documentación de Flutter](https://docs.flutter.dev/)
- [Documentación del Backend](https://github.com/mawelCaballero/express-nodejs)
- [Guía de Material Design](https://material.io/design)

## Licencia

[Especificar licencia]

## Contacto

[Información de contacto del equipo]
