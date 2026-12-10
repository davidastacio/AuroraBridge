# AuroraBridge v0.5.2

AuroraBridge es una distribución experimental para Windows NVIDIA enfocada en estabilidad, frame pacing y equipos con recursos limitados.

## Mejoras incluidas

- Frame pacing mejorado para generación de frames DLSS.
- Menos microtirones al usar límites de 30, 40 o 60 FPS.
- Mejoras para audio, streaming, VRAM y compilación de pipelines.
- Protección contra consumo excesivo de memoria durante la compilación.
- Correcciones para objetos que desaparecen, parpadeos y reconstrucción de rayos.
- Shaders de reemplazo actualizados.
- DLSS, Streamline, Reflex y MFG Unlocker 2x preparados.
- Presupuesto de streaming configurado en 3000 MiB.
- Tema visual AuroraBridge para el HUD de rendimiento.
- Perfil NVIDIA de 1024 MiB aplicable con aurora-bridge.exe nvprofile.

## Instalación

1. Extrae el paquete fuera de C:\Program Files.
2. Abre Jugar-AuroraBridge.cmd con el Bloc de notas.
3. Cambia LARP_GAME_DIR a la carpeta que contiene game_scarlett_master.exe.
4. Ejecuta el archivo .cmd.

## Limite de FPS opcional

Al iniciar `Jugar-AuroraBridge.cmd` se muestran dos opciones:

- `1` fija 30 FPS, que es lo recomendado para mantener frame pacing estable en equipos modestos.
- `2` deja el limite desbloqueado. Entra al juego, pulsa `F10` y cambia **Limite de fotogramas** a 60 (o al valor que quieras). En este modo no se fuerza `LARP_FRAME_RATE=30`.

Si prefieres editarlo manualmente, deja esta línea vacía en el `.cmd`:

```bat
set "LARP_FRAME_RATE="
```

No se garantiza que el juego alcance 60 FPS nativos; el resultado depende de la GPU, CPU, resolución y generación de frames. El modo de 30 FPS sigue siendo el perfil recomendado.

El paquete no incluye el juego, partidas, cachés ni logs. La primera ejecución puede recompilar un shader de partículas y preparar pipelines.

## Controles recomendados

La configuración incluida usa 1920x1080, límite de 30 FPS, DLSS y generación de frames 2x. Las opciones visuales se pueden cambiar desde F10 o desde data\7952987A\settings.ini.

Consulta UPSTREAM-README.md, UPSTREAM-CHANGELOG.md y LICENSE para los créditos y licencias.
