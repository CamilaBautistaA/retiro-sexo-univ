---
pagetitle: "¿Se retiran del ciclo más las mujeres que los hombres? Diferencia de proporciones de retiro en el pregrado de la UNALM, semestre 2026-I"
lang: es
---

```{=html}
<section class="portada">
  <p class="u">UNIVERSIDAD NACIONAL AGRARIA LA MOLINA</p>
  <p class="f">FACULTAD DE ECONOMÍA Y PLANIFICACIÓN</p>
  <img class="logo" src="logo_unalm.png" alt="Escudo de la UNALM">
  <p class="tipo">TRABAJO FINAL DEL CURSO DE INFERENCIA ESTADÍSTICA:</p>
  <p class="titulo">“¿SE RETIRAN DEL CICLO MÁS LAS MUJERES QUE LOS HOMBRES? DIFERENCIA DE PROPORCIONES DE RETIRO EN EL PREGRADO DE LA UNALM, SEMESTRE 2026-I”</p>
  <p class="rot">INTEGRANTES:</p>
  <p class="nom">BRIAN ALVA<br>CAMILA BAUTISTA</p>
  <p class="rot">DOCENTE:</p>
  <p class="nom">LUZ BULLÓN</p>
  <p class="pie">LIMA - PERÚ<br>2026</p>
</section>
```

# I. PLANTEAMIENTO DEL PROBLEMA Y PREGUNTA ESTADÍSTICA

Cada semestre, una parte de los alumnos de pregrado de la UNALM se retira del ciclo después de matricularse. El retiro tiene costos para el alumno (atraso en la carrera, pérdida de pagos) y para la universidad (vacantes que no se usan y menor eficiencia en la graduación). Si el retiro afectara más a un sexo que al otro, convendría orientar las tutorías o el apoyo académico hacia ese grupo. Por eso nos preguntamos si el sexo del alumno está asociado con la probabilidad de retirarse.

**Pregunta de investigación.** ¿La proporción de alumnos de pregrado que se retiran del ciclo 2026-I es distinta entre mujeres y hombres?

**Pregunta estadística.** Sean $p_F$ y $p_M$ las proporciones de retiro de mujeres y hombres. Queremos estimar $\delta = p_F - p_M$ y contrastar

$$H_0:\; p_F = p_M \qquad \text{frente a} \qquad H_1:\; p_F \neq p_M, \qquad \alpha = .05.$$

Usamos una hipótesis alternativa bilateral porque, antes de ver los datos, no teníamos razones firmes para esperar que uno de los dos grupos se retirara más. El tema permite aplicar todo lo visto en el curso: estimación por máxima verosimilitud de una proporción Bernoulli, intervalo de confianza para una diferencia de proporciones, prueba Z de dos proporciones y análisis de potencia.

# II. DATOS, POBLACIÓN, MUESTRA Y PARÁMETRO

## 2.1  Fuente de los datos

Los datos provienen del portal público de reportes de la universidad (reportes.lamolina.edu.pe, módulo *Población académica > Alumnos matriculados*), consultado el 06/12/2026 para el ciclo 2026-I (Universidad Nacional Agraria La Molina [UNALM], 2026). El portal publica conteos agregados por especialidad, sexo, edad y estado del alumno. El estado puede ser MAT (matriculado vigente) o RCI (retiro del ciclo). Con esos conteos reconstruimos una base con una fila por alumno: si el portal dice que hay 7 hombres de 31 años de una especialidad que siguen matriculados, la base tiene 7 filas con esas características. El total reconstruido coincide con el total oficial del portal: 6,590 alumnos.

## 2.2  Población, unidad y variables

