# MoSCoW Nuevo - Sistema de Asistencia NFC

## Objetivo general
Transformar el sistema de asistencia NFC en una solución más funcional y fácil de usar, implementando cambios concretos que permitan registrar asistencia de forma rápida, con menos errores y con una experiencia más clara para el instructor.

## Must Have

- Validar el usuario y la contraseña antes de permitir el acceso al sistema.
- Mostrar las fichas y competencias disponibles mediante consultas a la base de datos.
- Crear una sesión nueva con los datos seleccionados por el instructor.
- Registrar la asistencia de cada aprendiz al leer su tarjeta NFC.
- Evitar registros duplicados para un mismo aprendiz dentro de la misma sesión.
- Guardar cada asistencia en la tabla correspondiente de la base de datos.
- Mostrar en pantalla el estado actual de la sesión activa y los aprendices registrados.
- Registrar y guardar información personal de los aprendices de forma responsable, respetando los principios de la Ley 1581 de 2012 y el Decreto 1377 de 2013 en Colombia.
- Limitar el acceso a los datos personales a los usuarios autorizados del sistema.

## Should Have

- Cargar los aprendices asociados a la ficha activa desde la base de datos.
- Mostrar mensajes de éxito, error o advertencia según el resultado del registro.
- Mantener activa la sesión del instructor durante el uso del sistema.
- Organizar la información de la sesión para que el instructor identifique rápidamente el estado del proceso.
- Redirigir correctamente al usuario entre las páginas de configuración y sesión activa.

## Could Have

- Mostrar una interfaz más limpia para la gestión de la sesión.
- Añadir una lista simple de aprendices presentes en la sesión actual.
- Registrar la hora exacta de cada asistencia para consulta posterior.
- Permitir consultar aprendices por ficha desde la interfaz.

## Won't Have

- Integrar servicios externos o APIs de terceros.
- Crear reportes avanzados o paneles complejos de analítica.
- Desarrollar una aplicación móvil independiente en este alcance.
- Añadir módulos que no participen directamente en el registro de asistencia.

## Forma de implementar las mejoras

- Priorizar cambios que reduzcan errores en el registro y faciliten el trabajo del instructor.
- Resolver primero los problemas del flujo actual antes de añadir nuevas funciones.
- Mantener la arquitectura simple y reutilizable para evitar sobreingeniería.
- Evaluar cada cambio según su impacto real sobre la rapidez, claridad y confiabilidad del sistema.
