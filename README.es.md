<p align="center"><img src="res/batteryhub.png" width="96" alt="Icono de BatteryHub"></p>

<h1 align="center">BatteryHub</h1>

<p align="center"><strong>Your devices. At a glance.</strong><br>Tus dispositivos, de un vistazo.<br>Monitor de batería gratuito y de código abierto para Windows.</p>

<p align="center"><a href="README.md">English</a> · GPL-3.0-or-later</p>

<p align="center"><img src="res/publication-taskbar-candidates.png" width="420" alt="Captura real de la barra de tareas de Windows 11 con BatteryHub y QuotaHub candidatos"></p>

## Acerca del proyecto

Este proyecto comenzó como un fork personal de la implementación Rust de BatteryHub de ferloom, inspirada a su vez en el BatteryHub original en C++ creado por krisgfx9 y sus colaboradores. Quise adaptar mejor la integración con mi escritorio Windows, la posición en la barra de tareas, la personalización, el soporte de dispositivos y la experiencia de uso. OpenAI Codex ayudó durante el desarrollo.

Es un fork comunitario no oficial. No sustituye al proyecto original ni está respaldado por sus autores. Se conservan las atribuciones en [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) y en el código. Proyecto de referencia: [ferloom/Wireless-Device-Battery-Monitor](https://github.com/ferloom/Wireless-Device-Battery-Monitor). La dirección aprobada para este fork es [fevegit/BatteryHub](https://github.com/fevegit/BatteryHub); su aplicación hermana es [QuotaHub](https://github.com/fevegit/QuotaHub).

## Funciones

- Porcentaje e icono para ratones, auriculares, teclados, mandos y otros dispositivos compatibles; consulta la lista completa en el [README en inglés](README.md#supported-devices).
- Tarjetas al pasar el cursor, gráficas, historial local, estadísticas, avisos de batería baja y preferencias por dispositivo.
- **Keep visible in standby / Mantener visible en reposo:** opción individual, desactivada por defecto. Conserva con brillo normal el último porcentaje válido durante el reposo o un fallo temporal. No inventa porcentajes ni añade valores retenidos al historial.
- Modos **Grouped** e **Individual** en la vista nativa. Grouped reúne los dispositivos en una franja; Individual permite colocar cada uno en su propio anclaje. La posición se configura de forma independiente.
- Posición central, junto a la flecha del área de notificación y otros anclajes laterales compatibles en la vista nativa. Arrastre, bloqueo, desbloqueo y posiciones guardadas.
- Si la comprobación nativa falla, BatteryHub vuelve al modo de iconos del área de notificación.

## Instalación y compatibilidad

La versión 1.7.4 Native Public Preview está disponible en la [release de GitHub](https://github.com/fevegit/BatteryHub/releases/tag/v1.7.4), con instalador por usuario y ZIP portable. El paquete incluye el host y adaptador nativos con fallback a la bandeja; no es tray-only.

El instalador no necesita privilegios de administrador. El instalador y el portable no tienen firma Authenticode oficial. Windows puede mostrar su aviso habitual de editor o SmartScreen; no desactives las protecciones de Windows.

La vista nativa se ha validado únicamente en Windows 11 x64, compilación 26300.9818, con las identidades exactas de Explorer, `taskbar.dll` y símbolos públicos de Windows que valida el host. Está limitada a la barra principal horizontal. En otros sistemas, si faltan los símbolos o falla una comprobación, utiliza el modo de bandeja. La barra vertical y las secundarias no están soportadas por este candidato nativo. El soporte estable de la vista tradicional se describe en la [documentación de compatibilidad](docs/COMPATIBILITY.md).

## Rendimiento medido

En una muestra de 30 segundos sin interacción, el 30 de noviembre de 2026, en Windows 11 Pro x64 compilación 26300, el proceso de BatteryHub, su supervisor y el host nativo sumaron **17,64 MB de working set** y **0,047 segundos de CPU**. Es una muestra breve de este equipo, no un benchmark ni una garantía; no incluye Explorer ni otras aplicaciones. El README en inglés conserva además la comparación histórica medida con BatteryHub 1.7.3.

## Privacidad y actualizaciones

Las lecturas, el historial y las preferencias permanecen en este PC. BatteryHub no usa telemetría y consulta los dispositivos en modo de solo lectura; no modifica firmware ni controladores. Las actualizaciones remotas siguen desactivadas hasta configurar una clave de publicación; crear este repositorio no las activa. La revisión de Codex Security está bloqueada antes del modelado de amenazas, así que no es una auditoría completa. Gitleaks señaló dos claves públicas de prueba desechables en el historial remoto; la revisión manual confirmó que no son credenciales vigentes. La vista nativa puede obtener símbolos públicos de Microsoft; esa solicitud no incluye datos de batería ni de cuentas.

## Gratis, comunidad y contribuciones

BatteryHub es gratuito y de código abierto. No tiene funciones de pago, suscripciones, anuncios ni donaciones obligatorias. Una futura donación, si se configura una cuenta oficial, será opcional y no desbloqueará funciones ni prioridad de soporte. No hay un enlace de donación configurado actualmente.

Es un proyecto personal mantenido en el tiempo libre y desarrollado con herramientas de asistencia de IA. El tiempo disponible es limitado, por lo que no se garantizan respuestas o correcciones inmediatas. Se aceptan [informes de errores](https://github.com/fevegit/BatteryHub/issues/new/choose), sugerencias y pull requests. Revisaré las contribuciones cuando tenga disponibilidad y antes de fusionarlas. Consulta [CONTRIBUTING.md](CONTRIBUTING.md). No incluyas credenciales, números de serie, capturas privadas ni rutas personales.

## Créditos y licencia

Gracias a krisgfx9 y sus colaboradores por el BatteryHub original en C++, a ferloom y los colaboradores por la implementación Rust, y a quienes contribuyeron con código, protocolos, pruebas y traducciones. OpenAI Codex se utilizó como asistente de desarrollo; sus sugerencias fueron adaptadas y revisadas.

BatteryHub se distribuye bajo GPL-3.0-or-later. Conserva [LICENSE](LICENSE), [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) y las atribuciones en el código.