- **Población objetivo:** los 6,590 alumnos de pregrado de la UNALM registrados en el ciclo 2026-I, entre matriculados vigentes y retirados. Son 3,234 mujeres y 3,356 hombres, de 12 especialidades y 8 facultades.
- **Unidad de análisis:** el alumno.
- **Variable respuesta:** $Y = 1$ si el alumno se retiró del ciclo (estado RCI) y $Y = 0$ si siguió matriculado.
- **Variable de agrupación:** sexo (Mujer, Hombre).
- **Covariables descriptivas:** edad en años (el portal agrupa a los mayores como "35 a más") y especialidad.
- **Parámetro de interés:** $\delta = p_F - p_M$, la diferencia entre la proporción de retiro de mujeres y la de hombres.

## 2.3  Diseño muestral

El portal entrega un censo, no una muestra. Para aplicar inferencia de manera honesta, tratamos la base reconstruida como el marco muestral y tomamos de ella una **muestra aleatoria simple sin reemplazo dentro de cada sexo** (muestreo estratificado por sexo con igual tamaño por estrato). El tamaño, $n = 583$ por grupo, sale del análisis de potencia (ver capítulo VI). Usamos la semilla 2026 para que el muestreo sea reproducible.

Este diseño tiene una ventaja didáctica: como conocemos el valor real de $\delta$ en la población, al final podemos comprobar si el intervalo y la prueba funcionaron. Ese valor real **no se usó** para planear ni para analizar la muestra, solo para validar. La Tabla 1 resume la población y la muestra.

| | Mujeres | Hombres | Total |
|---|---:|---:|---:|
| Alumnos en la población ($N$) | 3,234 | 3,356 | 6,590 |
| Retirados en la población | 256 | 286 | 542 |
| Alumnos en la muestra ($n$) | 583 | 583 | 1,166 |
| Fracción de muestreo $n/N$ | 18.0% | 17.4% | 17.7% |

: Tabla 1. Población y muestra por sexo, ciclo 2026-I.

## 2.4  Calidad de los datos

Los datos son registros administrativos oficiales, así que no hay errores de respuesta ni valores faltantes en sexo, estado o especialidad. Tienen tres limitaciones que conviene declarar: la edad viene en años enteros y agrupada en "35 a más"; los alumnos retirados no tienen registrado su nivel (ciclo de estudios), por lo que esa variable no sirve como covariable; y los datos cubren un solo semestre.

# III. ANÁLISIS EXPLORATORIO Y VERIFICACIÓN DE SUPUESTOS

## 3.1  Retiro por sexo en la muestra

En la muestra se retiraron 54 de 583 mujeres (9.3%) y 44 de 583 hombres (7.5%). La Tabla 2 muestra la tabla de contingencia y la Figura 1 compara las proporciones con su intervalo de confianza individual.

| Sexo | No se retiró | Se retiró | Total | Proporción de retiro |
|---|---:|---:|---:|---:|
| Mujer | 529 | 54 | 583 | 0.0926 |
| Hombre | 539 | 44 | 583 | 0.0755 |
| Total | 1,068 | 98 | 1,166 | 0.0840 |

: Tabla 2. Tabla de contingencia sexo × retiro en la muestra.

![Figura 1. Proporción de retiro por sexo en la muestra, con intervalos de confianza al 95% para cada proporción.](../figuras/01_retiro_sexo_muestra.png){width=52%}

Las mujeres de la muestra se retiran un poco más, pero los intervalos de los dos grupos se superponen casi por completo. Esto anticipa que la diferencia podría deberse al azar del muestreo.

## 3.2  Edad y especialidad

En la muestra, los alumnos que se retiran son algo más jóvenes: su edad media es de 22.0 años, frente a 23.3 años de los que siguen matriculados (prueba de Mann-Whitney, $p = .005$). La Figura 2 muestra que el retiro se concentra entre los 19 y 24 años en ambos sexos y es raro después de los 28. La distribución de edad es parecida en mujeres y hombres (en la población, ambos tienen una mediana de 22 años), así que la edad no parece explicar una diferencia entre sexos.

![Figura 2. Distribución de la edad de los alumnos de la muestra según sexo y retiro.](../figuras/03_edad_retiro_muestra.png){width=68%}

