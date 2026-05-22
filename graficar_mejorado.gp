# Configuración del gráfico
set terminal png size 900,600 enhanced font "Arial,14"
set output "grafico_mejorado.png"

# Etiquetas y título
set xlabel "Tiempo (s)"
set ylabel "Posición (m)"
set title "MRU - Integrantes: Ana y Luis - Velocidad: 3.00 m/s"

# Cuadrícula y leyenda
set grid
set key top left

# Definición de la función usando 'x' (obligatorio en Gnuplot)
f(x) = m*x + b

# Realizar ajuste lineal automático
fit f(x) "datos_mru.txt" using 1:2 via m, b

# Graficar puntos y la recta calculada utilizando f(x)
plot "datos_mru.txt" using 1:2 with points pt 7 ps 1.5 title "Datos experimentales", \
 f(x) with lines lw 3 title sprintf("Ajuste: posición = %.2f·t + %.2f (v=%.2f m/s)", m, b, m)

