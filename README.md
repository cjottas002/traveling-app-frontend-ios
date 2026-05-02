# TravelingApp - iOS

Aplicacion nativa iOS para la gestion de viajes: busqueda y reserva de hoteles, alquiler de coches, gestion de transportes y catalogo de destinos. Soportara sesion con roles (cliente / negocio) y modo offline con sincronizacion en background.

> **Estado actual:** el proyecto esta dando los primeros pasos. A dia de hoy hay flujo de Splash → Onboarding → Login (mock) → Home placeholder, el sistema de design tokens **Meridian** (colores, dimens, tipografia), una bateria inicial de wrappers de UI y la persistencia minima del estado de onboarding. Aun **no** existen capa de red real, persistencia de dominio (Core Data / SwiftData / GRDB), outbox offline, modulos de feature reales, ni cobertura de tests significativa. Las carpetas `Domain/` y `Data/` estan creadas pero vacias — son el casillero donde aterrizara el codigo cuando llegue. Este README describe lo que ya esta y deja anotado lo que viene.

## Stack tecnologico

| Tecnologia | Version | Uso |
|---|---|---|
| Swift | 5.0 | Lenguaje principal |
| SwiftUI | iOS 18+ | UI declarativa |
| Observation (`@Observable`) | iOS 17+ | Estado reactivo del ViewModel y router |
| Swift Concurrency (`async/await`) | iOS 15+ | Operaciones asincronas en ViewModels |
| Swift Testing (`@Test`) | Xcode 16+ | Unit tests |
| XCTest / XCUITest | — | UI tests |
| UserDefaults | — | Estado de onboarding (provisional, ver tabla de pendientes) |
| Localizable.xcstrings | — | Catalogo de strings (i18n) |
| Swift Package Manager | — | Gestion de dependencias (sin paquetes externos a dia de hoy) |
| Xcode | 16+ | IDE / build system |

Arquitectura: **Clean Architecture + MVVM** con separacion estricta en cuatro capas — `UI`, `Domain`, `Data` y `Core` — replicando 1:1 el layout del cliente Android (`feature / domain / data / core`). MVVM vive **dentro** de la capa UI: el `View` (SwiftUI) observa un `ViewModel` (`@Observable`) que orquesta `UseCase`s del Domain; los UseCases dependen de interfaces de `Repository` cuya implementacion vive en `Data`. La regla de dependencia es siempre hacia adentro: **UI → Domain ← Data**. `Core` recoge utilidades transversales (extensions, notificaciones, almacenamiento clave/valor sencillo) sin reglas de negocio.

## Estructura del proyecto

```
traveling-app-frontend-ios/
├── TravelingApp.xcodeproj/         # Proyecto Xcode (synchronized file system groups)
├── TravelingApp/
│   ├── TravelingAppApp.swift       # @main - inyecta AppRouter, OnboardingStorage y el tema
│   ├── UI/                         # ── Capa de presentacion ────────────────────
│   │   ├── Navigation/             #   AppRouter (@Observable) + AppRootView (switch)
│   │   ├── Theme/                  #   AppTheme (paleta Meridian light/dark, dimens, radii) + AppTypography
│   │   ├── Components/             #   Wrappers propios consumidos por las pantallas
│   │   │                           #   (PrimaryButton, SecondaryButton, AppLinkButton, AppText,
│   │   │                           #    AppTextField, AppCard, AppSpacer, PagerIndicator)
│   │   └── Screens/                #   Una carpeta por feature; cada carpeta agrupa N *Screen + 1 ViewModel
│   │       ├── Splash/             #     SplashScreen
│   │       ├── Onboarding/         #     OnboardingScreen + OnboardingPageView + OnboardingViewModel + OnboardingPage
│   │       ├── Auth/               #     LoginScreen + AuthViewModel (Register/ForgotPassword aterrizan aqui)
│   │       └── Home/               #     HomeScreen (placeholder)
│   ├── Domain/                     # ── Logica de negocio (sin dependencias de framework) ──
│   │   ├── Model/                  #   Entidades de dominio (struct/enum, value types)
│   │   ├── UseCase/                #   Casos de uso (un struct/class por accion del usuario)
│   │   ├── Repository/             #   Interfaces (protocolos) consumidas por los UseCases
│   │   └── Validation/             #   Reglas de validacion reutilizables
│   ├── Data/                       # ── Implementacion de repositorios y fuentes de datos ──
│   │   ├── Repository/             #   *RepositoryImpl que implementan los protocolos del Domain
│   │   ├── Remote/                 #   APIClient (URLSession), DTOs, services + Mapper/ DTO ↔ Model
│   │   │   └── Mapper/
│   │   ├── Local/                  #   Persistencia (Core Data / SwiftData / GRDB por decidir) + Mapper/
│   │   │   ├── Entity/
│   │   │   └── Mapper/
│   │   └── Util/                   #   Helpers de la capa de datos (parsers, network checker, etc.)
│   ├── Core/                       # ── Infraestructura transversal ─────────────
│   │   ├── Extensions/             #   Extensions de Foundation/SwiftUI
│   │   ├── Notifications/          #   Push / local notifications
│   │   └── Storage/                #   OnboardingStorage (UserDefaults) y otros KV simples
│   ├── Resources/
│   │   └── Localizable.xcstrings   # Catalogo de strings (es / en / fr posibles)
│   └── Assets.xcassets/            # Iconos y colores del sistema
├── TravelingAppTests/              # Unit tests (Swift Testing) — actualmente solo el ejemplo generado
└── TravelingAppUITests/            # UI tests (XCUITest) — solo plantilla de Xcode
```

### Reglas de dependencia