La especialidad, en cambio, sí importa mucho. La Figura 3 usa toda la población como contexto descriptivo: el retiro va desde 3.2% en Ingeniería en Gestión Empresarial hasta 15.1% en Pesquería. Además, la proporción de mujeres cambia mucho entre especialidades (31% en Ingeniería Estadística e Informática y 67% en Industrias Alimentarias). Cuando una variable se asocia a la vez con el sexo y con el retiro, puede crear o esconder una diferencia entre sexos. También se ve que la diferencia cambia de signo de una especialidad a otra: en Economía e Industrias Alimentarias se retiran más las mujeres, y en Biología e Ingeniería Estadística e Informática, más los hombres. Por eso, en la sección 5.3 repetimos la prueba controlando por especialidad.

![Figura 3. Proporción de retiro por especialidad y sexo en la población 2026-I (contexto descriptivo).](../figuras/02_retiro_especialidad_poblacion.png){width=85%}

## 3.3  Verificación de supuestos

La prueba Z y el intervalo de Wald para dos proporciones requieren tres condiciones (Agresti, 2013).

1. **Variable Bernoulli.** Cada alumno se retira ($Y=1$) o no ($Y=0$). Dentro de cada sexo, $Y_i \sim \text{Bernoulli}(p)$ con la misma $p$ para todos los alumnos del grupo. Esto es razonable porque estimamos la proporción promedio del grupo.
2. **Independencia.** Dentro de cada sexo la muestra es aleatoria simple, y los dos grupos son disjuntos, así que las muestras son independientes entre sí. Como el muestreo es sin reemplazo y la fracción de muestreo ronda el 18% (mayor que el 10% que suele tomarse como límite), la independencia entre observaciones es solo aproximada. Por eso reportamos también el intervalo con corrección por población finita (CPF).
3. **Aproximación normal.** Exigimos al menos 10 éxitos y 10 fracasos por grupo. Se cumple con holgura, como muestra la Tabla 3.

| Grupo | $n\hat p$ | $n(1-\hat p)$ | ¿Cumple? |
|---|---:|---:|:---:|
| Mujer | 54 | 529 | Sí |
| Hombre | 44 | 539 | Sí |

: Tabla 3. Condición de éxitos y fracasos para la aproximación normal.

Como respaldo que no depende de la aproximación normal, aplicamos también la prueba exacta de Fisher.

# IV. ESTIMACIÓN PUNTUAL POR MÁXIMA VEROSIMILITUD

Para un grupo con $n$ alumnos, de los cuales $x$ se retiran, la verosimilitud Bernoulli y su logaritmo son (Casella y Berger, 2002)

$$L(p) = p^{x}(1-p)^{n-x}, \qquad \ell(p) = x\ln p + (n-x)\ln(1-p).$$

Al derivar e igualar a cero,

$$\ell'(p) = \frac{x}{p} - \frac{n-x}{1-p} = 0 \;\;\Longrightarrow\;\; \hat p = \frac{x}{n}.$$

Es un máximo, porque $\ell''(p) = -x/p^2 - (n-x)/(1-p)^2 < 0$. La información de Fisher es $I(p) = n/[p(1-p)]$, de modo que el error estándar asintótico del EMV es $\text{EE}(\hat p) = \sqrt{\hat p(1-\hat p)/n}$. Por la propiedad de invarianza del EMV, el estimador de máxima verosimilitud de $\delta$ es $\hat\delta = \hat p_F - \hat p_M$.

Comprobamos el resultado maximizando $\ell(p)$ numéricamente con `optimize()` en R. Ambos métodos dan el mismo valor (Tabla 4). La Figura 4 muestra las dos curvas de log-verosimilitud, con su máximo en $\hat p$.

| Grupo | $x$ | $n$ | $\hat p = x/n$ | $\hat p$ numérico | EE($\hat p$) |
|---|---:|---:|---:|---:|---:|
| Mujer | 54 | 583 | 0.0926 | 0.0926 | 0.0120 |
| Hombre | 44 | 583 | 0.0755 | 0.0755 | 0.0109 |

