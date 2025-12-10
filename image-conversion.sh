#!/bin/zsh

setopt NULL_GLOB

QUALITY=80
OUTPUT_FOLDER=webp_optimizadas_sin_metadata

mkdir -p $OUTPUT_FOLDER

echo "Iniciando conversión..."

for ext in jpg JPG jpeg JPEG png PNG bmp BMP tiff TIFF; do
  for f in *.$ext; do
    [ -e $f ] || continue
    base=${f%.*}
    out=$OUTPUT_FOLDER/${base}.webp
    echo "Convirtiendo $f a $out"
    ffmpeg -y -i $f -map_metadata -1 -q:v $QUALITY $out
  done
done

echo "¡Listo!"

unsetopt NULL_GLOB
