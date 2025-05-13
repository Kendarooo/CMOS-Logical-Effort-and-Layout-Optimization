## Tarea II - Diseño y simulación de circuitos CMOS

A continuación, se presenta la segunda tarea del curso. La tarea consiste en resolver un problema de diseño aplicando la teoría de Esfuerzo Lógico para proponer y comparar dos soluciones distintas, evaluando su desempeño en términos de retardo de propagación y consumo de potencia. Posteriormente, se debe llevar a cabo el diseño físico (layout) de ambos circuitos, optimizando el trazado para minimizar capacitancias parásitas. Finalmente, se realizarán simulaciones post-trazado, incluyendo las parásitas, para comparar los resultados prácticos contra las predicciones teóricas y analizar la validez de los métodos de estimación utilizados.
## Parte I:
Se presentará la resolución del problema 9.4 planteado en [1], mediante el análisis de dos posibles implementaciones de un circuito digital, utilizando como base la teoría de Esfuerzo Lógico. Se estimarán los retardos de propagación y el consumo de potencia para dos alternativas de diseño: una basada en el uso de compuertas lógicas simples en cascada y otra mediante una compuerta lógica compleja. A continuación, se expone la implementación utilizando compuertas simples:
<p align="center">
  <img src="imag/comp_simples.png" alt="Diagrama" width="650">
</p>

Los resultados obtenidos fueron:

- **Número de etapas (N):**

  <p align="center">$N = 2$</p>

- **Ganancia lógica (G):**

<p align="center"> $G = \left( \frac{5}{3} \right) \times \left( \frac{5}{3} \right)$ </p> <p align="center"> $G = \frac{25}{9}$ </p>


- **Esfuerzo de carga (H):**
<p align="center"> $C_{load} = 500\lambda$ </p> <p align="center"> $C_{in} = 30\lambda$ </p>
<p align="center"> $H = \frac{500\lambda}{30\lambda}$ </p>
  <p align="center">$H = \frac{50}{3}$</p>

- **Balance de la red (B):**

  <p align="center">$B = 1$</p>

- **Retardos parasitarios (P):**

<p align="center"> $P = 2 + 2$ </p> <p align="center"> $P = 4$ </p>

- **Esfuerzo total (F):**

<p align="center"> $F = G \times B \times H$ </p> <p align="center"> $F = \frac{25}{9} \times 1 \times \frac{50}{3}$ </p> <p align="center"> $F = \frac{1250}{27}$ </p> <p align="center"> $F \approx 46.30$ </p>

- **Esfuerzo óptimo por etapa ($\hat{F}$):**

<p align="center"> $\hat{F} = \sqrt{F}$ </p> <p align="center"> $\hat{F} = \sqrt{46.30}$ </p> <p align="center"> $\hat{F} \approx 6.8$ </p>

- **Retardo total (D):**

<p align="center"> $D = N \times \hat{F} + P$ </p> <p align="center"> $D = 2 \times 6.8 + 4$ </p> <p align="center"> $D = 17.6\tau$ </p>

El retardo de la compuerta es $16.7\tau$, donde se considera el $\tau$ más lento, que es el de bajada para aproximar la estimación de retardo:

<p align="center">$D = 17.6 \times 25.48ps = 448.448 ps $</p>



- **Retardo normalizado a FO4:**

  <p align="center">$D_{FO4}\approx 3.52\, \text{FO4}$</p>


Ahora bien, para alcanzar un esfuerzo óptimo de $\hat{F} = 6.8$, y una carga final de $500\lambda$, se calculan las siguientes capacitancias:

- **Capacitancia de entrada de la segunda etapa ($C_{in2}$):**



 <p align="center">$C_{in2} = \frac{500\lambda \times \frac{5}{3}}{6.8} \approx 122\lambda$</p>
  <p align="center">
  
  </p>

- **Capacitancia de entrada de la primera etapa ($C_{in}$):**

  <p align="center">$C_{in} = \frac{122.55\lambda \times \frac{5}{3}}{6.8} \approx 30\lambda$</p>
- **Frecuencia máxima (F):**
<p align="center">
  $F_{\text{max}} = \frac{1}{448.448 \, \text{ps}} \approx 2.23 \, \text{GHz}$
</p>

Para el cálculo de la potencia proemdio se utiliza la siguiente ecuación:

