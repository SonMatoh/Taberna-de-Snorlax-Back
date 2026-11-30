# 🍺 La Taberna de Snorlax — Backend

API REST del e-commerce de cervezas inspirado en el Mundo Pokémon. Spring Boot 3.4.1 sobre Java 21, PostgreSQL en Neon, migraciones Flyway, autenticación JWT y documentación con Swagger.

## Integrantes

- Sergio Cerda
- Mateo Hormaeche
- Matias Contreras

## Enlaces

- Frontend: https://github.com/SonMatoh/Taberna-de-Snorlax-Front
- Aplicación web: https://cerveceria-kappa.vercel.app
- API: https://cerveceria-cp7c.onrender.com/api
- Swagger UI: https://cerveceria-cp7c.onrender.com/swagger-ui/index.html

## Estructura

```
src/main/java/Cerveceria/Taberna/
├── controller/          Salud, Auth, Producto, Orden, Vetado, Categoria,
│                        Region, Comuna y Blog (28 endpoints)
├── dto/                 Request/Response de autenticación, productos y órdenes
├── exception/           GlobalExceptionHandler (errores unificados)
├── model/               11 entidades JPA
├── repository/          Repositorios Spring Data JPA
├── service/             ImagenService (carga de imágenes en ImgBB)
├── util/                JwtUtil y ValidacionesUtil
└── TabernaApplication.java

src/main/resources/
├── application.properties
└── db/migration/        V1 a V10 (esquema, seeds, orden, vetados y credenciales)

src/test/                42 pruebas con JUnit 5 y Mockito
pom.xml
Dockerfile               Imagen standalone para Render
```

## Requisitos

- JDK 21
- Maven (o el wrapper incluido `mvnw` / `mvnw.cmd`)
- PostgreSQL (Neon o local)
- Opcional: Docker para construir la imagen

## Variables de entorno

| Variable | Descripción |
|---|---|
| `DATABASE_URL` | URL JDBC de PostgreSQL |
| `PGUSER` | Usuario de la base de datos |
| `PGPASSWORD` | Contraseña de la base de datos |
| `IMGBB_API_KEY` | Clave para subir imágenes de productos |
| `PORT` | Puerto del servidor (por defecto 8080) |

## Puesta en marcha

```bash
# Windows
mvnw.cmd spring-boot:run
mvnw.cmd test

# Linux / macOS
./mvnw spring-boot:run
./mvnw test
```

Al iniciar, Flyway aplica las migraciones pendientes. El health check queda en `http://localhost:8080/api/health`.

Con Docker:

```bash
docker build -t taberna-back .
docker run -p 8080:8080 --env-file .env taberna-back
```

## API

28 endpoints en 9 módulos: salud, autenticación, productos, órdenes, clientes vetados, categorías, regiones, comunas y blog. Las respuestas son JSON y usan HATEOAS. Los endpoints privados requieren `Authorization: Bearer <token>`.

- `POST /api/auth/login` y `/api/auth/registro` emiten un JWT válido por 24 horas.
- `POST /api/ordenes` valida stock, calcula subtotal, descuento y total en el servidor, y descuenta el stock. El checkout de invitado usa `usuarioId = 2`.
- `GET/POST/DELETE /api/vetados` exige JWT con rol `admin`.

Roles: `admin`, `vendedor` y `cliente`. Las cuentas fijas se crean en la migración V10 (`admin@duoc.cl / Admin123` y `vendedor@duoc.cl / Vendedor123`). V10 requiere la extensión `pgcrypto`, disponible en Neon.

## Despliegue

El servicio se despliega en Render desde esta carpeta con el `Dockerfile` incluido (contexto de build: raíz del repo), rama `main`. La base de datos es la misma que usa el frontend, administrada por Flyway.
