# Retiro del ciclo por sexo en la UNALM (2026-I)

Proyecto final del curso de **Inferencia Estadística** (UNALM, Facultad de Economía y Planificación, 2026-II).

**Integrantes:** Brian Alva y Camila Bautista · **Docente:** Luz Bullón

**Pregunta:** ¿la proporción de alumnos de pregrado que se retiran del ciclo es distinta entre mujeres y hombres?

📄 **Informe completo:** [`informe/informe_final.pdf`](informe/informe_final.pdf)

## Resumen

- **Datos:** portal público de reportes de la UNALM (reportes.lamolina.edu.pe, *Población académica > Alumnos matriculados*), ciclo 2026-I, consultado el 06/12/2026. Son 6,590 alumnos: 3,234 mujeres y 3,356 hombres.
- **Diseño:** muestra aleatoria simple de 583 alumnos por sexo. Ese tamaño da una potencia de 0.80 para detectar una diferencia de 8% frente a 13% con α = 0.05.
- **Resultado:** en la muestra se retiró el 9.3% de las mujeres y el 7.5% de los hombres. La diferencia, de 1.7 puntos porcentuales, tiene un IC 95% de [−1.5; 4.9] puntos, con Z = 1.06 y p = 0.29, así que **no se rechaza H0**. Fisher (p = 0.34) y Cochran-Mantel-Haenszel por especialidad (p = 0.29) llevan a la misma conclusión.
- **Validación con el censo:** en la población, el retiro es de 7.9% en mujeres y 8.5% en hombres. El IC contiene la diferencia real, y en 2,000 muestras simuladas la cobertura del IC fue de 96.3%.

## Cómo reproducirlo

1. Instala R (versión 4.1 o superior) y los paquetes:
   ```r
   install.packages(c("ggplot2", "pwr", "jsonlite", "writexl", "scales"))
   ```
2. Abre `retiro-sexo-univ.Rproj` en RStudio, o fija esta carpeta como directorio de trabajo.
3. Ejecuta:
   ```r
   source("analisis_retiro_sexo.R")
   ```

El script intenta descargar los datos del portal. Si no puede, usa `data/conteos_2026I.csv`. Luego regenera la base, la muestra (`set.seed(2026)`), las figuras y `resultados/resumen.csv`.

## Estructura

```
├── analisis_retiro_sexo.R        # análisis completo en R
├── data/
│   ├── conteos_2026I.csv         # conteos del portal (carrera × sexo × edad × retiro)
│   ├── carreras.csv              # códigos de carrera, facultad y especialidad
│   ├── base_alumnos_2026I.csv    # base reconstruida, una fila por alumno
│   ├── base_alumnos_2026I.xlsx   # la misma base en Excel
│   └── muestra_2026I.csv         # muestra usada en el informe
├── figuras/                      # 6 gráficos usados en el informe
├── resultados/resumen.csv        # todas las cifras clave
└── informe/
    ├── informe_final.pdf         # informe para entregar
    ├── informe_final.md          # fuente del informe
    ├── estilo.css                # estilo APA 7 y portada UNALM
    ├── formato_apa.py            # da formato APA a tablas y figuras
    └── logo_unalm.png            # escudo para la portada
```

Para regenerar el PDF desde la fuente (requiere pandoc, Python y Google Chrome):

```bash
cd informe
pandoc informe_final.md -s --mathml --embed-resources --css=estilo.css -o informe.html
python formato_apa.py informe.html
google-chrome --headless --no-pdf-header-footer --print-to-pdf=informe_final.pdf informe.html
```