<p align="center">
$\textit{P} = \alpha \cdot C \cdot (V_{DD})^2 \cdot f $
</p>
Para este cálculo, se realiza el análisis del factor de actividad:
<p align="center">
  <img src="imag/FA_sencilla.png" alt="Diagrama" width="650">
</p>
  

<p align="center">
  <img src="imag/comp_simples_salidas.png" alt="Diagrama" width="650">
</p>

Para ajustar el tamaño de los transistores, utilizamos el principio de que la capacitancia de entrada de una compuerta lógica es proporcional al tamaño del transistor:
<p align="center"> $C_{in} \propto W$ </p>
La capacitancia total se distribuye entre estos transistores utilizando la relación de tamaños PMOS:NMOS = 2:1. Para la NOR inicial, se tiene:
<p align="center">$C_{in} = W_N + W_P = x + 4x = 5x$</p>
Sustituyendo:

<p align="center">$5x = 30 \Rightarrow x = \frac{30}{5} = 6$</p>

<p align="center">$W_N = 6\lambda$</p> 
<p align="center">$W_P = 24\lambda$</p>

De la misma manera, se obtienen los tamaños para la NOR final: 
<p align="center">$W_N = 24\lambda$</p>
<p align="center">$W_P = 98\lambda$</p>



--------------------------------------------------------------

Continuando con la resolución del problema, se tiene la compuerta compleja, la cual combina operaciones OR-OR-AND-INV en una sola etapa lógica. Esta estructura se analiza como una única compuerta con esfuerzo lógico compuesto, seguida de un inversor final que actúa como segunda etapa del diseño. 

<p align="center">
  <img src="imag/comp_compleja.png" alt="Diagrama" width="650">
</p>



- **Número de etapas (N):**

  <p align="center">$N = 2$</p>



- **Ganancia lógica (G):**

  <p align="center">$G = 2$</p>



- **Esfuerzo de carga (H):**

  <p align="center">$H = \frac{500\lambda}{30\lambda} = \frac{50}{3}$</p>



- **Balance de la red (B):**

  <p align="center">$B = 1$</p>



- **Retardos parasitarios (P):**

  <p align="center">$P = 4 + 1 = 5$</p>




- **Esfuerzo total (F):**

  <p align="center">$F = G \cdot B \cdot H = 2 \cdot 1 \cdot \frac{50}{3} = \frac{100}{3} \approx 33.33$</p>



- **Esfuerzo óptimo por etapa ($\hat{F}$):**

  <p align="center">$\hat{F} = \sqrt{F} = \sqrt{\frac{100}{3}} \approx 5.77$</p>



- **Retardo total (D):**

  <p align="center">$D = N \cdot \hat{F} + P = 2 \cdot 5.77 + 5 = 16.54\tau$</p>

Pra aproximar la estimación de retardo:

<p align="center">$D = 16.54 \times 25.48ps = 421.44 ps $</p>


  

- **Retardo normalizado a FO4:**

  <p align="center">$D_{FO4} = \frac{16.54}{5} \approx 3.31 \, \text{FO4}$</p>



- **Capacitancia de entrada de la segunda etapa ($C_{in2}$):**

  <p align="center">$C_{in2} = \frac{500\lambda \cdot 1}{5.77} \approx 86\lambda$</p>



- **Capacitancia de entrada de la primera etapa ($C_{in}$):**

  <p align="center">$C_{in} = \frac{86\lambda \cdot 1}{5.77} \approx 30\lambda$</p>

- **Frecuencia máxima (F):**
<p align="center">
  $F_{\text{max}} = \frac{1}{421.44 \, \text{ps}} \approx 2.37 \, \text{GHz}$
</p>


Para el cálculo de la potencia proemdio se utiliza la siguiente ecuación:

<p align="center">
$\textit{P} = \alpha \cdot C \cdot (V_{DD})^2 \cdot f $
</p>
Analizando previamente el factor de actividad, sustituimos valores:

$$
\textit{P} = \frac{15}{256} \cdot 1.315 \, \text{fF} \cdot (1.8)^2 \cdot 2.37 \, \text{GHz}
$$
Obteniendo: 
$$
\textit{P} = 591.7nW
$$
<p align="center">
  <img src="imag/comp_compleja_salidas.png" alt="Diagrama" width="650">
