# traveling-app-frontend-ios

Aplicacion cliente iOS para la gestion de viajes.

## iOS

Aplicacion nativa desarrollada con Swift y SwiftUI.

### Tecnologias

- Swift + SwiftUI
- MVVM
- URLSession / async-await
- Swift Package Manager
- Core Data (base de datos local)
- Modularizacion por capas

### Estructura

```
TravelingApp/
  TravelingApp/          Punto de entrada, vistas, features
  TravelingAppTests/     Tests unitarios
  TravelingAppUITests/   Tests de interfaz
```

### Ejecucion

```bash
open TravelingApp.xcodeproj
```

Compilar desde linea de comandos:

```bash
xcodebuild -project TravelingApp.xcodeproj \
  -scheme TravelingApp \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  build
```

### Calidad

```bash
xcodebuild -project TravelingApp.xcodeproj \
  -scheme TravelingApp \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  test
```
