# CompraCerca – Aplicación móvil Flutter

Proyecto de demostración basado en la imagen de CompraCerca y los requisitos mínimos de la consigna.

## Requisitos
- Flutter SDK y Visual Studio Code.
- Extensiones Flutter y Dart.
- Android Studio/Android SDK o teléfono Android.
- Internet para consultar el catálogo externo.

Verifica Flutter:
```bash
flutter doctor
```

## Crear las plataformas y preparar dependencias
Extrae este ZIP, abre la carpeta `CompraCerca_Proyecto_Entrega` en Visual Studio Code y ejecuta:

```bash
flutter create --platforms=android,ios,web --project-name compra_cerca .
flutter pub get
```

El comando crea los archivos nativos compatibles con la versión local de Flutter. Las carpetas `.dart_tool` y `build` se completan automáticamente al resolver dependencias y compilar.

Si necesitas comprobar Internet en Android, revisa `android/app/src/main/AndroidManifest.xml` y agrega dentro de `<manifest>` y antes de `<application>`:
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

Ejecuta:
```bash
flutter run
```

## Estructura de `lib`
- `main.dart`: arranque de la aplicación y tema Material 3.
- `models/product.dart`: modelo del catálogo local.
- `models/api_product.dart`: modelo de los datos REST.
- `services/database_service.dart`: SQLite, tabla, CRUD y resumen.
- `services/product_api_service.dart`: consulta HTTP REST.
- `screens/main_screen.dart`: navegación adaptable.
- `screens/home_screen.dart`: inicio, categorías y CRUD.
- `screens/search_screen.dart`: catálogo REST, filtro y guardado local.
- `screens/favorites_screen.dart`: favoritos persistentes.
- `screens/profile_screen.dart`: perfil y resumen.
- `screens/product_form_screen.dart`: formulario con validaciones.
- `widgets/`: tarjetas y estados reutilizables.

## Requisitos implementados
- Cuatro secciones principales con navegación Material 3.
- Diseño que utiliza NavigationBar en móvil y NavigationRail en pantallas anchas.
- CRUD de productos: crear, listar, editar y eliminar con confirmación.
- Formulario con validación de nombre, descripción y precio.
- SQLite local con tabla `products`; los datos permanecen al cerrar la app.
- Favoritos guardados en SQLite.
- API REST de demostración: `GET https://dummyjson.com/products?limit=30`.
- Estados de carga, error y lista vacía; botón para reintentar la consulta.
- Productos obtenidos de la API se pueden guardar en la base local.

## Esquema SQLite
Tabla `products`:
| Campo | Tipo |
|---|---|
| id | INTEGER PRIMARY KEY AUTOINCREMENT |
| name | TEXT NOT NULL |
| description | TEXT NOT NULL |
| category | TEXT NOT NULL |
| price | REAL NOT NULL |
| imageUrl | TEXT NOT NULL DEFAULT '' |
| isFavorite | INTEGER NOT NULL DEFAULT 0 |

Base de datos: `compra_cerca.db`.

## API
DummyJSON no requiere token para este ejemplo. El servicio maneja errores HTTP y tiempo de espera. La pantalla Buscar requiere conexión a Internet; el catálogo local y los favoritos funcionan con SQLite.

## Crear APK
```bash
flutter build apk --release
```
Archivo resultante:
`build/app/outputs/flutter-apk/app-release.apk`

## Pruebas antes de entregar
1. Registrar un producto.
2. Editar un producto.
3. Eliminar y confirmar/cancelar.
4. Marcar y quitar un favorito.
5. Cerrar y abrir la app y comprobar que los datos siguen.
6. Buscar con Internet.
7. Desactivar Internet y probar el estado de error y Reintentar.
8. Capturar las pantallas reales para la documentación.
