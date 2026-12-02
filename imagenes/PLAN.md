# Plan de imágenes del libro (Cap. I y Cap. II de Marcos)

Estilo común: ilustración editorial plana,
azul marino #0A2540, azul #3B82F6, naranja #F59E0B y crema, sin texto dentro.

## Criterio (59 imágenes en todo el libro)
1. **Cada tema (1 a 17) abre con una ilustración**: el lector reconoce que empieza un tema nuevo.
2. **Dentro del tema, solo donde hay una historia o una escena** (personas, casos reales, Bolivia).
3. **Donde hay cuentas o código, diagrama y no ilustración.**
4. Mismo estilo y colores en todas, pie de una línea que dice qué mirar.

## Reglas para armar las secciones
1. **Una imagen por subtema grande, no por párrafo.** Máximo 1 cada 2–3 páginas para que el texto respire.
2. **La imagen va justo después del primer párrafo del subtítulo** (=== ...) que ilustra, nunca antes del título.
3. **No repetir lo que ya dibuja Typst.** Las 9 figuras de `figuras-marcos.typ` (PR 3) son diagramas que explican;
   estas imágenes ambientan. Si caen en el mismo subtítulo, primero la imagen y después el diagrama.
4. **Portadas a página completa**, sin pie de figura; las demás con pie corto (una línea).
5. **Ancho:** 100 % para las horizontales; 80 % si la página ya tiene tabla o QR.
6. **QR:** si un subtítulo tiene QR de laboratorio, la imagen va arriba y el QR al final de la sección.

## Dónde va cada imagen
| Archivo | Capítulo / sección | Después del subtítulo | Pie sugerido |
|---|---|---|---|
| 01-portada-cap1 | Portada Cap. I | (página de portada) | — |
| 12-sueno-antiguo | 1.1 | Un sueño muy antiguo | Talos y los autómatas: el sueño de máquinas que piensan es milenario. |
| 13-logica-booleana | 1.1 | Las piezas que hicieron falta | De la lógica de Boole a los chips de hoy. |
| 03-turing | 1.1 | La pregunta de Turing | ¿Persona o máquina? La prueba de Turing. |
| 14-dartmouth-1956 | 1.1 | Dartmouth, 1956 | El verano en que la IA recibió su nombre. |
| 15-perceptron-1958 | 1.2 | Los años del optimismo | El perceptrón: la primera red que aprende. |
| 04-inviernos-ia | 1.2 | Primer invierno | Los inviernos de la IA: el frío antes del brote. |
| 17-maquinas-campeones | 1.2 | Máquinas que vencen a campeones | Ajedrez y Go: los juegos como escaparate de la IA. |
| 18-imagenet-2012 | 1.2 | La revolución del aprendizaje profundo | ImageNet 2012: millones de fotos para aprender a ver. |
| 19-cybersyn | 1.3 | Un pionero regional: Cybersyn | La sala de operaciones de Cybersyn, Chile (1971-1973). |
| 05-bolivia-latam | 1.3 | Bolivia: desafíos y oportunidades | La IA también se piensa desde Bolivia. |
| 06-lenguas-originarias | 1.3 | Nuestros idiomas | Las lenguas originarias en la era de los datos. |
| 07-habitacion-china | 2.1 | IA fuerte o general | La habitación china: seguir reglas no es entender. |
| 08-es-un-gato | 2.2 | La IA conexionista | Reglas contra ejemplos: ¿es un gato? |
| 20-ia-generativa | 2.3 | De reconocer a crear | La IA generativa: de clasificar a crear. |
| 21-riesgos-generativa | 2.3 | Las promesas y los riesgos | ¿Real o falso? Los deepfakes. |
| 22-mito-realidad | 2.4 | (inicio de la sección) | La sombra es más grande que la máquina. |
| 02-portada-cap2 | Portada Cap. II | (página de portada) | — |
| 09-neurona-biologica | 10.1 | La célula que inspiró todo | La neurona: dendritas, soma y axón. |
| 25-salgo-a-correr | 10.2 | Ejemplo resuelto: ¿salgo a correr? | Tres entradas, tres pesos, una decisión. |
| 10-tizon-papa | 10.4 | Fase 7. Desplegar | La red, en el celular del agricultor. |
| 27-seguridad-informatica | 17.2 | Seguridad informática | Una red que vigila los accesos sospechosos. |
| 11-sala-servidores | 17.2 | Operación de servidores y centros de datos | Detectar el pico antes de la caída. |
| 28-inscripciones | 17.2 | Caso guiado: inscripciones | La alarma que se enciende antes de que el sistema caiga. |

## Estado
Las imágenes de las secciones de Marcos ya están colocadas en `typst/capitulo-1.typ` y `typst/capitulo-2-marcos.typ`.
Subir la carpeta `imagenes/` al proyecto de Typst, junto a `main.typ`.

## Cómo insertarlas en Typst
Subir la imagen al proyecto (botón «Upload») y escribir:
```typst
#figure(image("imagenes/12-sueno-antiguo.jpg", width: 100%), caption: [Talos y los autómatas: el sueño de máquinas que piensan es milenario.])
```
Portada (sin pie): `#page(margin: 0pt)[#image("imagenes/01-portada-cap1.jpg", width: 100%, height: 100%, fit: "cover")]`

## Para imprimir
Las imágenes originales miden ~1400 px de ancho. Se escalaron a 2400 px (Lanczos) para que no se vean pixeladas a 20 cm de ancho.
Si la imprenta pide 300 ppp reales a página completa, regenerar las portadas en mayor resolución.
