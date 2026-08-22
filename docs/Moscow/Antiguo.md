### Matriz MOSCOW Antigua

En este apartado se realizara la matriz MOSCOW sobre el ultimo commit del proyecto (Ultimo Commit -m "version final de mvp" 21 / 07 / 2026):

------------------------------------------------------------------------------------

### Logica de negocio

Basandonos en el documento "Sistema de Asistencias full.md" nos plantea que el problema que busca solucionar este proyecto es el de reducir el tiempo de toma de asistencia para ocuparlo en el desarrollo de la formacion, se busca una solucion facil, inuitiva y moderna para que sea mas eficiente que la actual.

El objetivo planteado para resolver la problematica es:

>Desarrollar un sistema que permita registrar la asistencia de forma rápida y segura mediante tecnología NFC, permitiendo que cada aprendiz gestione su propio registro mientras el instructor supervisa el proceso.

El paso a paso realizado por el usuario "instructor" es el siguiente:

1. Ingresa al sistema.
2. Crea la sesion.
3. Inicia la sesion.
4. Finalizar.

El paso a paso realizado por el usuario "aprendiz" es el siguiente:

1. Acercar su tarjeta NFC al lector.

Esto soluciona el core del problema que es el de "Toma de asistencia lenta" de una manera muy practica y moderna.

Como se saca la logica de negocio de un MVP

------------------------------------------------------------------------------------

## Matriz MOSCOW

### Must Have

- Registro de sesión activa con NFC.
- Carga de fichas y competencias desde la base de datos.
- Registro de asistencias en la base de datos.
- Navegación entre dashboard, ajustes y sesión activa.

### Should Have

- Información clara de rutas de archivos y documentación.
- cierre de sesión seguro.
- Identificación única de aprendices mediante serial NFC.

### Could Have

- Mejoras en la interfaz visual y experiencia de usuario.
- Páginas funcionales para reportes y métricas de asistencia.
- Pruebas automatizadas o validación más robusta.

### Won't Have (fases futuras)

- Integración con servicios externos de terceros.
- Soporte para múltiples métodos de autenticación.
- Aplicación móvil dedicada aparte del lector NFC en navegador.
