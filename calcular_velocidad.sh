#!/bin/bash
# Script corregido para calcular velocidad en MRU
echo "=== Cálculo de velocidad (MRU) ==="

# Filtramos el archivo para ignorar comentarios y líneas vacías
datos_limpios=$(grep -v '^#' datos_mru.txt | grep -v '^$')

# Extraer el primer punto
primer_t=$(echo "$datos_limpios" | head -n 1 | awk '{print $1}')
primer_x=$(echo "$datos_limpios" | head -n 1 | awk '{print $2}')

# Extraer el último punto de forma segura
ultimo_t=$(echo "$datos_limpios" | tail -n 1 | awk '{print $1}')
ultimo_x=$(echo "$datos_limpios" | tail -n 1 | awk '{print $2}')

echo "Punto inicial: t=$primer_t s, x=$primer_x m"
echo "Punto final: t=$ultimo_t s, x=$ultimo_x m"

# Calcular delta y velocidad usando bc
delta_t=$(echo "$ultimo_t - $primer_t" | bc)
delta_x=$(echo "$ultimo_x - $primer_x" | bc)
velocidad=$(echo "scale=2; $delta_x / $delta_t" | bc)

echo "Velocidad calculada: $velocidad m/s"

# Guardar resultado en un archivo
echo "Velocidad del móvil: $velocidad m/s" > velocidad.txt
echo "Fórmula: posición(t) = $primer_x + $velocidad × t" >> velocidad.txt