</p>

  Nuevamente, se realiza el análisis del dimensionamiento de transistores. Para la NOR inicial se obtiene:
<p align="center">$W_N = 6\lambda$</p>
<p align="center">$W_P = 24\lambda$</p>
Y para la siguiente etapa, resulta: 
<p align="center">$W_N = 58\lambda$</p>
<p align="center">$W_P = 28\lambda$</p>


## Parte II

Utilizando la aproximación de Elmore, se prosigue con el análisis de tiempos de retardo y contaminación. Donde el $\tau$ de subida es de 21.06 ps y el $\tau$ de bajada es de 60.88 ps. 

- **Compuerta simple:** 
En esta configuración se debe tomar en cuenta dos etapas, en la cual la segunda depende de la primera. Para este caso, se trabaja sobre la primera NOR de entrada y se estudia cada respectivo tiempo. Dado que las dos compuertas son iguales, solo se realizan los cálculas de una, con el objetivo de evitar redundancias.
<p align="center">
  <img src="imag/elmore_simple1.png" alt="Diagrama" width="650">
</p>
<p align="center">
  <img src="imag/elmore_simple2.png" alt="Diagrama" width="650">
</p>
Seguidamente, se trabaja sobre la salida de la segunda NOR, tal como lo muestra la siguiente imagen. Asimismo, se estudian sus respectivos tiempos. 
<p align="center">
  <img src="imag/elmore_simple2.jpeg" alt="Diagrama" width="650">
</p>

<p align="center">
  <img src="imag/elmore_simple3.png" alt="Diagrama" width="650">
</p>

Para determinar los tiempos de retardo y de contaminación, se identificaron las combinaciones de entrada que activan los caminos críticos de cada caso. Posteriormente, se sumaron los tiempos correspondientes a cada etapa involucrada, obteniendo así los siguientes resultados:
### tpdf
**Entradas:** A = 0, B = 0, C = 1, D = 0, E = 1, F = 0  

`tpdf = 331.44 ps + 103.8 ps = 435.24 ps`


### tcdf
**Entradas:** A = 0, B = 0, C = 0, D = 0, E = 1, F = 1  

`tcdf = 331.44 ps + 51.9 ps = 383.34 ps`


### tpdr
**Entradas:** A = 1, B = 0, C = 1, D = 0, E = 0, F = 0  
`tpdr = 190.3 ps + 203.84 ps = 394.14 ps`


### tcdr
**Entradas:** A = 1, B = 1, C = 1, D = 1, E = 0, F = 0  

`tcdr = 95.15 ps + 203.84 ps = 298.99 ps`

----------------------------------------------------------------------


- **Compuerta Compleja:** Esta configuración se estudia en dos partes. Para la primera, tenemos la compuerta compleja, tal como se muestra en la siguiente figura. Asimismo, se muestran sus respectivos cálculos.

  <p align="center">
  <img src="imag/imagenKendall.png" alt="Compleja" width="650">
</p>
  <p align="center">
  <img src="imag/elmore_simple5.png" alt="Compleja" width="650">
</p>
En la segunda parte del análisis, estudiamos el inversor de la compuerta.
    <p align="center">
  <img src="imag/elmore_simple6.png" alt="Compleja" width="650">
</p>

Se repiten los cálculos de tiempo de propagación y contaminación para cada camino crítico.

###  tpdf
**Entradas:** A = 1, B = 1, C = 0, D = 0  

`tpdf = 433.16 ps + 51.9 ps = 488.06 ps`



###  tcdf
**Entradas:** A = 0, B = 0, C = 0, D = 0  

`tcdf = 216.58 ps + 51.9 ps = 268.48 ps`



### tpdr
**Entradas:** A = 1, B = 0, C = 1, D = 0  

`tpdr = 276.8 ps + 76.44 ps = 353.24 ps`


###  tcdr 
**Entradas:** A = 1, B = 1, C = 1, D = 1  

`tcdr = 134.4 ps + 76.44 ps = 210.84 ps`
## Parte III:

En esta implementación, se observa que los valores de capacitancia deseada implican un número elevado de unidades de λ. Considerando que $\lambda = 90 nm$. Para no superar la altura permitida, se opta por distribuir los transistores a lo ancho del área. Esto se logra replicando transistores en paralelo, lo que permite alcanzar la capacitancia deseada sin incrementar la altura del diseño. 

