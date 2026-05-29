# Rails Task Manager API

API REST desarrollada con Ruby on Rails y PostgreSQL para la gestión de usuarios y tareas.

## Tecnologías

* Ruby on Rails
* PostgreSQL
* ActiveRecord
* REST API
* Postman
* Git

## Funcionalidades

### Usuarios

* Crear usuario
* Listar usuarios
* Obtener usuario por ID

### Tareas

* Crear tarea
* Listar tareas
* Obtener tarea por ID
* Actualizar tarea
* Eliminar tarea

## Relaciones

* Un usuario tiene muchas tareas (has_many)
* Una tarea pertenece a un usuario (belongs_to)

## Endpoints

GET /users

POST /users

GET /users/:id

GET /users/:id/tasks

GET /tasks

POST /tasks

GET /tasks/:id

PATCH /tasks/:id

DELETE /tasks/:id

## Autor

Lawrence