: Tabla 4. Estimadores de máxima verosimilitud de la proporción de retiro.

![Figura 4. Log-verosimilitud Bernoulli de cada sexo. Las líneas discontinuas marcan el EMV.](../figuras/04_logverosimilitud.png){width=55%}

El estimador de la diferencia es $\hat\delta = 0.0926 - 0.0755 = 0.0172$. En la muestra, las mujeres se retiran 1.7 puntos porcentuales más que los hombres.

# V. INTERVALO DE CONFIANZA Y PRUEBA DE HIPÓTESIS

## 5.1  Intervalo de confianza para $p_F - p_M$

El intervalo de Wald al 95% es

$$\hat\delta \pm z_{0.975}\sqrt{\frac{\hat p_F(1-\hat p_F)}{n_F} + \frac{\hat p_M(1-\hat p_M)}{n_M}} = 0.0172 \pm 1.96 \times 0.0162 = [-0.0147;\; 0.0490].$$

Si multiplicamos cada varianza por el factor de corrección por población finita $(N-n)/(N-1)$, el intervalo se estrecha a $[-0.0117;\; 0.0460]$. Los dos intervalos contienen al cero. Con 95% de confianza, la diferencia real puede ir desde 1.2–1.5 puntos porcentuales a favor de los hombres hasta 4.6–4.9 puntos a favor de las mujeres.

## 5.2  Prueba Z de dos proporciones

Bajo $H_0$ ambas proporciones son iguales, así que se estima una proporción combinada $\hat p = (54+44)/1166 = 0.0840$, y el estadístico es

$$Z = \frac{\hat p_F - \hat p_M}{\sqrt{\hat p(1-\hat p)\left(\frac{1}{n_F}+\frac{1}{n_M}\right)}} = \frac{0.0172}{0.0163} = 1.055.$$

El valor p bilateral es $2\,P(Z > 1.055) = .291$. Como $.291 > .05$, **no se rechaza $H_0$**. La función `prop.test()` sin corrección de continuidad da el mismo resultado ($\chi^2 = Z^2 = 1.11$, $p = .291$), y la prueba exacta de Fisher también ($p = .342$).

## 5.3  Control por especialidad (Cochran-Mantel-Haenszel)

Como la especialidad se asocia con el sexo y con el retiro (sección 3.2), aplicamos la prueba de Cochran-Mantel-Haenszel (Mantel y Haenszel, 1959), que compara a mujeres y hombres dentro de cada una de las 12 especialidades y luego combina los resultados. La razón de odds común estimada es 1.26, con IC 95% de [0.82; 1.93], y la prueba da $\chi^2_{\text{CMH}} = 1.13$ con $p = .287$. La conclusión no cambia: aun comparando dentro de la misma especialidad, no hay evidencia de que el retiro difiera por sexo.

| Método | Estadístico | Valor p | Decisión ($\alpha = .05$) |
|---|---:|---:|---|
| Z de dos proporciones | $Z = 1.055$ | .291 | No se rechaza $H_0$ |
| Fisher exacta | — | .342 | No se rechaza $H_0$ |
| Cochran-Mantel-Haenszel por especialidad | $\chi^2 = 1.13$ | .287 | No se rechaza $H_0$ |

: Tabla 5. Resumen de las pruebas de hipótesis.

# VI. ANÁLISIS DE POTENCIA Y TAMAÑO DE MUESTRA

Planeamos el tamaño de muestra antes de tomarla. Consideramos relevante para la gestión académica detectar una diferencia de 5 puntos porcentuales, por ejemplo 8% frente a 13%. Fijamos $\alpha = .05$ bilateral y una potencia de 0.80. Con el tamaño de efecto de Cohen (1988) para proporciones,

$$h = 2\arcsin\sqrt{0.13} - 2\arcsin\sqrt{0.08} = 0.164, \qquad n = \frac{2\,(z_{0.975}+z_{0.80})^2}{h^2} = \frac{2\,(1.960 + 0.842)^2}{0.164^2} \approx 582$$

