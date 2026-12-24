# TravelingApp - iOS

Aplicacion nativa iOS para la gestion de viajes: busqueda y reserva de hoteles, alquiler de coches, gestion de transportes y catalogo de destinos. Soportara sesion con roles (administrador / cliente) y modo offline con sincronizacion en background.

> **Estado actual:** el proyecto esta dando los primeros pasos. A dia de hoy hay flujo de Splash → Onboarding → Login y registro contra la API → Home con la lista de destinos de la API, el sistema de design tokens **Meridian** (colores, dimens, tipografia), una bateria inicial de wrappers de UI y la persistencia minima del estado de onboarding. Aun **no** existen persistencia de dominio (Core Data / SwiftData / GRDB), outbox offline ni el resto de pantallas. Este README describe lo que ya esta y deja anotado lo que viene.

## Stack tecnologico

| Tecnologia | Version | Uso |
|---|---|---|
| Swift | 5.0 | Lenguaje principal |
| SwiftUI | iOS 18+ | UI declarativa |
| Observation (`@Observable`) | iOS 17+ | Estado reactivo del ViewModel y router |
| Swift Concurrency (`async/await`) | iOS 15+ | Operaciones asincronas en ViewModels |
| Swift Testing (`@Test`) | Xcode 16+ | Unit tests |
| XCTest / XCUITest | — | UI tests |
| URLSession | — | Cliente HTTP de la API |
| Keychain | — | Sesion del usuario |
| UserDefaults | — | Estado de onboarding |
| Localizable.xcstrings | — | Catalogo de strings (i18n) |
| Swift Package Manager | — | Gestion de dependencias (sin paquetes externos a dia de hoy) |
| Xcode | 16+ | IDE / build system |

Arquitectura: **Clean Architecture + MVVM** con separacion estricta en cuatro capas — `UI`, `Domain`, `Data` y `Core` — en linea con el cliente Android (`ui / domain / data / di`). MVVM vive **dentro** de la capa UI: el `View` (SwiftUI) observa un `ViewModel` (`@Observable`) que orquesta `UseCase`s del Domain; los UseCases dependen de interfaces de `Repository` cuya implementacion vive en `Data`. La regla de dependencia es siempre hacia adentro: **UI → Domain ← Data**. `Core` recoge utilidades transversales (extensions, notificaciones, almacenamiento clave/valor sencillo) sin reglas de negocio.

## Estructura del proyecto

```
traveling-app/
├── TravelingApp.xcodeproj/         # Proyecto Xcode (synchronized file system groups)
├── Config/Info.plist               # URL de la API y permiso de red local; el resto de claves las genera Xcode
├── TravelingApp/
│   ├── TravelingAppApp.swift       # @main - inyecta AppRouter, OnboardingStorage, AppDependencies y el tema
│   ├── UI/                         # ── Capa de presentacion ────────────────────
│   │   ├── Navigation/             #   AppRouter (@Observable) + AppRootView (switch)
│   │   ├── Theme/                  #   AppTheme (paleta Meridian light/dark, dimens, radii) + AppTypography
│   │   ├── Components/             #   Wrappers propios consumidos por las pantallas
│   │   │                           #   (todos con prefijo Travel)
│   │   └── Screens/                #   Una carpeta por feature; cada carpeta agrupa N *Screen + 1 ViewModel
│   │       ├── Splash/             #     SplashScreen
│   │       ├── Onboarding/         #     OnboardingScreen + OnboardingPageView + OnboardingViewModel + OnboardingPage
│   │       ├── Auth/               #     LoginScreen y RegisterScreen con un AuthViewModel comun, y AuthLayoutView
│   │       └── Home/               #     HomeScreen (lista de destinos) + DestinationRowView + HomeViewModel
│   ├── Domain/                     # ── Logica de negocio (sin dependencias de framework) ──
│   │   ├── Model/                  #   Session, Destination, AuthError, DestinationError
│   │   ├── Repository/             #   Protocolos: AuthRepository, SessionRepository, DestinationRepository
│   │   ├── UseCase/                #   LoginUseCase, RegisterUseCase, LogoutUseCase, RestoreSessionUseCase, ListDestinationsUseCase
│   │   └── Validation/             #   PasswordPolicy, las mismas reglas que la API
│   ├── Data/                       # ── Implementacion de repositorios y fuentes de datos ──
│   │   ├── Repository/             #   AuthRepositoryImpl y DestinationRepositoryImpl (API), SessionRepositoryImpl (Keychain)
│   │   └── Remote/                 #   APIClient (URLSession), BackendConfiguration, DTO/ y Mapper/
│   ├── Core/                       # ── Infraestructura transversal ─────────────
│   │   ├── DI/                     #   AppDependencies: une protocolos e implementaciones
│   │   └── Storage/                #   OnboardingStorage (UserDefaults)
│   ├── Resources/
│   │   └── Localizable.xcstrings   # Catalogo de strings (en y es)
│   └── Assets.xcassets/            # Iconos y colores del sistema
├── TravelingAppTests/              # Unit tests (Swift Testing), con las mismas rutas que TravelingApp/
└── TravelingAppUITests/            # UI tests (XCUITest)
```