- **Compuerta sencilla:**

– Una capacitancia de entrada de 30λ equivale a 2700 nm.  
– Una capacitancia de entrada de 122λ equivale a 10980 nm.  

  Para la primer capacitancia de entrada tenemos:  
  PMOS: 4 transistores de 540 nm → `4 × 540 = 2160 nm`  
  NMOS: 2 transistores de 270 nm → `2 × 270 = 540 nm`  
  **Total:** `2160 + 540 = 2700 nm`
Ahora, para la capacitancia de entrada de 122λ, se tiene:
 PMOS: 12 transistores de 720 nm → `12 × 720 = 8640 nm`  
  NMOS: 6 transistores de 360 nm → `6 × 360 = 2160 nm`  
  **Total:** `8640 + 2160 = 10800 nm`

  
Si bien, la suma no da un valor exacto, es una aproximación práctica.
<p align="center">
  $\frac{10800 \, \text{nm}}{122}  = 88.52 \approx 90 \, \text{nm}$
</p>

- **Simulación con los tiempos de propagación y contaminación:**
  Para la simulación se varió el testbench, específicamente el código de estímulo para obtener los retardos para cada caso, midiendo la diferencia entre las transiciones de entrada y salida. Posteriormente se utilizó la herramienta de measurements para automatizar y agilizar la obtención de los tiempos.
 <p align="center">
  <img src="imag/tiempos_propag_contam_sencilla.png" alt="Diagrama" width="650">
</p>

- **Tabla resumen con los tiempos de propagación y contaminación:**
– Sencilla

| Tiempo     | Elmore         | Simulado     |
|------------|----------------|--------------|
|  tpdf    |  435.24 ps  |      438.8 ps  |
|  tcdf    |  383.34 ps   |  306.7ps    |
|  tpdr    |   394.14 ps  |   315.3 ps   |
|  tpdr    |  298.99 ps   |   239.7ps   |



- **Compuerta compleja:**
  De la misma manera que se calculó el número de transistores para la compuerta sencilla, se calculan los números de transistores para la compuerta compleja:
– Una capacitancia de entrada de 30λ equivale a 2700 nm.  
– Una capacitancia de entrada de 86λ equivale a 7740 nm.  

  Para la primer capacitancia de entrada tenemos:  
  PMOS: 4 transistores de 540 nm → `4 × 540 = 2160 nm`  
  NMOS: 2 transistores de 270 nm → `2 × 270 = 540 nm`  
  **Total:** `2160 + 540 = 2700 nm`
Ahora, para la capacitancia de entrada de 7740λ (inversor), se tiene:
 PMOS: 7 transistores de 720 nm → `7 × 720 = 5040 nm`  
  NMOS: 7 transistores de 360 nm → `7 × 360 = 2520 nm`  
  **Total:** `5040 + 2520 = 7560 nm`

Al igual que en la compuerta ssencilla, se utiliza una aproximación práctica:
<p align="center">
  $\frac{7560 \, \text{nm}}{86}  = 87.9 \approx 90 \, \text{nm}$
</p>

  
- **Simulación con los tiempos de propagación y contaminación:**
Para la simulación se utilizó en el testbench un banco de estímulos, asimismo, se utilzó la herramienta de measurements para la medición de los tiempos.
    <p align="center">
  <img src="imag/tiempos_propag_contam_compleja.png" alt="Compleja" width="650">
</p>

   <p align="center">
  <img src="imag/tiempos_propag_contam_compleja2png.png" alt="Compleja" width="650">
</p>



- **Tabla resumen con los tiempos de propagación y contaminación:**
– Compleja

| Tiempo     | Elmore         | Simulado     |
|------------|----------------|--------------|
| tpdf    |    488.06 ps   |   481.6ps   |
| tcdf    |    268.48 ps  |    239.4ps   |
| tpdr    |   353.24 ps   |   328.8ps    |
| tcdr    |   210.84 ps   |  202.7ps  |




## Parte IV:

El diagrama de palitos de la compuerta compleja sería el siguiente, este se ha diseñado tomando en cuenta que debe de minimizaar las capacitancias en el diseño.

<p align="center">
  <img src="imag/Compleja.png" alt="Compleja" width="650">
</p>

Este diseño de la compuerta compleja también necesita el diseño de un inversor para obtener la función requerida, siendo esta la de la siguiente imagen.

