### Desing Thinking

En este apartado se realizara la descontruccion del MVP para entender porque funciona, identificar sus fallas y rediseñar una version mejorada optimizada para el usuario.

------------------------------------------------------------------------------------

### Empatizar

1. El proyecto consiste en un sistema de asistencias mediante NFC que usa el celular del instructor como lector para registrar las asistencias, esto funcionaria en papel debido a que resuelve el core del problema que es la ineficiencia de la toma de asistencia.

2. Que le podria gustar a los usuarios:
    - Interfaz de usuario agradable.
    - Colores representativos al Sena.
    - Solucion moderna poco vista.
    - Rapida toma de asistencia.
    - Poca interaccion con el sistema por parte de los aprendices.
    
    Que no le podria gustar a los usuarios:
    - Tener siempre la tarjeta NFC a la mano.
    - Falta de compatibilidad con dispositivos sin NFC.
    - Falta de compatibilidad con dispositivos IPhone.
    - Falta de compatibilidad con otros navegadores que no sean basados en Chromium.

3. Falta de pruebas en usuarios concurrentes para basar el MVP.

------------------------------------------------------------------------------------

### Definir

1. **Problema central.**

- Baja eficiencia a la hora de llamar a lista, esto conlleva a un gasto de tiempo de la formacion innecesario

2. **Desafio central**
- diseñar un sistema que aumente la eficiencia a la hora de tomar lista de estudiantes presentes, minimizando el riesgo de suplantacion de identidad.

----------------------------------------------------------------------------------------

### Idear

1. A partir de la ingeniería inversa del MVP, se analizan sus componentes centrales: lectura NFC, registro de asistencia, interfaz móvil y compatibilidad con dispositivos.
2. Se identifican las causas raíz de los problemas actuales:
    - dependencia total de NFC en el dispositivo del instructor,
    - falta de soporte para iPhone y navegadores no Chromium,
    - riesgo de suplantación por ausencia de verificación adicional,
    - experiencia de usuario poco clara para confirmación de registro.
3. Ideas clave generadas:
    - agregar un método alternativo de identificación (QR o código temporal) para dispositivos sin NFC,
    - mantener una interfaz limpia con colores institucionales y pasos guiados,
    - incluir confirmación visual y sonora de asistencia tomada,
    - implementar una capa de validación que relacione la tarjeta NFC con el aprendiz en la base de datos,
    - diseñar un flujo que minimice los toques: seleccionar sesión, registrar automáticamente y notificar al instructor.

----------------------------------------------------------------------------------------

### Prototipar

1. Prototipo basado en la versión actual del MVP:
    - pantalla principal con selección de sesión y estado de asistencia,
    - módulo de lectura NFC con mensaje de "Acerca la tarjeta" y confirmación instantánea,
    - sección de respaldo para ingreso manual o código QR cuando NFC no esté disponible.
2. El prototipo debe mostrar:
    - instrucciones claras para el instructor,
    - visualización del estudiante registrado y del estado de la sesión,
    - avisos de error cuando la tarjeta no coincide o no se detecta el dispositivo.
3. Con el prototipo se valida la solución antes de la implementación final, ajustando:
    - la nomenclatura y los colores para reflejar la identidad del Sena,
    - la compatibilidad de la interfaz con móviles y tablets,
    - la reducción del ciclo de toma de asistencia a pasos mínimos.

