# PRACTICA CALIFICADA DE ESTADISTICA

Universidad Privada San Juan Bautista
Asignatura: Sistematizacion y Metodos Estadisticos
Docente: Mg. Elmer Leonidas Landeo Alfaro
Ciclo: IV
Autora: GENTILLE MENDOZA JOSELYN ARIANA

## 1. Objetivo
Determinar la asociacion entre las horas semanales de practica con R y el puntaje de evaluacion.

## 2. Procedencia de los datos
Datos simulados de 11 estudiantes proporcionados por el docente.

## 3. Sistematizacion de datos
Se verificaron los identificadores, las columnas y los rangos de horas y puntajes.
Se recibieron 11 registros y se analizaron 10.
Se excluyo E11 por presentar un puntaje faltante.
Se conserva la base original sin modificaciones.

## 4. Estadistica descriptiva
| Variable | Media | Desviacion estandar |
|---|---:|---:|
| Horas | 5.50 | 3.027650 |
| Puntaje | 15.30 | 2.750757 |

## 5. Hipotesis
H0: No existe correlacion lineal entre las variables.
H1: Existe correlacion lineal entre las variables.
Nivel de significancia: 0.05.

## 6. Correlacion de Pearson
- n = 10
- r = 0.9405645
- p = 0.0000508
- IC 95%: [0.7624850; 0.9861743]

## 7. Interpretacion
El grafico presenta una tendencia ascendente aproximadamente lineal.
Existe una correlacion positiva muy fuerte entre las horas de practica y el puntaje.
Se rechaza H0 porque el valor p es menor que 0.05.
La muestra es pequena y los datos son simulados.
Los resultados no demuestran causalidad ni permiten generalizar a toda la poblacion.

## 8. Estructura del proyecto
- analisis.R: script del analisis.
- datos/practica.csv: datos originales.
- practica-estadistica.Rproj: proyecto de RStudio.
- README.md: documentacion.
- .gitignore: archivos excluidos de Git.
- resultados/: carpeta generada automaticamente.

## 9. Requisitos
R, RStudio, Git y acceso a GitHub.
No se requieren paquetes adicionales.

## 10. Reproduccion del analisis
Clonar el repositorio y abrir el archivo .Rproj.
Iniciar una sesion limpia de R.
Ejecutar source('analisis.R').
Verificar la generacion de resumen.csv, dispersion.png, correlacion.txt y sesion.txt.

## 11. Respuestas individuales

Pregunta 1:
Para repetir el analisis se necesitan los datos originales, el script, las instrucciones del README, la informacion de la sesion y el hash del commit.
Con datos nuevos se deben mantener las mismas definiciones de variables, verificar su calidad y aplicar nuevamente el procedimiento estadistico.

Pregunta 2:
Un commit registra una version de los cambios, mientras que un pull request propone integrar cambios de una rama a otra.
La revision permite detectar problemas de reproducibilidad, como rutas absolutas que no funcionan en otras computadoras.

## 12. Verificacion
El analisis se ejecuto localmente y genero los cuatro archivos solicitados.
n = 10 y r = 0.9405645.
Verificacion desde un clon nuevo: pendiente.

## 13. Evidencias
Pendiente de incorporar las evidencias de Git y el hash del commit reproducido.
