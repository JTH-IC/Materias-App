# Iconos de la App

Este directorio debe contener los iconos en los siguientes formatos y tamaños:

## Requeridos por Tauri

| Archivo | Tamaño | Uso |
|---------|--------|-----|
| `32x32.png` | 32×32 | Barra de tareas Windows |
| `128x128.png` | 128×128 | General |
| `128x128@2x.png` | 256×256 | Retina macOS |
| `icon.icns` | Múltiples | macOS app icon |
| `icon.ico` | Múltiples | Windows app icon |
| `tray-icon.png` | 16×16 / 22×22 | Bandeja del sistema |

## Generación rápida

### Opción 1: Online (recomendado)
1. Abre https://icon.kitchen / https://appicon.co / https://iconifier.net
2. Sube `icon.svg` (ya está en esta carpeta)
3. Descarga el paquete completo
4. Copia los archivos aquí

### Opción 2: ImageMagick (si lo instalas)
```bash
# Instalar: winget install ImageMagick.ImageMagick
magick icon.svg -resize 32x32 32x32.png
magick icon.svg -resize 128x128 128x128.png
magick icon.svg -resize 256x256 128x128@2x.png
magick icon.svg -resize 16x16 tray-icon.png
magick icon.svg icon.ico
magick icon.svg icon.icns
```

### Opción 3: PowerShell nativo (Windows 10+)
```powershell
# Requiere Windows 10 1703+ para convertir SVG a PNG
# No nativo para .ico/.icns
```

## Icono actual (placeholder)

El archivo `icon.svg` contiene el diseño base:
- Fondo índigo (#4F46E5) - color de marca Tauri/Supabase
- Libro blanco con páginas
- Checkmark verde (progreso)
- Calendario ámbar (eventos)

## Colores de marca sugeridos

```css
--primary: #4F46E5;      /* Índigo - principal */
--primary-hover: #4338CA;
--success: #10B981;      /* Verde - completado */
--warning: #F59E0B;      /* Ámbar - recordatorios */
--danger: #EF4444;       /* Rojo - urgente */
```

Reemplaza estos placeholders con iconos reales antes de hacer `tauri build` para distribución.