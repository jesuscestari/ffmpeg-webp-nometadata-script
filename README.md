# Image to WebP Converter

Script ZSH para macOS que convierte imágenes a WebP eliminando metadatos automáticamente.

## Descripción

Convierte múltiples formatos de imagen (JPG, PNG, BMP, TIFF) a WebP con compresión optimizada y sin metadatos. Ideal para optimizar imágenes web manteniendo calidad.

## Características

- ✅ Convierte múltiples formatos: JPG, JPEG, PNG, BMP, TIFF
- ✅ Elimina todos los metadatos automáticamente
- ✅ Compresión ajustable (por defecto: 80%)
- ✅ Organiza salida en carpeta separada
- ✅ Compatible con macOS (ZSH)

## Instalación

### Requisitos

- macOS
- ZSH (shell por defecto en macOS)
- FFmpeg (`brew install ffmpeg`)

### Configuración

1. Copia el script a tu directorio de preferencia:

```bash
cp image-conversion.sh ~/bin/
chmod +x ~/bin/image-conversion.sh
```

2. (Opcional) Agrega a tu `.zshrc` para acceso global:

```bash
alias img2webp='~/bin/image-conversion.sh'
```

## Uso

1. Coloca las imágenes en un directorio
2. Navega al directorio desde terminal:

```bash
cd /ruta/a/tus/imágenes
```

3. Ejecuta el script:

```bash
./image-conversion.sh
```

Las imágenes convertidas se guardarán en `webp_optimizadas_sin_metadata/`

## Personalización

Edita el script para cambiar la calidad:

```bash
QUALITY=80  # Cambiar este valor (0-100)
```

## Notas

- El script sobrescribe archivos existentes sin confirmación (`-y`)
- Preserva el nombre original del archivo (solo cambia extensión)
- Los metadatos EXIF y otros se eliminan automáticamente

## Licencia

MIT
