# Cat Explorer — Explorador de Razas de Gatos

Aplicación desarrollada con **Flutter y Dart** que permite explorar fotografías e información de diferentes razas de gatos mediante un carrusel interactivo.

El proyecto incorpora un backend desarrollado con **Node.js y Express**, encargado de consultar TheCatAPI y proporcionar la información a la aplicación sin exponer la clave API en el frontend.

## Descripción del proyecto

Cat Explorer es un proyecto académico individual desarrollado durante mi formación en la Licenciatura en Informática en **NovaUniversitas**.

Su objetivo es presentar información de distintas razas de gatos de manera visual, sencilla e interactiva, mostrando fotografías, nombres y países de origen.

Durante su desarrollo se aplicaron conocimientos de Flutter, Dart, consumo de servicios REST, gestión de estados con MobX y diseño de interfaces.

Posteriormente, se realizaron mejoras en la carga de imágenes, manejo de errores, cantidad de resultados y seguridad de las consultas mediante la incorporación de un backend.

## Funcionalidades principales

- **Exploración de razas:** consulta de hasta 20 registros de gatos mediante TheCatAPI.
- **Fotografías:** visualización de imágenes obtenidas desde un servicio externo.
- **Información de razas:** presentación del nombre y país de origen.
- **Carrusel interactivo:** desplazamiento horizontal entre tarjetas.
- **Diseño adaptable:** visualización desde navegadores web en diferentes tamaños de pantalla.
- **Indicador de carga:** muestra el estado mientras se recupera información.
- **Manejo de errores:** presenta un mensaje cuando no se pueden obtener los datos.
- **Botón Reintentar:** permite repetir la consulta sin reiniciar la aplicación.
- **Backend intermediario:** realiza las solicitudes autenticadas sin incluir la clave privada en el frontend.

## Tecnologías utilizadas

| Tecnología | Función |
|---|---|
| Flutter | Desarrollo de la interfaz |
| Dart | Programación de la aplicación |
| MobX | Gestión de estados |
| flutter_mobx | Actualización reactiva de la interfaz |
| HTTP | Comunicación con servicios |
| Node.js | Ejecución del backend |
| Express | Creación de rutas API |
| CORS | Control de solicitudes entre frontend y backend |
| dotenv | Configuración mediante variables de entorno |
| TheCatAPI | Fuente de imágenes e información de razas |

## Capturas de pantalla

### 1. Pantalla principal

![Pantalla principal de Cat Explorer](./docs/Inicio.png)

La pantalla principal muestra el carrusel de fotografías con el nombre y país de origen de cada raza. En esta captura se observa un gato de raza Turkish Van.

### 2. Exploración de razas

![Exploración de diferentes razas](./docs/Razas.png)

La aplicación permite desplazarse horizontalmente para visualizar diferentes gatos. En esta captura se muestra un gato de raza Persian, originario de Irán.

### 3. Manejo de errores y recuperación

![Mensaje de error y botón Reintentar](./docs/Reintentar.png)

Cuando la aplicación no puede recuperar los datos, presenta un mensaje informativo y un botón para repetir la consulta después de restablecer la conexión.

## Arquitectura del proyecto

La aplicación utiliza una arquitectura que separa la interfaz de usuario de las solicitudes al servicio externo.

**Flujo de información:**

Flutter → Backend Express → TheCatAPI

El backend consulta TheCatAPI utilizando una clave almacenada en variables de entorno y devuelve a Flutter los datos necesarios para mostrar las tarjetas.

## Instalación y ejecución

### Requisitos previos

- Flutter SDK compatible con el proyecto (probado con Flutter 3.50.1).
- Dart SDK incluido con Flutter.
- Node.js 18 o superior y npm.
- Google Chrome.
- Una clave válida de TheCatAPI.

### 1. Instalar las dependencias del backend

Desde la carpeta principal del proyecto, acceder a `backend`:

`cd backend`

Instalar las dependencias:

`npm install`

### 2. Configurar las variables de entorno

Dentro de `backend`, copiar el archivo `.env.example` a un nuevo archivo llamado `.env`.

En Windows CMD:

`copy .env.example .env`

Configurar las variables en el nuevo archivo:

`THECATAPI_KEY=TU_CLAVE_API`

`PORT=3000`

Sustituir el valor de ejemplo por una clave válida obtenida desde TheCatAPI.

**Importante:** el archivo `.env` contiene información privada y no debe publicarse en GitHub.

### 3. Iniciar el backend

Desde la carpeta `backend`, ejecutar:

`node server.js`

El servidor se iniciará normalmente en:

`http://localhost:3000`

Para comprobar su funcionamiento, abrir:

`http://localhost:3000/api/health`

La ruta `/api/cats` permite consultar la información de los gatos.

### 4. Instalar las dependencias de Flutter

Abrir otra terminal y acceder a la carpeta principal del proyecto, donde se encuentra `pubspec.yaml`.

Ejecutar:

`flutter pub get`

### 5. Ejecutar la aplicación

Con el backend en funcionamiento, ejecutar:

`flutter run -d chrome`

La aplicación se abrirá en Google Chrome.

**Nota:** la configuración actual utiliza un backend local en `127.0.0.1:3000`. Para utilizar la aplicación desde otro dispositivo o publicarla en internet, será necesario configurar y desplegar el backend en un servidor accesible.

### 6. Compilar para producción

Ejecutar:

`flutter build web`

Los archivos compilados se generan en:

`build/web/`

El backend debe configurarse y desplegarse por separado para que la versión publicada pueda consultar los datos.

## Seguridad

Para evitar exponer credenciales privadas:

- La clave de TheCatAPI se almacena en `backend/.env`.
- El archivo `.env` se excluye mediante `.gitignore`.
- Se proporciona `.env.example` sin credenciales reales.
- El frontend no incluye la clave de TheCatAPI.
- Las solicitudes autenticadas se realizan mediante Express.

## Contexto académico y aprendizajes

Este proyecto permitió fortalecer mis conocimientos en:

- Desarrollo de interfaces con Flutter y Dart.
- Creación de componentes reutilizables.
- Gestión de estados mediante MobX.
- Consumo e interpretación de respuestas JSON.
- Integración de servicios REST.
- Comunicación entre frontend y backend.
- Manejo de errores de conexión.
- Implementación de funcionalidades de recuperación.
- Organización y mantenimiento del código.
- Protección básica de credenciales mediante variables de entorno.

## Autoría

**Desarrollado por:** Karen Coronel

**Tipo de proyecto:** Académico individual

**Institución:** NovaUniversitas

**GitHub:** https://github.com/karenCoronel