<p align="center">
  <img src="imag/NOT.png" alt="NOT" width="650">
</p>

La compuerta sencilla está compuesta por 3 NOR, por lo cual se usa el mismo diagrama de palitos para las 3 NOR necesarios, siendo este el de la siguiente imagen, igualmente minimizando las capacitancias del diseño.

<p align="center">
  <img src="imag/NOR.png" alt="NOR" width="650">
</p>

## Parte V (Trazado Circuitos):
Se realiza el trazado del circuito completo, primeramente, se realiza el trazado para la compuerta simple como se observa en la siguiente imagen, utilizando los diseños propuestos en la parte 4 para de esta manera minimizar las capacitancias del diseño.

Esta configuración es la primera NOR del diseño siendo la que posee en el diseño la entrada A y entrada B, con salida E la cual se conecta al NOR final

<p align="center">
  <img src="imag/layoutsencilla1.jpg" alt="Trazado completo compuerta simple" width="650">
</p>

Este diseño corresponde a la segunda NOR la cual tiene como entradas C y D con salida F la cual va hacia la NOR final.

<p align="center">
  <img src="imag/layoutsencilla2.jpg" alt="Trazado completo compuerta simple" width="650">
</p>

Esta es la NOR que posee la salida Q, con entradas E y F.

<p align="center">
  <img src="imag/layoutsencilla3.jpg" alt="Trazado completo compuerta simple" width="650">
</p>

Este es el resultado del extracted para la simulación de las compuertas post parasíticas.

<p align="center">
  <img src="imag/layoutsencilla4.jpg" alt="Trazado completo compuerta simple" width="650">
</p>

Para el resultado de la simulación es la siguiente imagen la cual simula las entradas A, B, C y D junto con la salida Q, esta posee grandes diferencias con respecto a la simulación inicial

<p align="center">
  <img src="imag/layoutsencilla5.jpg" alt="Trazado completo compuerta simple" width="650">
</p>


De igual manera, se realiza el trazado de la compuerta compleja, utilizando el diseño propuesto anteriormente.

<p align="center">
  <img src="imag/layoutcomp.png" alt="Trazado completo compuerta compleja" width="650">
</p>

## Parte VI (Extra):
Se analiza el consumo energético de compuertas simples y complejas en circuitos digitales, considerando la probabilidad de que las entradas se encuentren en el estado "alto" para determinar el consumo de energía correspondiente a cada tipo de compuerta.

La probabilidad de cada entrada se expresa como:

<p align="center">
  $P_{\text{int}} = \frac{1}{4}$
</p>

Con la probabilidad asociada a cada entrada, se puede determinar el factor de actividad utilizando la frecuencia máxima posible:

$$
P_s = \alpha \cdot C \cdot V_{dd}^2 \cdot f = \alpha \cdot (C_{\text{area}} \cdot A_{\text{chip}}) \cdot V_{dd}^2 \cdot f
$$

Basándonos en la tecnología X018Tech y en el valor de referencia estándar para capacitancia por área $C_{\text{área}} = 450 \, \text{pF/mm}^2$, se utilizan los siguientes parámetros del diseño:

- **Tamaño del área del chip**:  $$4.48 \ \mu m \times 29 \ \mu m $$

Este valor se elige debido a su representatividad en las tecnologías de fabricación modernas, especialmente en procesos de 90nm o similares, como el utilizado en X018Tech. Finalmente, se realizan los cálculos de potencia considerando la mayor frecuencia posible para la compuerta simple y compleja, respectivamente:
<p align="center">
  $P_{\text{sencilla}} = \frac{63}{256} \times \left( 450 \, \text{pF/mm}^2 \times (4.48 \, \mu m \times 29 \, \mu m) \right) \times (1.8^2) \times 2.23 \times 10^9 \approx 103.22 \, \mu W$
</p>

<p align="center">
  $P_{\text{compleja}} = \frac{15}{256} \times \left( 450 \, \text{pF/mm}^2 \times (4.48 \, \mu m \times 29 \, \mu m) \right) \times (1.8^2) \times 2.37 \times 10^9 \approx 26.30 \, \mu W$
</p>

La compuerta sencilla consume más potencia debido a su mayor tamaño en comparación con la compuerta compleja, que, a pesar de trabajar a una mayor frecuencia, presenta un menor consumo.

