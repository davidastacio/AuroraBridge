# AuroraBridge v0.5.1

Esta edición incorpora el núcleo oficial de VODKA v0.5.1 y conserva la configuración AuroraBridge probada en una RTX 3060 Ti: presupuesto de streaming de 3000 MiB, DLSS/Streamline, MFG Unlocker 2x, Reflex, precarga protegida de pipelines y tema del overlay. La primera ejecución desde v0.4.15 puede recompilar shaders una vez.

> El perfil NVIDIA de 1024 MiB es específico del controlador. Aplícalo una vez con aurora-bridge.exe nvprofile.
# AuroraBridge

AuroraBridge es una variante experimental para Windows NVIDIA basada en el port upstream del proyecto. Su objetivo es mejorar la estabilidad de carga en equipos con recursos limitados, manteniendo el paquete limpio y separado de las partidas y cachés de desarrollo.

## Mejoras de esta variante

- Retención limitada de hasta 192 pipelines gráficos durante la primera entrada al mundo.
- Pausa automática de esa retención cuando quedan menos de 2 GiB de RAM física disponible.
- Registro de pipelines que provoquen esperas largas para poder prepararlos en la siguiente sesión.
- Preparación de hasta 16 pipelines lentos, con protección de memoria.
- Presupuesto de streaming configurado en 3000 MiB.
- Perfil de montón de shaders NVIDIA de 1024 MiB para el ejecutable de la variante, cuando se configura con `aurora-bridge.exe nvprofile`.
- Tema visual azul cian para el panel de FPS y los menús del emulador.
- Configuración preparada para DLSS 2x mediante Streamline y MFG Unlocker cuando esos componentes están presentes.

## Resultados de referencia

En una RTX 3060 Ti con 16 GB de RAM y la misma ruta de prueba, AuroraBridge registró 24,1 FPS reales frente a 20,7 FPS con la instalación de referencia. El mayor tirón del tramo comparable bajó de 438 ms a 235 ms. La entrada al mapa bajó de 4,16 s a 2,99 s en las ejecuciones comparadas.

Son mediciones de una sola máquina. El resultado depende de la GPU, el controlador, la caché de pipelines y la zona recorrida.

## Instalación limpia

Este paquete no incluye el juego, partidas guardadas, cachés compiladas, shaders compilados ni logs de la máquina de desarrollo.

1. Extrae AuroraBridge en un SSD interno.
2. Abre `Jugar-AuroraBridge.cmd` y cambia `LARP_GAME_DIR` por la carpeta de tu dump.
3. Si quieres configurar el montón de shaders de NVIDIA para este ejecutable, ejecuta una vez `aurora-bridge.exe nvprofile` desde una consola normal.
4. Ejecuta `Jugar-AuroraBridge.cmd`.

La primera ejecución puede generar una caché local en las carpetas `cache`, `data`, `logs` y `runtime-temp`.

## Créditos

AuroraBridge conserva las licencias y créditos del proyecto upstream. Consulta `LICENSE`, `licenses`, `UPSTREAM-README.md` y `UPSTREAM-CHANGELOG.md`.