### Reglas de dependencia

- `Domain/` no depende de **nada** (ni SwiftUI, ni `Data`, ni `UI`). Solo `Foundation`.
- `Data/` depende de `Domain/` (implementa sus protocolos) y de frameworks de infra (Foundation, URLSession, persistencia).
- `UI/` depende de `Domain/` (consume UseCases) y de `Core/`. Nunca importa nada de `Data/` directamente.
- `Core/` expone utilidades neutras. La excepcion es `Core/DI/AppDependencies`, que conoce todas las capas para unir cada protocolo con su implementacion.

### Convencion de nombres

| Tipo | Sufijo | Ejemplo |
|---|---|---|
| Pantalla SwiftUI | `*Screen.swift` | `LoginScreen`, `HomeScreen` |
| Sub-vista interna a un Screen | `*View.swift` | `OnboardingPageView` |
| ViewModel (uno por feature, no por screen) | `*ViewModel.swift` | `AuthViewModel`, `OnboardingViewModel` |
| Caso de uso | `*UseCase.swift` | `LoginUseCase`, `LoadDestinationsUseCase` |
| Interfaz de repo (Domain) | `*Repository.swift` (protocol) | `AuthRepository` |
| Implementacion de repo (Data) | `*RepositoryImpl.swift` | `AuthRepositoryImpl` |
| DTO de red | `*DTO.swift` | `LoginRequestDTO`, `UserDTO` |
| Entidad local | `*Entity.swift` | `UserEntity` |
| Mapper | `*Mapper.swift` | `UserMapper` |

### Flujo de datos

```
SwiftUI View -> ViewModel (@Observable) -> UseCase -> Repository (protocol) -> RepositoryImpl
                                                                                ├─ Remote: APIClient (URLSession + DTO + Mapper)
                                                                                └─ Local:  Persistencia (Core Data / SwiftData / GRDB)
```

El acceso y los destinos ya siguen este recorrido. La persistencia local de dominio esta pendiente.

## Componentes UI propios

En `TravelingApp/UI/Components/` viven los wrappers que las pantallas deben consumir en lugar de tirar de SwiftUI / SF Symbols crudo:

- Botones: `TravelPrimaryButton`, `TravelSecondaryButton`, `TravelLinkButton`
- Texto y entradas: `TravelText`, `TravelEditorialTitle`, `TravelTextField`
- Estructura y marca: `TravelCard`, `TravelBrandMark`, `TravelStripes`
- Estado: `TravelPagerIndicator`

Cada wrapper consume tokens centralizados de `UI/Theme/AppTheme.swift` (`AppSpacing`, `AppLayout`, `AppDimens`, `AppRadius`, `AppShadow`, `AppIconSize`) y la paleta `AppColorScheme` (sistema de diseño **Meridian**, light + dark). La regla es: **si necesitas un componente nuevo, primero se crea el wrapper con su `#Preview` y despues se usa en la pantalla**.

> Estado actual: el set de wrappers cubre lo minimo de Splash / Onboarding / Login. Faltan equivalentes a `TravelToolBar`, `TravelIconButton`, `TravelLoader`, etc. de Android. Se iran añadiendo segun aparezcan las pantallas correspondientes.

## Tema y design tokens

`UI/Theme/AppTheme.swift` define los tokens del sistema de diseño **Meridian** (paleta ink + bone + ember + paper, mas roles iOS-system mapeados a la paleta):

- `MeridianColor` — paleta cruda con los HEX de marca.
- `AppColorScheme` — semantica light + dark, inyectada via `@Environment(\.appColors)` con el modifier `.travelingAppTheme()` aplicado una unica vez en `TravelingAppApp`. Expone tokens Meridian (`ink`, `ember`, `paper`, …) y aliases iOS-system (`tint`, `destructive`, `success`, `groupedBackground`, `separator`, …).
- `AppSpacing` — espaciado (`xxs`..`xxl`).
- `AppLayout` — presets de pantalla (`screenHorizontal = 20pt`, `cardPadding = 16pt`, `sectionSpacing`, etc.).
- `AppDimens` — alturas HIG (`buttonHeight = 50pt`, `tabBar = 84pt`, `navBar = 44pt`, `listRowMinHeight = 44pt`, etc.).
- `AppRadius` — radios (button 14pt, card 12pt, pill 100, full 999).
- `AppShadow` + `appShadow(...)` — sombras suaves (Meridian usa elevacion muy baja).
- `AppIconSize` — tamaños tipicos de SF Symbols.
- `AppStatusStyle` — pares (bg + fg) para status pills (`ok`, `pending`, `error`).

