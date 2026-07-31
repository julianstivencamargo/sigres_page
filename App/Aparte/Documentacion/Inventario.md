### Inventario de lo que se lleva hasta el momento

Control de inventario mediante ingenieria inversa de lo que se lleva hasta el momento (Ultimo Commit -m "version final de mvp" 21 / 07 / 2026):

------------------------------------------------------------------------------------

### Organizacion de carpetas 

Quedaron 5 carpetas con los siguiente nombres en orden:

 1. Ajustes
    - Ajustes.html
    - Cerrar_sesion.php
    - style.css
 2. Aparte
    1. Documentacion
    2. Prototipo
    3. booststrap-5.3.8.dist
 3. Configuracion_Sesion
    1. Sesion_Activa
        - Resumen.html
        - Sesion.php
        - style.css 
    - Configurar.php
    - Crear_Sesion.php
    - style.css
 4. Dashboard
    - Dashboard.html 
    - style.css
 5. Resgistrar_Aprendices
    - Registrar.html
    - style.css

Por fuera de las 5 carpetas quedaron los siguientes 8 archivos:

1. README.md
2. conexion.php
3. index.php
4. login.php
5. Obtener_Aprendices.php
6. registrar_asistencia.php
7. style.css
8. terminar_sesion.php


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