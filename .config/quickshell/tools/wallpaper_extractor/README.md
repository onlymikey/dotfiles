# Phone Wallpaper Extractor for Quickshell

## ¿Qué es esta herramienta? / What is this tool?
Esta herramienta es un extractor minimalista (3 KB) de código abierto para obtener el fondo de pantalla del smartphone Android conectado por ADB y mostrarlo de forma fidedigna en la maqueta interactiva del panel de Quickshell.

## Seguridad y Privacidad / Safety & Privacy
- **100% de Solo Lectura:** Únicamente invoca el método del sistema `IWallpaperManager.getWallpaper()` de Android.
- **Sin acceso a archivos personales ni fotos:** No lee fotos, galerías, mensajes ni almacenamiento privado.
- **Sin escritura en el teléfono:** Los bytes de la imagen se envían en tiempo real por el canal estándar `stdout` de ADB directamente a la memoria de tu PC (`~/.cache/quickshell/phone_wallpaper.png`). No guarda nada en el almacenamiento (`/sdcard/`) de tu teléfono.
- **Permisos estándar:** Se ejecuta con los permisos predeterminados del usuario `shell` (UID 2000) a través de `app_process`.
- **Sin dependencias externas ni telemetría.**

## Código Fuente / Source Code
El código fuente en Java completo se encuentra en `WallpaperExtractor.java`. Es transparente, mide menos de 70 líneas y utiliza reflexión para interactuar directamente con el servicio de fondo de pantalla de Android.

## Compilación / Build Instructions
Si deseas auditar y compilar el archivo `.dex` por ti mismo:
```bash
./build.sh
```
Requiere JDK 8+ y `d8` o `r8.jar`.
