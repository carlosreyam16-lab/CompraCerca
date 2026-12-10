# Documentación del proyecto CompraCerca

## Problema identificado
A los compradores les puede costar descubrir productos de comercios cercanos. CompraCerca propone un catálogo móvil para consultar productos y organizar un listado local de artículos.

## Objetivo
Desarrollar una aplicación móvil con navegación clara, administración de productos, consulta de un catálogo REST y almacenamiento persistente en SQLite.

## Usuarios
- Personas que buscan productos.
- Pequeños comerciantes que desean mostrar productos en un catálogo demostrativo.
- Usuarios que desean guardar productos favoritos.

## Funcionalidades
- Inicio con buscador, categorías y productos destacados.
- Consulta de productos de API REST.
- Registro, consulta, edición y eliminación de productos locales.
- Validación de formularios y confirmación al eliminar.
- Guardado de favoritos.
- Perfil con resumen de registros.
- Estados de carga, vacío, error y reintento.

## Arquitectura
La aplicación separa las pantallas (`screens`), modelos (`models`), servicios (`services`) y widgets reutilizables (`widgets`). `DatabaseService` administra SQLite; `ProductApiService` consulta la API externa.

## Base de datos
Una tabla llamada `products`, con ID entero autoincremental, nombre, descripción, categoría, precio, URL de imagen y campo entero de favorito (0/1).

## API y endpoint
Método GET:
`https://dummyjson.com/products?limit=30`

La respuesta JSON contiene la lista `products`. Los elementos se convierten al modelo `ApiProduct`; el usuario puede guardar uno como producto local.

## Pruebas manuales
1. Abrir la aplicación y verificar productos iniciales.
2. Registrar un artículo con datos válidos.
3. Intentar registrar con nombre vacío o precio inválido.
4. Editar un artículo.
5. Eliminarlo y comprobar el diálogo de confirmación.
6. Marcar como favorito y revisar la pantalla Favoritos.
7. Cerrar y volver a abrir para comprobar persistencia.
8. Abrir Buscar con Internet y revisar los resultados.
9. Desactivar Internet y comprobar el mensaje de error y el botón Reintentar.

## Limitaciones
El catálogo remoto es de demostración y no representa existencias reales de tiendas locales. SQLite guarda datos en el dispositivo actual, no sincroniza entre teléfonos. La búsqueda REST requiere Internet. Esta versión no incluye pago, inicio de sesión ni geolocalización.
