# Documentación del Proyecto

## 1. Organización de la documentación

Este proyecto centraliza su documentación en la carpeta:

`App/Aparte/Documentacion/`

Aquí se conservan todos los documentos técnicos, de avance y de planificación.

El archivo principal de referencia ahora es:

`App/Aparte/Documentacion/Documentacion.md`

Desde este documento se puede acceder a las secciones clave del proyecto: MoSCoW, inventario de avance, Design Thinking y retrospectiva.

---

## 2. MoSCoW

### Must Have

- Registro de sesión activa con NFC.
- Carga dinámica de fichas y competencias desde la base de datos.
- Interfaz de configuración de sesión en PHP.
- Registro de asistencias en la base de datos.
- Navegación segura entre dashboard, ajustes y sesión activa.

### Should Have

- Información clara de rutas de archivos y documentación.
- Control de sesión y cierre de sesión seguro.
- Identificación única de aprendices mediante serial NFC.

### Could Have

- Mejoras en la interfaz visual y experiencia de usuario.
- Páginas adicionales para reportes y métricas de asistencia.
- Pruebas automatizadas o validación más robusta.

### Won't Have (por ahora)

- Integración con servicios externos de terceros.
- Soporte para múltiples métodos de autenticación.
- Aplicación móvil dedicada aparte del lector NFC en navegador.

---

## 3. Inventario de lo que se lleva hasta el momento

- Página de inicio y login funcionando.
- Carpeta `App/Dashboard/` con la vista principal del panel.
- Carpeta `App/Ajustes/` con la vista de configuración del sistema.
- Carpeta `App/Registrar_Aprendices/` para gestión de aprendices.
- Carpeta `App/Configurar_Sesion/` con formulario de configuración de sesión.
- Carpeta `App/Aparte/bootstrap-5.3.8-dist/` con dependencias de Bootstrap.
- Carpeta `App/Aparte/Documentacion/` con todos los documentos del proyecto.
- Integración con base de datos MySQL mediante `conexion.php`.
- Páginas PHP para la gestión de sesión NFC.
- Documentos de avance, configuración, estructura, pruebas, restricciones y sistema.
- Inventario de datos de entrada y salida del flujo de login, sesión y asistencia NFC en `App/Aparte/Documentacion/Inventario.md`.

---

## 4. Design Thinking

### Empatizar

El proyecto considera al instructor como usuario principal y busca facilitar el registro de asistencia en clases técnicas.

### Definir

Se define una necesidad clara: un sistema rápido y confiable para registrar asistencia usando tecnología NFC, con mínimo esfuerzo en la interfaz y control de sesiones.

### Idear

Se plantearon soluciones basadas en:

- Formularios de configuración de sesión.
- Lectura de tarjetas NFC desde el navegador.
- Gestión de aprendices y fichas en la base de datos.

### Prototipar

Se construyó un prototipo inicial con HTML, CSS y JavaScript que luego se convirtió a PHP para integrar la base de datos.

### Testear

Las pruebas actuales se enfocan en:

- Validar la carga de datos desde MySQL.
- Confirmar que el lector NFC detecta seriales de tarjeta.
- Verificar que los registros de asistencia se almacenan correctamente.

---

## 5. Apartado de retrospectiva

### Qué funcionó

- Estructura de carpetas clara por módulos.
- Documentación centralizada en `Aparte/Documentacion/`.
- Uso de PHP para cargar datos dinámicos desde la base de datos.
- Avance visible en el control de sesiones y registro de asistencia.

### Qué no funcionó o quedó pendiente

- Verificar la normalización de seriales NFC en todos los formatos.
- Completar pruebas de flujo con aprendices reales.
- Ajustar rutas si se aplican cambios de carpeta.

### Próximos pasos

- Consolidar todos los documentos en una carpeta de documentación estable.
- Probar el sistema completo en XAMPP con rutas locales.
- Documentar cualquier cambio de nombre o ubicación de archivos.

---

## 6. Rutas importantes y revisadas

- `App/Aparte/Documentacion/Documentacion.md`
- `App/Aparte/Documentacion/Avances.md`
- `App/Aparte/Documentacion/Config.md`
- `App/Aparte/Documentacion/EstructuraProyecto.md`
- `App/Aparte/Documentacion/Pruebas.md`
- `App/Aparte/Documentacion/Restricciones.md`
- `App/Aparte/Documentacion/Sistema_de_Asistencias_full.md`

### URLs de prueba en XAMPP

- http://localhost/NFC/App/Configurar_Sesion/Configurar.php

> Se revisaron las direcciones de archivos dentro de la carpeta de documentación para evitar rutas incorrectas y se normalizó un nombre de archivo con espacios.