- `Domain/` no depende de **nada** (ni SwiftUI, ni `Data`, ni `UI`). Solo `Foundation`.
- `Data/` depende de `Domain/` (implementa sus protocolos) y de frameworks de infra (Foundation, URLSession, persistencia).
- `UI/` depende de `Domain/` (consume UseCases) y de `Core/`. Nunca importa nada de `Data/` directamente.
- `Core/` no depende de `Domain` ni `Data`; expone utilidades neutras.
- La composicion del grafo (que implementacion concreta de `Repository` se inyecta) vivira en `TravelingAppApp.swift` o en un `Core/DI/` cuando crezca.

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

### Flujo de datos (objetivo)

```
SwiftUI View -> ViewModel (@Observable) -> UseCase -> Repository (protocol) -> RepositoryImpl
                                                                                ├─ Remote: APIClient (URLSession + DTO + Mapper)
                                                                                └─ Local:  Persistencia (Core Data / SwiftData / GRDB)
```

Hoy los ViewModels mantienen el estado y simulan llamadas; cuando se introduzcan los UseCases y los Repository, los ViewModels solo invocaran al caso de uso y trataran su resultado.

## Componentes UI propios

En `TravelingApp/UI/Components/` viven los wrappers que las pantallas deben consumir en lugar de tirar de SwiftUI / SF Symbols crudo:

- Botones: `PrimaryButton`, `SecondaryButton`, `AppLinkButton`
- Texto e inputs: `AppText`, `AppTextField`
- Estructura: `AppCard`, `AppSpacer`
- Estado y feedback: `PagerIndicator`

Cada wrapper consume tokens centralizados de `UI/Theme/AppTheme.swift` (`AppSpacing`, `AppLayout`, `AppDimens`, `AppRadius`, `AppShadow`, `AppIconSize`) y la paleta `AppColorScheme` (sistema de diseño **Meridian**, light + dark). La regla es: **si necesitas un componente nuevo, primero se crea el wrapper con su `#Preview` y despues se usa en la pantalla**.

> Estado actual: el set de wrappers cubre lo minimo de Splash / Onboarding / Login. Faltan equivalentes a `AppToolBar`, `AppIconButton`, `AppImages`, `LoaderData`, etc. Se iran añadiendo segun aparezcan las pantallas correspondientes.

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
Splash -> { Onboarding (si no se ha visto) | Login } -> Home
```

El router se inyecta como environment object en `TravelingAppApp`, asi cualquier vista puede pedir una transicion top-level sin conocer al resto.

> Pendiente: cuando aparezcan flujos anidados (detalle, modales, deep links), el plan es introducir `NavigationStack` con `NavigationPath` tipado dentro de cada feature, manteniendo `AppRouter` para el switch top-level.

## Persistencia y autenticacion

| Concepto | Estado actual | Plan |
|---|---|---|
| Estado de onboarding | `OnboardingStorage` sobre `UserDefaults` | OK para este flag concreto |
| Token de sesion | **No implementado** | Guardar en **Keychain** (no en UserDefaults) |
| Cache offline | **No implementado** | Decidir entre Core Data / SwiftData / GRDB segun deployment target |
| Outbox offline | **No implementado** | `BGTaskScheduler` para sincronizacion en background |
| Cliente HTTP | **No implementado** (LoginViewModel simula con `Task.sleep`) | `URLSession` con `async/await` y un `APIClient` propio |
| Hash de password | **No implementado** | Hash en cliente antes de enviar |
| Roles (cliente / negocio) | **No implementado** | Condicionara navegacion y acciones post-login |

## Internacionalizacion

| Idioma | Recurso |
|---|---|
| Catalogo unico | `TravelingApp/Resources/Localizable.xcstrings` |

Se usa el formato moderno `.xcstrings` (String Catalog) introducido en Xcode 15, que sustituye a los `.strings` separados por idioma. El idioma se selecciona desde los ajustes del sistema operativo.

## Testing

| Capa | Donde | Herramientas | Estado |
|---|---|---|---|
| Unit | `TravelingAppTests/` | Swift Testing (`@Test`, `#expect`) | Solo el test de ejemplo generado por Xcode |
| UI | `TravelingAppUITests/` | XCUITest | Solo plantillas (`testExample`, `testLaunchPerformance`) |
| Integracion | — | — | Pendiente |

Estructura de tests siempre con patron **AAA** (Arrange / Act / Assert) en bloques visualmente separados.

## Requisitos

- macOS con **Xcode 16** o superior.
- Deployment target: **iOS 18.0+** (algunas configuraciones del proyecto apuntan a iOS 26.4, ver `IPHONEOS_DEPLOYMENT_TARGET`).
- Swift **5.0+**.
- Simulador o dispositivo fisico con iOS 18 o superior.

## Compilar y ejecutar

Desde Xcode:

```bash
open TravelingApp.xcodeproj
```

Desde linea de comandos:

```bash
xcodebuild -project TravelingApp.xcodeproj \
  -scheme TravelingApp \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  build
```

### Tests

```bash
xcodebuild -project TravelingApp.xcodeproj \
  -scheme TravelingApp \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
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

1. Capa `Core/Network/` con `APIClient` sobre `URLSession` + `async/await`.
2. Capa `Data/` con `Repository` por feature y mappers DTO ↔ dominio.
3. Conectar `LoginViewModel` a la API real y mover el token a **Keychain**.
4. Decidir e introducir persistencia local (Core Data / SwiftData / GRDB).
5. Wrappers UI restantes (`AppToolBar`, `AppIconButton`, `AppImages`, `LoaderData`).
6. Cobertura real de unit tests (Swift Testing) y al menos un happy-path en XCUITest.
7. Outbox offline + `BGTaskScheduler` para sincronizacion en background.

## Autor

Jose Luis Ortega.
