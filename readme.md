# Sistema MVC de Inventario de Productos

## Descripción del proyecto
Aplicación web desarrollada con Java (Jakarta Servlet + JSP + JSTL) bajo el patrón MVC para gestionar un inventario de productos.

El sistema incluye autenticación básica, validaciones de formulario en servidor, internacionalización (i18n) español/inglés y control de sesión para proteger el acceso a las vistas de negocio.

## Prerrequisitos
- Java JDK 17 instalado
- Maven (opcional, porque el proyecto incluye Maven Wrapper)
- Navegador web (Chrome, Edge, Firefox, etc.)
- Puerto 8080 disponible

## Instrucciones de ejecución
1. Abrir una terminal en la raíz del repositorio:
   - `C:\Users\sebas\Desktop\Repositorios\cano-post2-u6`

2. Compilar el proyecto:
   - `.\\mvc\\mvnw.cmd -f .\mvc\pom.xml package`

3. Levantar la aplicación con Jetty:
   - `.\\mvc\\mvnw.cmd -f .\mvc\pom.xml org.eclipse.jetty.ee10:jetty-ee10-maven-plugin:12.0.15:run-war`

4. Abrir en el navegador:
   - `http://localhost:8080/login`

5. Credenciales de prueba:
   - Usuario: `admin`
   - Contraseña: `Admin123!`

## Capturas
Las capturas se encuentran en `C:\Users\sebas\Desktop\Repositorios\cano-post2-u6\captures`.

### Login
![Pantalla de login](captures/login.png)

### Listado de productos
![Listado de productos](captures/lista.png)

### Registro de productos
![Formulario de registro](captures/registrar.png)

## Funcionalidades implementadas
- Inicio de sesión con validación de credenciales.
- Protección de rutas: acceso a `/productos` solo con sesión activa.
- Cierre de sesión e invalidación de sesión.
- Listado de productos con tabla y acciones.
- Registro/edición/eliminación de productos.
- Validación del formulario en servidor (incluyendo campo nombre obligatorio).
- Repoblación de campos al fallar validación.
- Internacionalización (i18n) con selector de idioma Español/English.
- Persistencia del idioma seleccionado en sesión.