alumnos por grupo. La función `pwr.2p.test()` del paquete pwr (Champely, 2020), que resuelve la potencia de forma exacta, da 583, y ese es el tamaño que usamos. Con corrección por población finita habrían bastado menos alumnos, pero preferimos el valor sin corrección porque es más conservador. La Figura 5 muestra cómo crece la potencia con $n$: con 583 por grupo se alcanza justo 0.80.

![Figura 5. Curva de potencia para detectar 8% frente a 13% con α = .05. La línea punteada vertical marca n = 583.](../figuras/05_curva_potencia.png){width=52%}

Esto significa que la muestra estaba bien preparada para detectar una diferencia de 5 puntos o más. **No** estaba preparada para detectar diferencias pequeñas. Como se ve en el capítulo VII, la diferencia real en la población es de apenas 0.6 puntos. Para ese efecto, la potencia con $n = 583$ es de solo 0.066, y detectarlo con 80% de potencia exigiría unos 32,218 alumnos por grupo, más que toda la población de la universidad.

# VII. VALIDACIÓN CONTRA LA POBLACIÓN

Como tenemos el censo, podemos comparar nuestras conclusiones con el valor real. En la población, $p_F = 0.0792$ y $p_M = 0.0852$, así que $\delta = -0.0061$: en realidad las mujeres se retiran un poco **menos** que los hombres, al revés que en nuestra muestra. Aun así, el intervalo de la muestra, $[-0.0147;\; 0.0490]$, sí contiene el valor real, y la conclusión de no rechazar $H_0$ es coherente con una diferencia real prácticamente nula.

Para evaluar los métodos más allá de una sola muestra, repetimos el muestreo 2,000 veces con el mismo diseño (Figura 6).

- El IC de Wald al 95% contuvo la diferencia real en el **96.3%** de las muestras, muy cerca del 95% nominal. Que esté un poco por encima se explica porque el intervalo sin CPF es algo más ancho de lo necesario al muestrear el 18% de la población.
- La prueba rechazó $H_0$ en el **6.0%** de las muestras. Como la diferencia real es casi cero, esa proporción se acerca a $\alpha = .05$ y coincide con la potencia baja calculada en el capítulo VI.
- La distribución de $\hat\delta$ tiene forma de campana y está centrada en el valor real, lo que respalda la aproximación normal y muestra que el estimador es insesgado. Nuestra muestra ($\hat\delta = 0.017$) cayó en la cola derecha, pero dentro del rango esperable.

![Figura 6. Distribución muestral de la diferencia estimada en 2,000 muestras. Verde: valor poblacional. Naranja: nuestra muestra.](../figuras/06_distribucion_muestral.png){width=52%}

# VIII. CÓDIGO REPRODUCIBLE

Todo el análisis se hizo en R (R Core Team, 2026), con los paquetes `ggplot2` (Wickham, 2016), `pwr` (Champely, 2020), `jsonlite` y `writexl`. El script `analisis_retiro_sexo.R` descarga los datos del portal si hay conexión. Si no la hay, usa la copia guardada en `data/conteos_2026I.csv`. Luego reconstruye la base, calcula el tamaño de muestra, toma la muestra con `set.seed(2026)`, genera las seis figuras y guarda todas las cifras de este informe en `resultados/resumen.csv`. Para reproducirlo, basta con abrir la carpeta del repositorio en RStudio y ejecutar `source("analisis_retiro_sexo.R")`. El núcleo de la inferencia es el siguiente (el script completo está en el repositorio):