`UI/Theme/AppTypography.swift` expone roles tipograficos: `display*` (Bricolage Grotesque), `body*` (Geist), `chrome*` (SF Pro Text — todo lo nativo iOS), `mono*` (JetBrains Mono — eyebrows, codigos, precios). Las custom fonts caen al sistema mientras no se registren en `Info.plist`.

> El sistema de diseño Meridian (paleta, tipografia, dimens, patrones de pantalla) esta documentado al detalle en `Meridian iOS.html` del repo de diseño.

## Navegacion

`AppRouter` es un `@Observable` con un enum `Destination` (`splash`, `onboarding`, `login`, `home`). `AppRootView` hace `switch` sobre el destino y aplica una transicion `.opacity` con `.easeInOut`.

```
Splash -> Onboarding (si no se ha visto) -> Login -> Home
Splash -> Home (si queda una sesion valida)
Home   -> Login (al cerrar sesion o si caduca)
Login <-> Registro (NavigationStack dentro del login)
```

El router se inyecta como environment object en `TravelingAppApp`, asi cualquier vista puede pedir una transicion top-level sin conocer al resto.

> Los flujos anidados usan un `NavigationStack` dentro de cada feature, como el registro dentro del login. `AppRouter` se queda con el cambio de pantalla principal.

## Persistencia y autenticacion

| Concepto | Estado actual | Plan |
|---|---|---|
| Estado de onboarding | `OnboardingStorage` sobre `UserDefaults` | OK para este flag concreto |
| Sesion | `SessionRepositoryImpl` la guarda en el **Keychain**, solo en el dispositivo. Al arrancar se recupera si el token no ha caducado; si caduca durante el uso, la app avisa y vuelve al login | Renovarla sin volver a entrar, cuando la API lo permita |
| Cache offline | **No implementado** | Decidir entre Core Data / SwiftData / GRDB segun deployment target |
| Outbox offline | **No implementado** | `BGTaskScheduler` para sincronizacion en background |
| Cliente HTTP | `APIClient` sobre `URLSession` con `async/await`. Envia el token en las peticiones que lo necesitan | — |
| Roles (`Admin` / `Customer`) | Se guardan con la sesion, sin uso todavia | Condicionaran navegacion y acciones post-login |

## Internacionalizacion

| Idioma | Recurso |
|---|---|
| Ingles (por defecto) y español | `TravelingApp/Resources/Localizable.xcstrings` |

Se usa el formato moderno `.xcstrings` (String Catalog) introducido en Xcode 15, que sustituye a los `.strings` separados por idioma. El idioma se selecciona desde los ajustes del sistema operativo.

## Testing

| Capa | Donde | Herramientas | Estado |
|---|---|---|---|
| Unit | `TravelingAppTests/` | Swift Testing (`@Test`, `#expect`) | ViewModels, casos de uso, red, Keychain y navegacion |
| UI | `TravelingAppUITests/` | XCUITest | Onboarding, login, registro, destinos y cierre de sesion, contra una API simulada en el propio test |
| Integracion | — | — | Pendiente |

Estructura de tests siempre con patron **AAA** (Arrange / Act / Assert) en bloques visualmente separados.

## Requisitos

- macOS con **Xcode 16** o superior.
- Deployment target: **iOS 18.0**, en la app y en los tests.
- Swift **5.0+**.
- Simulador o dispositivo fisico con iOS 18 o superior.

## Backend

La app necesita el [backend](https://github.com/cjottas002/TravelingApp-Back) en marcha (`make install`). La URL esta en el ajuste de compilacion `BACKEND_BASE_URL`, por defecto `http://localhost:5090`, que sirve para el simulador. En un iPhone fisico hay que cambiarla por la IP del equipo.

## Compilar y ejecutar

Desde Xcode:

```bash
open TravelingApp.xcodeproj
```

Desde linea de comandos:

```bash
xcodebuild -project TravelingApp.xcodeproj \
  -scheme TravelingApp \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  build
```

### Tests

```bash
xcodebuild -project TravelingApp.xcodeproj \
  -scheme TravelingApp \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  test
```

## Identidad de la app

| Campo | Valor |
|---|---|
| Bundle identifier | `org.jlortega.TravelingApp` |
| Marketing version | `1.0` |
| Build number | `1` |

Todavia no se han definido variantes `debug` / `release` con bundle identifiers distintos. Se introducira un `.dev` cuando haya un build de desarrollo separado.

## Roadmap inmediato

1. Detalle de destino y, para `Admin`, crear, editar y borrar.
2. Decidir e introducir persistencia local (Core Data / SwiftData / GRDB).
3. Wrappers UI restantes (barra superior, boton de icono, indicador de carga).
4. Outbox offline + `BGTaskScheduler` para sincronizacion en background.

## Autor

Jose Luis Ortega.
