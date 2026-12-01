[README.md](https://github.com/user-attachments/files/35672690/README.md)
# ClubControl

Sistema web de gestión de entradas, aforo y consumiciones para discotecas.

Proyecto Integrado Intermodular · 2º DAW · IES La Marisma · Curso 2026/2027
**Autor:** David Perez Lema · **Profesora:** Rosa

## Descripción

ClubControl es una aplicación web que permite a una discoteca controlar el aforo en tiempo real, vender entradas, gestionar reservas de mesas y lista de invitados, y administrar las consumiciones y la cuenta de cada cliente. Funciona en local con Apache y MySQL (XAMPP).

El proyecto nace de un problema habitual en el ocio nocturno: el aforo, las listas y los pedidos se gestionan a mano, con riesgo de errores y de superar el aforo máximo permitido.

## Funcionalidades previstas

- Registro e inicio de sesión con tres roles: **cliente**, **personal** (portero y camarero) y **administrador**.
- Gestión de noches (eventos) con fecha, aforo máximo y precio de entrada.
- Compra de entradas con pago simulado y código único.
- Control de accesos (entradas y salidas) y **aforo en tiempo real**.
- Carta de productos con precios por categorías.
- Reserva de mesas.
- Lista de invitados.
- Pedidos de consumiciones y cuenta del cliente.
- Panel de administración.

**Fuera del alcance:** pagos reales, códigos QR, aplicación móvil y despliegue en producción.

## Tecnologías

| Capa | Tecnología |
|---|---|
| Cliente | HTML5, CSS3 (Flexbox/Grid, responsive), JavaScript (fetch) |
| Servidor | PHP 8 (PDO, sesiones, estructura MVC sencilla) |
| Base de datos | MySQL / MariaDB (modelado con MySQL Workbench) |
| Entorno y herramientas | XAMPP, VS Code, Git y GitHub |

## Arquitectura

Arquitectura cliente-servidor en tres capas con patrón MVC sencillo:

- **Controladores:** reciben la petición y comprueban la sesión y el rol.
- **Modelos:** consultas SQL con PDO (consultas preparadas).
- **Vistas:** plantillas HTML con PHP.

El aforo se actualiza sin recargar la página: JavaScript consulta cada 5 segundos un endpoint PHP (`api/aforo.php`) que devuelve un JSON.

## Estructura del proyecto

```
ClubControl/
├── index.php          # controlador frontal
├── config/            # conexión a la base de datos
├── controllers/
├── models/
├── views/
├── api/               # endpoints JSON (aforo)
├── assets/            # css y js
├── sql/
│   └── schema.sql     # creación de la base de datos y datos de prueba
├── docs/              # documentación de la entrega (PDF)
└── README.md
```

> El código se irá añadiendo durante los sprints. En esta primera entrega se incluyen la documentación y el modelo de base de datos.

## Instalación en local (XAMPP)

1. Instalar [XAMPP](https://www.apachefriends.org/) y arrancar los módulos **Apache** y **MySQL**.
2. Copiar la carpeta `ClubControl` en `C:\xampp\htdocs\`.
3. Importar `sql/schema.sql` desde MySQL Workbench o desde `http://localhost/phpmyadmin`.
4. Revisar el usuario y la contraseña de MySQL en `config/db.php` (por defecto `root` sin contraseña).
5. Abrir `http://localhost/ClubControl` en el navegador.

## Base de datos

Modelo de 12 tablas en tercera forma normal: `roles`, `usuarios`, `eventos`, `entradas`, `accesos`, `mesas`, `reservas`, `lista_invitados`, `categorias`, `productos`, `pedidos` y `detalle_pedido`.

El aforo no se guarda como un número: se calcula como el número de entradas menos el de salidas registradas en `accesos`. El diagrama entidad-relación está en `docs/04_Anexo_Modelo_Base_de_Datos.pdf`.

## Metodología

Scrum adaptado a un proyecto individual, con tres sprints:

1. **Sprint 1:** backend (base de datos, login y roles, entradas y aforo).
2. **Sprint 2:** frontend (interfaz, carta, aforo en vivo y reservas).
3. **Sprint 3:** integración (pedidos, cuenta del cliente y lista de invitados).

La planificación y el backlog están en `docs/01_Documento_PI_v1_ClubControl.pdf`.

## Documentación

- `docs/01_Documento_PI_v1_ClubControl.pdf`: documento del Proyecto Integrado, versión 1.
- `docs/02_Arquitectura_y_Tecnologias.pdf`: arquitectura y tecnologías.
- `docs/03_Presentacion_ClubControl.pdf`: presentación.
- `docs/04_Anexo_Modelo_Base_de_Datos.pdf`: modelo de base de datos.