```r
set.seed(2026)
h <- ES.h(0.13, 0.08)                                   # efecto de Cohen
n_grupo <- ceiling(pwr.2p.test(h = h, power = 0.80)$n)  # 583 por grupo
muestra <- do.call(rbind, lapply(split(poblacion, poblacion$sexo),
                     function(d) d[sample(nrow(d), n_grupo), ]))
x <- tapply(muestra$retiro, muestra$sexo, sum); n <- c(n_grupo, n_grupo)
p_hat <- x / n                                          # EMV
delta <- p_hat[1] - p_hat[2]
ic <- delta + c(-1, 1) * qnorm(0.975) * sqrt(sum(p_hat * (1 - p_hat) / n))
prop.test(x, n, correct = FALSE)                        # Z^2 = chi-cuadrado
fisher.test(table(muestra$sexo, muestra$retiro))
mantelhaen.test(table(muestra$sexo, factor(muestra$retiro, 1:0),
                      muestra$especialidad), correct = FALSE)
```

# IX. INTERPRETACIÓN DE RESULTADOS

## 9.1  Desde el punto de vista estadístico

Al analizar nuestra muestra aleatoria de 583 estudiantes por cada sexo, observamos que la tasa de retiro fue del 9.3% en las mujeres frente al 7.5% en los hombres. Aunque a primera vista parece haber una ligera brecha de 1.7 puntos porcentuales, esta diferencia no resulta estadísticamente significativa (*Z* = 1.06, *p* = .29). Esto se confirma al observar el intervalo de confianza al 95% para la diferencia real ($p_F - p_M$), que va desde −1.5 hasta 4.9 puntos porcentuales; como el cero cae cómodamente dentro de este rango, la variación observada puede atribuirse al azar del muestreo. Tanto la prueba exacta de Fisher como el análisis estratificado por especialidad (Cochran-Mantel-Haenszel) respaldan exactamente lo mismo: no tenemos evidencia para afirmar que el sexo esté asociado con la decisión de retirarse.

Ahora bien, en estadística sabemos que no rechazar la hipótesis nula no equivale a demostrar que ambos grupos sean idénticos. Sin embargo, gracias al análisis de potencia previo, sí podemos descartar que exista una brecha grande. Si la diferencia real hubiera sido de 5 puntos porcentuales o más, nuestro diseño habría tenido un 80% de probabilidad de detectarla. De hecho, el intervalo de confianza nos indica que, de existir alguna diferencia real, difícilmente superaría los 4.9 puntos a favor de las mujeres o los 1.5 puntos a favor de los hombres. Al contrastar esto con los datos censales de toda la universidad, nuestra lectura es coherente con la realidad: en la población de la UNALM, la diferencia es de apenas −0.6 puntos porcentuales, prácticamente nula.

## 9.2  En el contexto universitario

Si llevamos estos números a la realidad cotidiana del campus en el semestre 2026-I, vemos que aproximadamente 8 de cada 100 estudiantes de pregrado terminan retirándose del ciclo, y este fenómeno afecta casi por igual a hombres y mujeres. Para la gestión académica de la universidad, este hallazgo es muy útil: sugiere que diseñar programas de retención o tutorías segmentados por sexo no tendría mayor impacto. En cambio, nuestro análisis exploratorio apunta hacia dónde sí conviene mirar: la carrera y la edad. El retiro varía drásticamente entre especialidades (en Pesquería se retira casi cinco veces más gente que en Ingeniería en Gestión Empresarial) y afecta mucho más a los estudiantes más jóvenes (cerca del 10–11% en los de 21 años o menos, frente al 4.7% en los mayores de 25).

# X. DISCUSIÓN Y LIMITACIONES DEL ESTUDIO

Todo análisis empírico tiene fronteras metodológicas que conviene tener presentes al momento de interpretar sus alcances:

- **El uso del muestreo sobre un censo.** En la práctica, el portal de la universidad nos brinda el registro completo de los 6,590 estudiantes, por lo que no era estrictamente necesario hacer inferencia. Sin embargo, tomar una muestra aleatoria simple dentro de cada sexo nos permitió poner a prueba los métodos del curso en un escenario controlado y verificar qué tan bien funcionan cuando conocemos el parámetro real.
- **Una fotografía de un solo semestre.** Nuestros resultados reflejan lo ocurrido específicamente en el ciclo 2026-I. Extrapolar estas conclusiones a otros periodos académicos requiere cautela, ya que factores externos o cambios administrativos podrían alterar las tasas de retiro en futuros semestres.
- **Falta de variables socioeconómicas y académicas.** Al trabajar con registros administrativos públicos, solo contamos con datos demográficos básicos. No sabemos qué hay detrás de cada retiro: problemas económicos, carga laboral, rendimiento en evaluaciones parciales o motivos personales. Además, el sistema no registra el ciclo de estudios de quienes se retiran, lo que nos impidió evaluar si el problema se concentra en los primeros años.
- **Sensibilidad frente a diferencias muy pequeñas.** Calculamos el tamaño de muestra pensando en detectar brechas relevantes para la gestión (de al menos 5 puntos porcentuales). Esto significa que nuestro diseño no tiene suficiente potencia para capturar diferencias diminutas, como la de 0.6 puntos que existe en el censo, las cuales requerirían muestras gigantescas que superan el tamaño de toda la universidad.
- **Alcance descriptivo y homogeneidad.** Al ser un estudio observacional, solo evaluamos asociaciones, nunca relaciones de causa y efecto. Por otro lado, asumir una misma probabilidad de retiro para todos los hombres o todas las mujeres simplifica la realidad, ya que vimos que el comportamiento cambia mucho según la especialidad. Si bien la prueba de Cochran-Mantel-Haenszel ayudó a controlar este efecto, un siguiente paso natural sería ajustar un modelo de regresión logística que integre sexo, edad y carrera simultáneamente.

# XI. CONCLUSIONES

1. **El sexo no resultó ser un factor asociado al retiro.** Durante el semestre 2026-I no se encontró una diferencia significativa entre la proporción de mujeres y de hombres que se retiran del ciclo en la UNALM (9.3% frente a 7.5% en la muestra, *p* = .29). La leve diferencia observada es compatible con la variabilidad propia del muestreo.
2. **Validación de la inferencia.** La comparación posterior con los datos censales confirmó que las herramientas estadísticas empleadas (estimación por máxima verosimilitud, intervalos de confianza y pruebas de hipótesis) son coherentes con la realidad poblacional: el intervalo de confianza contuvo la diferencia efectiva, que es de apenas −0.6 puntos porcentuales.
3. **Foco para futuras intervenciones.** Dado que no encontramos diferencias en el retiro según el sexo, los esfuerzos de acompañamiento estudiantil y prevención de la deserción en la universidad deberían priorizar las especialidades con mayores tasas de retiro y a los estudiantes más jóvenes, donde realmente se concentran las diferencias.

# XII. REFERENCIAS BIBLIOGRÁFICAS {.referencias}

::: {.refs}
Agresti, A. (2013). *Categorical data analysis* (3.ª ed.). Wiley.

Casella, G. y Berger, R. L. (2002). *Statistical inference* (2.ª ed.). Duxbury.

Champely, S. (2020). *pwr: Basic functions for power analysis* (Versión 1.3-0) [Paquete de R]. https://CRAN.R-project.org/package=pwr

Cohen, J. (1988). *Statistical power analysis for the behavioral sciences* (2.ª ed.). Lawrence Erlbaum Associates.

Mantel, N. y Haenszel, W. (1959). Statistical aspects of the analysis of data from retrospective studies of disease. *Journal of the National Cancer Institute, 22*(4), 719–748.

R Core Team. (2026). *R: A language and environment for statistical computing* [Software]. R Foundation for Statistical Computing. https://www.R-project.org/

Universidad Nacional Agraria La Molina. (2026). *Población académica: Alumnos matriculados, ciclo 2026-I* [Conjunto de datos]. Recuperado el 6 de diciembre de 2026, de https://reportes.lamolina.edu.pe

Wickham, H. (2016). *ggplot2: Elegant graphics for data analysis*. Springer-Verlag. https://ggplot2.tidyverse.org
:::
