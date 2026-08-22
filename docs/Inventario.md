### Inventario de lo que se lleva hasta el momento

Control de inventario mediante ingenieria inversa de lo que se lleva hasta el momento (Ultimo Commit -m "version final de mvp" 21 / 07 / 2026):

------------------------------------------------------------------------------------

### Organizacion de carpetas

La estructura actual separa el codigo publico (servido por Apache) del codigo
interno y los recursos:

```
NFC/
1. public/           (documentroot de Apache)
    1. Dashboard
        - Dashboard.html
    2. Configurar_Sesion
        1. Sesion_Activa
            - Sesion.php
            - Resumen.html
        - Configurar.php
    3. Ajustes
        - Ajustes.html
    4. Registrar_Aprendices
        - Registrar.html
    5. prototipo
        - index.html
    6. api
        - registrar_asistencia.php
        - obtener_aprendices.php
        - terminar_sesion.php
        - crear_sesion.php
        - cerrar_sesion.php
    7. assets
        1. css
            - login.css, dashboard.css, configurar.css, sesion.css, ajustes.css
        2. vendor
            1. bootstrap
    - index.php
    - login.php
2. src/
    1. core
        - conexion.php
3. config/
    - database.php
    - database.example.php
4. db/
    - schema.sql
5. docs/
    - Documentacion.md, Avances.md, Pruebas.md, Restricciones.md, Inventario.md, image.png
    - Desing Thinking/
    - Moscow/
```


![alt text](image.png)


------------------------------------------------------------------------------------

### Apartados funcionales del proyecto

En esta seccion se listan los apartados **funcionales** del proyecto:

1. Inicio de sesion.
2. Configuracion de la sesion.
3. Sesion activa.

Todos estos apuntan a un MVP que cumpla con la funcion principal del proyecto NFC.a

------------------------------------------------------------------------------------

### Apartados no funcionales del proyecto

En esta seccion se listan los aparatados **no funcionales** del proyecto (solo FrontEnd):

1. Dashboard.
2. Registar Aprendices.
3. Resumen de la sesion.
4. Ajustes.

Estos apartados se encuentran desarrollados de manera FrontEnd, pero no tienen nada funcional.

------------------------------------------------------------------------------------

### Datos de entrada y salida del sistema

#### Datos de entrada

1. Credenciales del instructor: usuario y contraseña para iniciar sesión.
2. Datos de configuración de sesión: id_ficha, id_competencia y tolerancia_minutos.
3. Datos del aprendiz: id_aprendiz, nombre, numero_identidad y serial_nfc.
4. Identificador de sesión activa: id_sesion.

#### Datos de salida

1. Sesión de usuario activa para permitir el acceso al sistema.
2. Registro de la sesión en la base de datos con estado ACTIVA.
3. Confirmación de asistencia con mensajes de éxito, duplicado, cerrada o tarjeta no registrada.
4. Información enviada a la interfaz: ficha, competencia, aprendices cargados y aprendices ya registrados.
5. Respuestas JSON para el proceso de registro NFC desde el frontend