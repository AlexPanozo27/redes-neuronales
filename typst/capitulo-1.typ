// ===================================================================
// CAPÍTULO I: El Mundo de los Datos y la Inteligencia Artificial
// Secciones 1 y 2. Redacción: Marcos Alexander Panozo Patty (versión ampliada)
//
// DÓNDE PEGARLO EN main.typ:
//   Después de la regla  #show heading.where(level: 2): ...
//   y antes de  == 8.3 Primer vistazo a TensorFlow y PyTorch
//
// Todo va dentro de #[ ... ], así que los estilos y funciones de este
// capítulo (cap1-...) no afectan al resto del libro.
// Los QR van incrustados (SVG dentro del código); no hace falta subir archivos.
// Cada QR abre un laboratorio en alexpanozo27.github.io/redes-neuronales/c1/...
// ===================================================================

#[
  #set text(font: "Linux Biolinum", size: 11pt, fill: rgb("#1A202C"), lang: "es")
  #set par(justify: true, leading: 0.7em)
  #show table: set par(justify: false)

  // Títulos de sección (1., 2.)
  #show heading.where(level: 1): it => [
    #v(1.2em)
    #text(font: "Linux Biolinum", size: 20pt, weight: "bold", fill: rgb("#0A2540"))[#it.body]
    #v(0.2em)
    #line(length: 100%, stroke: 2pt + rgb("#1D4ED8"))
    #v(0.6em)
  ]
  // Subtítulos dentro de cada sección
  #show heading.where(level: 3): it => [
    #v(0.6em)
    #text(font: "Linux Biolinum", size: 12pt, weight: "bold", fill: rgb("#1D4ED8"))[#it.body]
    #v(0.1em)
  ]

  #let cap1-portada() = page(header: none, footer: none)[
    #align(center + horizon)[
      #text(font: "Linux Biolinum", size: 12pt, tracking: 3pt, weight: "bold", fill: rgb("#4A5568"))[CAPÍTULO I]
      #v(1em)
      #text(font: "Linux Biolinum", size: 30pt, weight: "bold", fill: rgb("#0A2540"))[El Mundo de los Datos \ y la Inteligencia Artificial]
      #v(1.5em)
      #line(length: 20%, stroke: 2pt + rgb("#1D4ED8"))
      #v(2em)
      #image("imagenes/01-portada-cap1.jpg", height: 45%)
    ]
  ]

  #let cap1-recuadro(titulo, cuerpo) = block(
    width: 100%, inset: 10pt, radius: 4pt, breakable: false,
    fill: rgb("#EEF3FB"), stroke: (left: 3pt + rgb("#1D4ED8")),
  )[
    #text(weight: "bold", fill: rgb("#0A2540"))[#titulo]
    #v(2pt)
    #cuerpo
  ]

  // QR de los laboratorios interactivos (alexpanozo27.github.io/redes-neuronales)
  #let cap1-qr(archivo, direccion, descripcion) = align(center)[
    #block(breakable: false, width: 100%, inset: 8pt, radius: 4pt, stroke: 0.5pt + rgb("#CBD5E0"), fill: rgb("#F4F7FC"))[
      #image(archivo, format: "svg", width: 4.2cm)
      #v(-0.2em)
      #text(size: 8pt, weight: "bold", fill: rgb("#1D4ED8"), tracking: 1pt)[ESCANEA Y EXPERIMENTA]
      #v(-0.4em)
      #text(size: 9pt, fill: rgb("#1A202C"))[#descripcion]
      #v(-0.4em)
      #text(size: 7.5pt, fill: rgb("#4A5568"), font: "DejaVu Sans Mono", hyphenate: false)[#direccion]
    ]
  ]

  #let cap1-mito(m, r) = block(
    width: 100%, inset: 9pt, radius: 4pt, breakable: false,
    stroke: 0.5pt + rgb("#CBD5E0"),
  )[
    #text(fill: rgb("#B03A2E"), weight: "bold")[Mito:] #m \
    #text(fill: rgb("#1E7D4F"), weight: "bold")[Realidad:] #r
  ]

  #let cap1-tabla(..celdas) = block(width: 100%, breakable: false, above: 1em, below: 1em)[
    #set text(size: 10pt)
    #table(
      fill: (x, y) => if y == 0 { rgb("#0A2540") } else if calc.odd(y) { rgb("#F4F7FC") },
      ..celdas,
    )
  ]

  #let cap1-capas = block(width: 100%, above: 1.6em, below: 1.6em, breakable: false)[#align(center)[
    #set text(size: 10pt)
    #let capa(t, n) = block(width: 100% - n * 12%, inset: 7pt, radius: 3pt, above: 0pt, below: 5pt,
      fill: rgb("#1D4ED8").transparentize(85% - n * 15%))[*#t*]
    #capa("Inteligencia Artificial", 0)
    #capa("Aprendizaje Automático", 1)
    #capa("Redes Neuronales", 2)
    #capa("Aprendizaje Profundo", 3)
    #capa("IA Generativa", 4)
  ]]

  #cap1-portada()

  #columns(2, gutter: 1.5em)[
    Cada vez que tu teléfono reconoce tu rostro, que una aplicación te sugiere la siguiente canción o que un traductor convierte una frase del inglés al español, hay detrás una idea que tiene más de setenta años: la idea de que una máquina puede hacer cosas que, si las hiciera una persona, diríamos que requieren inteligencia.

    Este capítulo cuenta de dónde salió esa idea, qué caminos tomó y qué significa realmente la palabra «inteligencia» cuando la usamos para hablar de computadoras. No hace falta saber programar ni matemáticas avanzadas para seguirlo: cada concepto se explica desde cero, con ejemplos de la vida diaria, y cuando aparezca algún número será solo para que veas con tus propios ojos cómo funciona una idea.

    #cap1-recuadro("En este capítulo aprenderás")[
      - De dónde viene la idea de una máquina que piensa y quiénes la hicieron posible.
      - Cuáles fueron los grandes momentos, éxitos y fracasos de la inteligencia artificial.
      - Qué está pasando con la IA en Bolivia y en América Latina.
      - La diferencia entre IA débil y fuerte, y entre IA simbólica y conexionista.
      - Qué es la IA generativa y cómo «escribe» un programa como ChatGPT.
      - A separar los mitos de la realidad cuando escuches hablar de IA.
    ]

    === Antes de empezar: ¿qué entendemos por «inteligencia»?

    Si le preguntamos a diez personas qué es la inteligencia, probablemente obtendremos diez respuestas distintas: resolver problemas, aprender cosas nuevas, adaptarse a situaciones desconocidas, entender lo que otros dicen, tener creatividad. Todas tienen algo de razón.

    En la inteligencia artificial se suele usar una definición práctica: un sistema es «inteligente» cuando es capaz de *percibir* lo que ocurre a su alrededor (por ejemplo, leer un texto o ver una imagen), *procesar* esa información y *actuar* para lograr un objetivo (responder, clasificar, recomendar, mover un brazo robótico), idealmente *mejorando con la experiencia*.

    Con esa idea, podemos dar una primera definición que usaremos en todo el libro:

    #cap1-recuadro("Definición")[
      La *Inteligencia Artificial (IA)* es el área de la informática que estudia y construye sistemas capaces de realizar tareas que, si las hiciera un ser humano, diríamos que requieren inteligencia: reconocer imágenes o voces, entender y producir lenguaje, tomar decisiones, planificar y aprender a partir de la experiencia.
    ]

    Fíjate en un detalle importante: la definición habla de *tareas*, no de *mentes*. Una calculadora multiplica mejor que cualquier persona y nadie dice que «piensa». La IA trata de ampliar ese tipo de capacidades a tareas mucho más difíciles, como entender una frase o reconocer un rostro. Si una máquina que hace eso «piensa» de verdad es otra pregunta, mucho más profunda, que veremos en la sección 2.1.
  ]

  #figure(image("imagenes/29-que-es-inteligencia.jpg", width: 85%), caption: [¿Qué es, en realidad, ser inteligente?])

  = 1. Los orígenes de una idea

  == 1.1 Nacimiento de la Inteligencia Artificial

  #columns(2, gutter: 1.5em)[
    === Un sueño muy antiguo

    Mucho antes de que existieran las computadoras, las personas ya imaginaban máquinas capaces de pensar. En la mitología griega, el dios herrero Hefesto fabricaba sirvientes de metal que se movían solos, y el gigante de bronce Talos vigilaba la isla de Creta. Durante siglos, artesanos de distintas culturas construyeron _autómatas_: muñecos mecánicos que escribían, tocaban instrumentos o parecían jugar ajedrez. Eran mecanismos de relojería muy ingeniosos, pero no decidían nada por sí mismos: repetían siempre los mismos movimientos.

    #figure(image("imagenes/12-sueno-antiguo.jpg", width: 100%), caption: [El sueño de máquinas que piensan es milenario: de Talos a los autómatas.])

    El salto importante no vino de los mecanismos, sino de una pregunta filosófica: *¿se puede reducir el razonamiento a reglas?*

    En el siglo XIII, el filósofo mallorquín Ramon Llull diseñó un sistema de discos de papel giratorios, cada uno con conceptos escritos en el borde. Al girarlos se formaban combinaciones de ideas, y Llull creía que así podía llegarse a verdades nuevas de forma casi mecánica. En el siglo XVII, el matemático alemán Gottfried Leibniz fue más lejos: soñaba con un «lenguaje universal» del pensamiento y un «cálculo del razonamiento» tan preciso que, ante un desacuerdo, dos personas pudieran sentarse frente a frente y decir simplemente: «calculemos».

    Todos ellos compartían una intuición: si el razonamiento sigue reglas, quizá esas reglas puedan escribirse y ejecutarse sin necesidad de un cerebro humano. Esa intuición es la semilla de la inteligencia artificial.

    === Las piezas que hicieron falta

    Para que ese sueño se volviera técnica hicieron falta tres piezas, que llegaron a lo largo de casi cien años.

    #figure(image("imagenes/13-logica-booleana.jpg", width: 100%), caption: [De la lógica de Boole a los chips de hoy.])

    *Primera pieza: la lógica convertida en matemática.* En 1854, el matemático inglés George Boole publicó _Las leyes del pensamiento_, donde mostró que las ideas de «verdadero» y «falso» pueden manejarse con operaciones tan simples como la suma y la multiplicación. Por ejemplo, la frase «llueve Y hace frío» solo es verdadera si las dos partes son verdaderas; la frase «llueve O hace frío» es verdadera si al menos una lo es. Boole representó lo verdadero con un 1 y lo falso con un 0, y con eso convirtió el razonamiento en cálculo.

    Esta «lógica booleana» parece un juego de papel, pero hoy está en cada chip de cada teléfono y computadora del mundo: todos los circuitos electrónicos trabajan con unos y ceros combinados mediante operaciones Y, O y NO.

    *Segunda pieza: la máquina programable.* A mediados del siglo XIX, el inventor británico Charles Babbage diseñó una «máquina analítica»: una calculadora mecánica gigante que podía recibir instrucciones en tarjetas perforadas, guardar números en una memoria y decidir qué hacer según los resultados. Nunca llegó a construirse por completo, pero tenía las partes esenciales de una computadora moderna.

    La matemática Ada Lovelace estudió esa máquina y escribió para ella un procedimiento para calcular ciertos números, considerado hoy el primer programa de computadora de la historia. Lovelace intuyó además que una máquina así podría manipular no solo números, sino cualquier símbolo, como notas musicales. Y se hizo la gran pregunta de este libro: advirtió que la máquina solo podría hacer «lo que sepamos ordenarle», es decir, que no originaría nada por sí misma. Esa objeción, que un siglo después Alan Turing llamaría «la objeción de Lady Lovelace», sigue discutiéndose hoy cada vez que una IA produce algo que parece creativo.

    *Tercera pieza: una teoría de lo que significa calcular.* En 1936, el joven matemático británico Alan Turing se preguntó qué tareas pueden resolverse siguiendo instrucciones paso a paso. Para responder, imaginó una máquina muy sencilla: una cinta infinita dividida en casillas, un cabezal que puede leer y escribir un símbolo en cada casilla, y una tabla de reglas que dice qué hacer según lo que lee («si ves un 1, escribe 0 y muévete a la derecha»).

    Lo asombroso es que Turing demostró que esa máquina tan simple puede realizar *cualquier* cálculo que pueda describirse como una receta de pasos. A esta idea se la llama hoy *máquina de Turing*, y es el modelo teórico de todas las computadoras: tu teléfono, por muy moderno que sea, no puede calcular nada que una máquina de Turing no pueda calcular; solo lo hace muchísimo más rápido.

    #cap1-recuadro("Dato curioso")[
      Durante la Segunda Guerra Mundial, Turing trabajó en Bletchley Park (Inglaterra) descifrando los mensajes secretos que el ejército alemán cifraba con la máquina Enigma. Las máquinas que ayudó a diseñar para ese trabajo fueron una de las primeras demostraciones de que una máquina podía realizar a gran velocidad una tarea «intelectual» que a las personas les tomaba semanas.
    ]

    === La pregunta de Turing

    En 1950, Turing publicó un artículo titulado «Computing Machinery and Intelligence» («Maquinaria computacional e inteligencia») que comienza con una frase directa: «Propongo considerar la pregunta: ¿pueden pensar las máquinas?».

    #figure(image("imagenes/03-turing.jpg", width: 100%), caption: [¿Persona o máquina? El juego de la imitación.])

    Turing sabía que la palabra «pensar» es muy difícil de definir: cada persona la entiende a su manera y la discusión podía no terminar nunca. Así que propuso cambiar la pregunta por un experimento concreto, que él llamó el _juego de la imitación_ y que hoy conocemos como *test de Turing*.

    El juego funciona así:

    + Hay tres participantes: un *juez* humano, una *persona* y una *máquina*.
    + El juez no puede ver a los otros dos; solo se comunica con ellos escribiendo mensajes, para que la voz o el aspecto no delaten a nadie.
    + El juez hace todas las preguntas que quiera a ambos durante un tiempo.
    + Al final, el juez debe decir cuál de los dos es la máquina.

    Si el juez se equivoca tan seguido como si eligiera al azar, decimos que la máquina *pasó la prueba*. Turing argumentaba: si no podemos distinguir a la máquina de una persona por su conversación, ¿con qué derecho diríamos que la persona piensa y la máquina no?

    Una conversación de ese juego podría verse así:

    #block(inset: (left: 16pt))[
      _Juez:_ ¿Cuánto es 34 957 más 70 764? \
      _Participante A:_ (tras una pausa de varios segundos) 105 721. \
      _Juez:_ ¿Qué sentiste el día de tu graduación? \
      _Participante A:_ Nervios, sobre todo. Y mucho calor con esa toga.
    ]

    ¿Es A una persona o una máquina? La pausa antes de sumar y la respuesta emotiva parecen humanas… pero una máquina programada para imitar a una persona podría fingir ambas cosas. Ahí está la dificultad del juego.

    El test de Turing tiene muchos críticos. Algunos dicen que mide la capacidad de *engañar* más que la de pensar; otros, que una máquina podría imitar la conversación sin entender nada (veremos este argumento en la sección 2.1). Pero su mérito fue enorme: convirtió una discusión filosófica interminable en un objetivo que los ingenieros podían intentar alcanzar y medir. En ese mismo artículo, Turing también sugirió que, en lugar de programar una mente adulta, quizá sería mejor construir una «mente de niño» y *enseñarle*: una idea que anticipa el aprendizaje automático actual.

    === La primera neurona artificial

    Casi al mismo tiempo nació la otra gran rama de esta historia, la que más nos interesa en este libro. Para entenderla, pensemos primero en cómo funciona, de forma muy simplificada, una neurona de nuestro cerebro.

    Una neurona biológica recibe señales eléctricas de muchas otras neuronas a través de unas ramificaciones llamadas _dendritas_. Esas señales se acumulan en el cuerpo de la neurona. Si la suma supera cierto nivel, la neurona «se dispara» y envía su propia señal a otras neuronas a través de su _axón_. Si no lo supera, se queda en silencio. Es, en esencia, una decisión de «sí» o «no».

    En 1943, el neurofisiólogo Warren McCulloch y el lógico Walter Pitts propusieron imitar esa idea con matemáticas. Su *neurona artificial* funciona así:

    + Recibe varias *entradas*, cada una con valor 0 (apagada) o 1 (encendida).
    + Suma esas entradas.
    + Compara la suma con un número fijo llamado *umbral*.
    + Si la suma es igual o mayor que el umbral, la neurona produce un 1 (se activa); si no, produce un 0.

    Veamos un ejemplo. Queremos una neurona que solo se active cuando *dos* condiciones se cumplen a la vez, por ejemplo «hay luz verde» Y «no viene ningún auto»: solo entonces cruzamos la calle. Le damos dos entradas y un umbral de 2:

    #cap1-tabla(
      columns: (1fr, 1fr, 1fr, 1fr),
      inset: 6pt,
      align: center,
      stroke: 0.5pt + gray,
      table.header(text(fill: white)[*Entrada 1 (luz verde)*], text(fill: white)[*Entrada 2 (calle libre)*], text(fill: white)[*Suma*], text(fill: white)[*Salida (umbral 2)*]),
      [0], [0], [0], [0: no cruzar],
      [0], [1], [1], [0: no cruzar],
      [1], [0], [1], [0: no cruzar],
      [1], [1], [2], [1: cruzar],
    )

    La neurona acaba de realizar la operación lógica «Y» de Boole. Si cambiamos el umbral a 1, se activará cuando *al menos una* entrada esté encendida: habremos construido la operación «O».

    McCulloch y Pitts demostraron que, conectando muchas de estas neuronas simples, se puede realizar cualquier operación lógica, y por lo tanto cualquier cálculo. Por primera vez, el cerebro y la computadora se describían con el mismo lenguaje. Pero a su neurona le faltaba algo fundamental: *no aprendía*. Alguien tenía que fijar a mano el umbral y las conexiones. Cómo hacer que una neurona aprenda sola es justamente la historia del perceptrón, que veremos en la sección 1.2, y de todo el Capítulo II.

    === Dartmouth, 1956: la IA recibe su nombre

    A mediados de los años 50 ya existían las primeras computadoras electrónicas, enormes máquinas que ocupaban habitaciones enteras. Un grupo de jóvenes investigadores pensó que había llegado el momento de usarlas para algo más ambicioso que calcular.

    #figure(image("imagenes/14-dartmouth-1956.jpg", width: 100%), caption: [El verano en que la IA recibió su nombre.])

    En 1955, John McCarthy, Marvin Minsky, Nathaniel Rochester y Claude Shannon redactaron una propuesta para organizar un taller de verano en el Dartmouth College, en Estados Unidos. En ella afirmaban que «cada aspecto del aprendizaje o cualquier otra característica de la inteligencia puede, en principio, describirse con tanta precisión que se puede construir una máquina que lo simule». Proponían estudiar cómo hacer que las máquinas usen el lenguaje, formen conceptos, resuelvan problemas «hasta ahora reservados a los humanos» y se mejoren a sí mismas.

    En ese documento apareció por primera vez la expresión *inteligencia artificial*, elegida por McCarthy. Por eso se considera a 1956, el año en que se realizó el taller, el año de nacimiento oficial de la disciplina, y a McCarthy, el padre de su nombre. Los organizadores eran tan optimistas que creían que un grupo de científicos podría lograr «un avance significativo» en esos problemas en un solo verano. Hoy sabemos que les llevaría décadas.

    En aquella reunión, Allen Newell, Herbert Simon y Cliff Shaw presentaron el _Logic Theorist_ («Teórico Lógico»), un programa capaz de demostrar teoremas de lógica matemática tomados del célebre libro _Principia Mathematica_. Para una de esas demostraciones, el programa encontró un camino más corto y elegante que el de los propios autores del libro. Fue una de las primeras pruebas de que una computadora podía hacer algo más que aritmética: podía *razonar* con símbolos.

    #cap1-recuadro("Para recordar")[
      - La IA nació oficialmente en 1956, en la conferencia de Dartmouth, donde John McCarthy le dio su nombre.
      - Se apoya en tres piezas previas: la lógica de Boole, la idea de máquina programable de Babbage y Lovelace, y la teoría del cálculo de Turing.
      - Turing propuso en 1950 una prueba práctica para decidir si una máquina «piensa».
      - McCulloch y Pitts crearon en 1943 la primera neurona artificial, abuela de todas las redes neuronales.
    ]

    #cap1-qr(bytes(```svg <svg xmlns="http://www.w3.org/2000/svg" width="450" height="450" class="segno" xmlns:c2pa="http://c2pa.org/manifest"><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTpiNjRiMzkxMi05MTI5LTRjOGQtYjQ2My02NTg2NzRjODAwOTEAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaIsFeX4MXVC9Xyyjm75C0S8AAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDpkYmJiMzFjMi01MWUwLTRiNDktYmUyZC1iYzY5MzJmMmVkNzZscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNotxoFQLxHBgmF5p08hcq72QAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFggzVJUbFu23xb6pewxiEusDxLEtDhtxF4lgZm8DFWB63akZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaAwHGpslmTD9egBmUKriLNIAAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRNAAAAAAAAAAAAAAAAAGRoYXNoWCCs78Heq3mHvlrjO/6PIp2mqQj/Z/RBdZwroVQR9aabqWRuYW1lbmp1bWJmIG1hbmlmZXN0amV4Y2x1c2lvbnOBomVzdGFydBi1Zmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOmI2NGIzOTEyLTkxMjktNGM4ZC1iNDYzLTY1ODY3NGM4MDA5MS9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOjE0MzAxYmI3LTNmNTktNGI1YS04OGVlLTUxMDdiOTA1N2E3NXJjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCDNUlRsW7bfFvql7DGIS6wPEsS0OG3EXiWBmbwMVYHrdqJjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFgg39HHtKM1k1o/yaP/GuclubxEjBsXkEjemwSAvad2cqmiY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFggvfXI53JdAzPz/+oS8ZDueU8HOIy6+eKPqHMkGWLE6st0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQGqDYhbwSxrVdy0KZTikf09QeOQDUSAoaCAEXJx2uuiiZkHzX28gftz7c9isUpnb73/dOrjICp9fqNNYXNaEXEg=</c2pa:manifest></metadata><path transform="scale(10)" class="qrline" stroke="#0a2540" d="M4 4.5h7m2 0h1m5 0h1m1 0h1m2 0h1m2 0h1m1 0h1m2 0h1m1 0h7m-37 1h1m5 0h1m1 0h6m3 0h3m3 0h1m4 0h1m1 0h1m5 0h1m-37 1h1m1 0h3m1 0h1m1 0h1m1 0h1m2 0h1m1 0h2m2 0h1m2 0h6m2 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m2 0h2m1 0h4m1 0h1m1 0h1m2 0h6m2 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m5 0h1m1 0h2m4 0h1m1 0h1m1 0h1m1 0h2m2 0h1m1 0h3m1 0h1m-37 1h1m5 0h1m2 0h2m1 0h1m1 0h2m4 0h3m2 0h2m3 0h1m5 0h1m-37 1h7m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h7m-28 1h1m5 0h1m1 0h1m9 0h2m-28 1h3m1 0h2m5 0h2m1 0h2m1 0h5m3 0h3m5 0h2m-36 1h1m1 0h1m1 0h1m3 0h3m2 0h5m2 0h1m2 0h1m1 0h2m1 0h2m-29 1h1m1 0h7m1 0h2m1 0h2m2 0h1m2 0h5m3 0h1m1 0h1m1 0h1m1 0h1m-35 1h1m8 0h3m3 0h1m1 0h2m4 0h4m3 0h1m1 0h4m-37 1h1m2 0h1m1 0h2m2 0h2m1 0h1m1 0h4m1 0h1m2 0h1m2 0h2m2 0h2m1 0h1m1 0h2m-36 1h1m2 0h2m2 0h6m2 0h1m3 0h2m3 0h4m2 0h3m1 0h3m-36 1h1m1 0h1m1 0h2m2 0h1m1 0h2m1 0h2m2 0h1m3 0h1m1 0h2m8 0h2m-35 1h2m1 0h1m2 0h1m1 0h5m1 0h1m3 0h1m1 0h2m3 0h1m4 0h1m-32 1h1m1 0h2m2 0h1m6 0h1m1 0h1m1 0h1m2 0h2m1 0h1m1 0h1m3 0h1m1 0h1m1 0h2m1 0h1m-37 1h1m3 0h1m3 0h3m5 0h2m4 0h3m1 0h2m1 0h3m1 0h1m2 0h1m-36 1h6m5 0h2m3 0h1m3 0h1m3 0h3m1 0h4m1 0h3m-37 1h3m1 0h1m2 0h1m3 0h2m2 0h1m2 0h1m1 0h1m3 0h1m1 0h4m1 0h1m1 0h1m2 0h1m-37 1h2m1 0h4m2 0h1m2 0h5m1 0h4m1 0h2m1 0h4m2 0h2m2 0h1m-36 1h1m5 0h1m2 0h1m3 0h3m1 0h1m1 0h1m2 0h1m7 0h1m2 0h1m-34 1h1m1 0h2m1 0h2m1 0h3m1 0h2m2 0h8m4 0h1m2 0h3m-35 1h3m1 0h1m2 0h2m2 0h2m4 0h1m1 0h2m1 0h1m1 0h6m3 0h2m-35 1h1m3 0h1m1 0h3m3 0h1m2 0h2m1 0h1m1 0h1m1 0h1m2 0h2m3 0h1m1 0h1m1 0h2m-35 1h1m2 0h2m1 0h1m1 0h1m2 0h1m1 0h1m2 0h1m2 0h2m2 0h1m2 0h6m2 0h2m-36 1h1m1 0h4m1 0h1m2 0h1m1 0h5m2 0h2m3 0h1m6 0h2m1 0h1m-36 1h1m1 0h2m6 0h1m1 0h3m2 0h1m3 0h1m2 0h1m1 0h1m1 0h2m1 0h3m1 0h2m-34 1h7m3 0h3m3 0h4m2 0h1m1 0h6m1 0h3m-29 1h4m2 0h1m2 0h1m1 0h1m1 0h5m1 0h2m3 0h3m1 0h1m-37 1h7m3 0h3m2 0h2m2 0h1m2 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h2m1 0h2m-37 1h1m5 0h1m1 0h1m1 0h2m1 0h1m3 0h2m1 0h1m1 0h3m1 0h3m3 0h2m-34 1h1m1 0h3m1 0h1m3 0h4m2 0h1m5 0h2m2 0h1m1 0h6m-34 1h1m1 0h3m1 0h1m1 0h1m3 0h3m1 0h1m4 0h1m1 0h1m6 0h1m1 0h4m-36 1h1m1 0h3m1 0h1m1 0h1m1 0h1m4 0h1m1 0h2m1 0h1m2 0h1m3 0h1m2 0h3m1 0h2m-36 1h1m5 0h1m1 0h2m1 0h3m2 0h1m1 0h2m3 0h1m1 0h2m2 0h1m1 0h4m-35 1h7m2 0h4m9 0h1m2 0h3m1 0h1m3 0h4"/></svg>```.text), "alexpanozo27.github.io/redes-neuronales/c1/neurona")[Laboratorio 1.1: construye la neurona de McCulloch y Pitts, cambia las entradas y el umbral y observa cuándo se activa.]
  ]

  == 1.2 Hitos que marcaron la Inteligencia Artificial

  #columns(2, gutter: 1.5em)[
    La historia de la IA no es una línea recta hacia arriba. Es más bien una montaña rusa de entusiasmo y desilusión. Hubo épocas de grandes promesas y mucho dinero, seguidas de períodos en que los resultados no llegaban, los gobiernos y las empresas retiraban su apoyo y casi nadie quería oír hablar del tema. Los propios investigadores llamaron a esos períodos *inviernos de la IA*.

    Entender esta montaña rusa es útil por dos razones. Primero, porque explica por qué las redes neuronales, que hoy dominan, estuvieron casi olvidadas durante años. Y segundo, porque nos enseña a tomar con calma las promesas exageradas, que se repiten en cada época.

    #cap1-tabla(
      columns: (auto, 1fr),
      inset: 6pt,
      stroke: 0.5pt + gray,
      table.header(text(fill: white)[*Período*], text(fill: white)[*Qué pasaba*]),
      [1943-1956], [Nacimiento: primeras ideas y nombre de la disciplina],
      [1956-1974], [Optimismo: primeros programas sorprendentes],
      [1974-1980], [Primer invierno: promesas incumplidas, recortes de dinero],
      [1980-1987], [Auge de los sistemas expertos en la industria],
      [1987-1993], [Segundo invierno: caída de los sistemas expertos],
      [1993-2011], [Avance silencioso: aprendizaje automático, triunfos en juegos],
      [2012-2017], [Revolución del aprendizaje profundo],
      [2017-hoy], [Era de los modelos de lenguaje y la IA generativa],
    )

    === Los años del optimismo (1956-1974)

    Tras Dartmouth, los primeros resultados fueron tan llamativos que muchos creyeron que una máquina tan inteligente como un humano llegaría en una o dos décadas. Herbert Simon llegó a predecir en 1965 que en veinte años las máquinas podrían hacer «cualquier trabajo que pueda hacer un hombre».

    #figure(image("imagenes/15-perceptron-1958.jpg", width: 100%), caption: [El perceptrón: la primera red que aprende.])

    *1958, el perceptrón: la primera red que aprende.* El psicólogo estadounidense Frank Rosenblatt tomó la neurona de McCulloch y Pitts y le añadió lo que le faltaba: la capacidad de aprender. Su idea fue dar a cada conexión un *peso*, es decir, un número que indica cuánta importancia tiene esa entrada. Una entrada con peso alto influye mucho en la decisión; una con peso bajo, poco.

    ¿Cómo aprende el perceptrón? Con un procedimiento parecido a como aprendemos de nuestros errores:

    + Se le muestra un ejemplo, por ejemplo una imagen, junto con la respuesta correcta («es un círculo»).
    + El perceptrón da su respuesta usando sus pesos actuales.
    + Si acierta, no se cambia nada.
    + Si se equivoca, se ajustan un poco los pesos en la dirección que lo habría hecho acertar.
    + Se repite con muchos ejemplos hasta que deja de equivocarse.

    Imagina que estás aprendiendo a decidir si llevar paraguas mirando dos señales: si el cielo está nublado y si el pronóstico anuncia lluvia. Al principio les das la misma importancia. Un día el cielo está nublado, no llevas paraguas y no llueve: bien. Otro día el pronóstico anuncia lluvia, no le haces caso y te mojas: a partir de ahí le das *más peso* al pronóstico. Eso, en esencia, es lo que hace el perceptrón con sus pesos.

    Rosenblatt construyó incluso una versión física, el _Mark I Perceptron_, con una «retina» de 400 sensores de luz conectados a cables y potenciómetros que se ajustaban con motores. La prensa de la época lo presentó como el embrión de una computadora que algún día podría caminar, hablar y ser consciente de sí misma: un primer ejemplo de expectativas exageradas.

    *1966, ELIZA: la ilusión de ser comprendido.* Joseph Weizenbaum, en el MIT, creó un programa que conversaba por escrito imitando a una psicoterapeuta. Su truco era sencillo: buscaba palabras clave en lo que escribía el usuario y respondía con frases predefinidas o reformulando lo que acababa de leer. Por ejemplo:

    #block(inset: (left: 16pt))[
      _Usuario:_ Estoy triste porque mi madre no me escucha. \
      _ELIZA:_ Háblame más de tu familia. \
      _Usuario:_ Siento que nadie me entiende. \
      _ELIZA:_ ¿Por qué crees que nadie te entiende?
    ]

    ELIZA no entendía absolutamente nada: la palabra «madre» activaba la respuesta sobre la familia y la frase «siento que…» se transformaba en pregunta. Aun así, muchas personas sintieron que el programa las comprendía y hasta pidieron conversar con él a solas. A este fenómeno, que consiste en atribuir comprensión humana a una máquina que solo sigue patrones, se le llama hoy *efecto ELIZA*, y es muy útil recordarlo cuando conversamos con los asistentes actuales.

    *1969, el primer golpe a las redes neuronales.* Marvin Minsky y Seymour Papert publicaron el libro _Perceptrons_, donde analizaron con rigor matemático lo que un perceptrón de una sola capa puede y no puede hacer. Su ejemplo más famoso es el llamado «o exclusivo» (XOR): una regla que da 1 cuando *exactamente una* de dos entradas está encendida.

    #cap1-tabla(
      columns: (1fr, 1fr, 1fr),
      inset: 6pt,
      align: center,
      stroke: 0.5pt + gray,
      table.header(text(fill: white)[*Entrada 1*], text(fill: white)[*Entrada 2*], text(fill: white)[*XOR (una sola encendida)*]),
      [0], [0], [0],
      [0], [1], [1],
      [1], [0], [1],
      [1], [1], [0],
    )

    Un ejemplo cotidiano es el interruptor de escalera: la luz cambia si mueves uno *u* otro interruptor, pero no si mueves los dos. Un perceptrón simple solo puede separar los casos con una línea recta, y no existe ninguna línea recta que separe los «1» de los «0» de esta tabla. La solución era usar *varias capas* de neuronas, pero en ese momento nadie sabía cómo entrenarlas. El libro desanimó la investigación en redes neuronales durante más de una década.

    === Primer invierno (1974-1980)

    Las promesas no se cumplieron. Los programas que funcionaban bien en ejemplos pequeños de laboratorio fracasaban ante problemas reales, que tienen millones de posibilidades. Las computadoras eran lentas y la memoria escasísima. Un ejemplo famoso fue la traducción automática: en plena Guerra Fría, Estados Unidos invirtió mucho dinero en traducir textos del ruso al inglés, pero los resultados eran tan pobres que en 1966 un informe oficial (el informe ALPAC) recomendó dejar de financiarla.

    #figure(image("imagenes/04-inviernos-ia.jpg", width: 100%), caption: [Los inviernos de la IA: el frío antes del brote.])

    En 1973, el informe Lighthill, encargado por el gobierno británico, concluyó que la IA no había cumplido sus grandes objetivos. El financiamiento se redujo drásticamente en Reino Unido y en Estados Unidos, y la IA entró en su primer invierno.

    === El auge de los sistemas expertos (1980-1987)

    La IA regresó con un enfoque más modesto y práctico: en lugar de imitar toda la inteligencia humana, capturar el conocimiento de un especialista en un área muy concreta. Así nacieron los *sistemas expertos*.

    Un sistema experto tiene dos partes principales:

    - Una *base de conocimiento*: cientos o miles de reglas escritas con ayuda de expertos humanos, del tipo «SI ocurre esto, ENTONCES concluye aquello».
    - Un *motor de inferencia*: el programa que encadena esas reglas para llegar a una conclusión a partir de los datos de un caso.

    Por ejemplo, un pequeño sistema experto para diagnosticar por qué un auto no arranca podría tener estas reglas:

    #block(inset: (left: 16pt))[
      Regla 1: SI el motor no gira Y las luces no encienden, ENTONCES la batería está descargada. \
      Regla 2: SI el motor gira Y no arranca Y el indicador de combustible marca cero, ENTONCES falta combustible. \
      Regla 3: SI la batería está descargada, ENTONCES recomendar cargar o cambiar la batería.
    ]

    Si el usuario responde que el motor no gira y las luces no encienden, el motor de inferencia aplica la regla 1, concluye que la batería está descargada, y con esa conclusión aplica la regla 3 para dar la recomendación.

    Algunos sistemas expertos fueron muy exitosos. MYCIN, desarrollado en la Universidad de Stanford en los años 70, recomendaba antibióticos para infecciones de la sangre con un acierto comparable al de especialistas. XCON ayudaba a la empresa Digital Equipment Corporation a configurar pedidos de computadoras y le ahorraba millones de dólares al año. Las empresas crearon departamentos de IA y Japón lanzó un ambicioso proyecto nacional de «computadoras de quinta generación».

    Mientras tanto, las redes neuronales volvían discretamente. En 1982, John Hopfield mostró un tipo de red capaz de funcionar como memoria, y en 1986, David Rumelhart, Geoffrey Hinton y Ronald Williams popularizaron el algoritmo de *retropropagación* (_backpropagation_). Este algoritmo resolvía el problema que había dejado Minsky y Papert: permitía entrenar redes de *varias capas*, calculando cuánta culpa tiene cada conexión en el error final y corrigiéndolas desde la salida hacia atrás. Con varias capas, el problema del XOR se resuelve sin dificultad. La retropropagación es el corazón del entrenamiento de las redes neuronales y la estudiaremos en detalle en la sección 13.

    === Segundo invierno (1987-1993)

    Los sistemas expertos resultaron caros de construir y de mantener: cada regla había que escribirla y actualizarla a mano. Además eran frágiles: ante una situación que no estaba prevista en sus reglas, fallaban de forma absurda, y no podían aprender por sí mismos. Hacia 1987 colapsó el mercado de las computadoras especializadas para IA, y llegó un segundo período de desconfianza.

    Sin embargo, en silencio, la investigación siguió avanzando. En 1989, Yann LeCun entrenó con retropropagación una red neuronal capaz de leer dígitos escritos a mano en los códigos postales de las cartas. Años después, una versión mejorada de esa red, llamada LeNet, se usó en Estados Unidos para leer automáticamente los montos de millones de cheques bancarios. Muchas aplicaciones exitosas de esta época ni siquiera se llamaban «inteligencia artificial», porque el nombre se había desprestigiado.

    === Máquinas que vencen a campeones (1997-2016)

    A partir de los años 90, la IA dejó de intentar imitar la mente humana en general y se concentró en problemas concretos, medibles, donde podía demostrar resultados. Los juegos fueron el escaparate perfecto.

    #figure(image("imagenes/17-maquinas-campeones.jpg", width: 100%), caption: [Ajedrez y Go: los juegos como escaparate de la IA.])

    - *1997, Deep Blue.* La computadora de IBM derrotó al campeón mundial de ajedrez Garry Kasparov en una partida a seis juegos. Deep Blue no «entendía» el ajedrez como un humano: evaluaba alrededor de doscientos millones de posiciones por segundo usando reglas diseñadas por expertos. Lo veremos en detalle en la sección 3.1.
    - *2011, Watson.* Otro sistema de IBM ganó el concurso televisivo de preguntas _Jeopardy!_ frente a sus mejores campeones humanos, lo que exigía entender preguntas formuladas con juegos de palabras (sección 3.2).
    - *2016, AlphaGo.* El programa de la empresa DeepMind venció 4 a 1 a Lee Sedol, uno de los mejores jugadores del mundo de Go, un juego de tablero oriental con más posiciones posibles que átomos en el universo observable. Era imposible ganar revisando todas las jugadas, como hacía Deep Blue. AlphaGo usó redes neuronales que aprendieron, primero de partidas humanas y luego jugando millones de partidas contra sí mismo, a «intuir» qué jugadas eran prometedoras. En la segunda partida hizo una jugada, la famosa «jugada 37», que los comentaristas creyeron un error y que resultó brillante.

    La diferencia entre Deep Blue y AlphaGo resume el cambio de época: el primero ganaba gracias al conocimiento que los humanos le escribieron; el segundo, gracias a lo que *aprendió* de los datos.

    === La revolución del aprendizaje profundo (2012-2017)

    En 2012 ocurrió el cambio que explica casi todo lo que vemos hoy. Existía una competencia anual llamada ImageNet, donde los programas debían reconocer a qué categoría (perro, auto, volcán, taza…) pertenecían más de un millón de fotografías divididas en mil categorías. Los mejores métodos de entonces se equivocaban en una de cada cuatro imágenes aproximadamente.

    #figure(image("imagenes/18-imagenet-2012.jpg", width: 100%), caption: [Millones de fotos para aprender a ver.])

    Ese año, una red neuronal profunda llamada *AlexNet*, creada por Alex Krizhevsky, Ilya Sutskever y Geoffrey Hinton, redujo el error a cerca de una de cada seis. La diferencia con el segundo lugar fue tan grande que, en pocos años, prácticamente todos los investigadores de visión por computadora se pasaron a las redes neuronales.

    ¿Por qué funcionó en 2012 lo que no había funcionado en 1986? La idea de fondo era casi la misma; lo que cambió fue que por fin coincidieron tres ingredientes:

    + *Muchos datos:* internet, las cámaras digitales y los teléfonos habían producido millones de imágenes y textos, y proyectos como ImageNet los habían organizado y etiquetado.
    + *Mucha potencia de cálculo:* las tarjetas gráficas (GPU), creadas para videojuegos, resultaron ideales para hacer miles de multiplicaciones al mismo tiempo, que es justo lo que necesita una red neuronal. Un entrenamiento que en una computadora normal tardaba meses podía hacerse en días.
    + *Mejores algoritmos:* nuevas técnicas, como otras funciones de activación y métodos para evitar que la red «memorice» en vez de aprender, permitieron entrenar redes con muchas capas.

    A las redes neuronales con muchas capas se las llama *redes profundas*, y al hecho de entrenarlas, *aprendizaje profundo* (_deep learning_). La palabra «profundo» no significa que entiendan profundamente las cosas: se refiere simplemente a que tienen muchas capas, una detrás de otra.

    En los años siguientes, el aprendizaje profundo superó récords en reconocimiento de voz, traducción automática y diagnóstico por imágenes. En 2018, Yoshua Bengio, Geoffrey Hinton y Yann LeCun recibieron el Premio Turing, considerado el «Nobel de la informática», por haber mantenido viva y desarrollado esta línea de investigación incluso cuando casi nadie creía en ella.

    === La era de los modelos de lenguaje (2017 en adelante)

    - *2017, el Transformer.* Un equipo de Google publicó el artículo «Attention Is All You Need» («La atención es todo lo que necesitas»), que presentó una nueva arquitectura de red neuronal, el _Transformer_. Su idea clave, llamada _atención_, permite que la red, al procesar cada palabra de un texto, «mire» a todas las demás palabras y decida cuáles son importantes para entenderla. En la frase «el perro no cruzó la calle porque estaba cansado», la atención ayuda a la red a relacionar «estaba cansado» con «el perro» y no con «la calle». El Transformer es la base de casi todos los modelos de lenguaje actuales: la «T» de GPT significa precisamente _Transformer_.
    - *2020, AlphaFold 2.* DeepMind resolvió con enorme precisión el problema de predecir la forma tridimensional de las proteínas a partir de su composición, un desafío abierto de la biología durante cincuenta años. Conocer esa forma es clave para entender enfermedades y diseñar medicamentos.
    - *Noviembre de 2022, ChatGPT.* La empresa OpenAI abrió al público un asistente conversacional que en pocas semanas alcanzó a millones de usuarios. Los modelos de lenguaje existían desde antes, pero por primera vez cualquiera podía conversar con uno sin saber nada de tecnología. La IA dejó de ser algo que ocurría «detrás» de las aplicaciones y se volvió algo con lo que todos podíamos interactuar.
    - *2024, los Premios Nobel.* El Nobel de Física fue para John Hopfield y Geoffrey Hinton por sus descubrimientos fundamentales sobre redes neuronales artificiales, y el de Química se otorgó en parte a Demis Hassabis y John Jumper por AlphaFold. La IA pasó a ser reconocida como una herramienta central de la ciencia.

    #cap1-recuadro("Para recordar")[
      - La historia de la IA alterna épocas de entusiasmo y «inviernos» de desilusión.
      - El perceptrón (1958) fue la primera red que aprendía; sus límites (1969) frenaron las redes neuronales hasta que la retropropagación (1986) permitió entrenar redes de varias capas.
      - Los sistemas expertos de los años 80 funcionaban con reglas escritas a mano; eran útiles pero frágiles.
      - El gran salto de 2012 llegó cuando las redes neuronales por fin tuvieron suficientes datos y potencia de cálculo.
      - Desde 2017, el Transformer hizo posibles los grandes modelos de lenguaje como ChatGPT.
    ]

    #cap1-qr(bytes(```svg <svg xmlns="http://www.w3.org/2000/svg" width="490" height="490" class="segno" xmlns:c2pa="http://c2pa.org/manifest"><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTpmMWQyMTU0Ni0wODVhLTRjMjAtODM0Zi1hZTI3MDA0YTQ1MDAAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaEci8tx/f/gv2YeYcUdmKeQAAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDo1ODQ0ODg2YS05NTYwLTRjOTMtYmE0Ny1jYzFlMjdkMzdlYWVscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNorU6UD+WvHNRJhPqehmMzEgAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFgg2gnLaTAx1532OA1ktYFh2Nco+GMuW/4uLw4MuWTPbn2kZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaML+Jj3KVZXxCPMKynWaetAAAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRNAAAAAAAAAAAAAAAAAGRoYXNoWCCE/bSs2QVQ/ZfFhaCq13zW/jvs5a7a7kzOOaSEU0VH3GRuYW1lbmp1bWJmIG1hbmlmZXN0amV4Y2x1c2lvbnOBomVzdGFydBi1Zmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOmYxZDIxNTQ2LTA4NWEtNGMyMC04MzRmLWFlMjcwMDRhNDUwMC9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOjdjMDQ5ZGM1LWNlMTEtNDc0MS1hYTdkLWU4OTRmM2EzMDg2YXJjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCDaCctpMDHXnfY4DWS1gWHY1yj4Yy5b/i4vDgy5ZM9ufaJjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFggi7OSrOduCt4K42z845T6TURPDE2gyj5TSxrj7ATxcgyiY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFggqRLD96lGdHJuVpUNki94KXjSgA+HOMRcYV5YzW4SdCd0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQGNEvilZBJKA1/MZ0/CvCAoU6evE9Z6dNop4RVKsWs11gHmkWzjaggNZMXbojISlW1wPzrqSzPtoDeltYswpPMA=</c2pa:manifest></metadata><path transform="scale(10)" class="qrline" stroke="#0a2540" d="M4 4.5h7m1 0h1m2 0h2m1 0h4m1 0h2m3 0h1m4 0h1m4 0h7m-41 1h1m5 0h1m1 0h1m2 0h2m3 0h2m1 0h1m1 0h2m1 0h3m1 0h1m1 0h1m1 0h1m1 0h1m5 0h1m-41 1h1m1 0h3m1 0h1m5 0h2m1 0h2m1 0h3m1 0h1m2 0h1m2 0h1m3 0h1m1 0h1m1 0h3m1 0h1m-41 1h1m1 0h3m1 0h1m2 0h1m1 0h1m1 0h1m1 0h2m1 0h1m2 0h4m2 0h2m1 0h1m1 0h1m1 0h1m1 0h3m1 0h1m-41 1h1m1 0h3m1 0h1m2 0h2m2 0h1m2 0h1m1 0h2m8 0h1m2 0h1m2 0h1m1 0h3m1 0h1m-41 1h1m5 0h1m6 0h3m2 0h1m2 0h1m8 0h1m3 0h1m5 0h1m-41 1h7m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h7m-32 1h6m2 0h1m2 0h3m3 0h2m3 0h1m-31 1h1m4 0h4m1 0h1m3 0h2m1 0h1m1 0h2m3 0h3m1 0h1m3 0h1m5 0h2m-41 1h1m3 0h1m2 0h1m1 0h1m2 0h3m3 0h1m3 0h3m1 0h2m1 0h3m3 0h2m2 0h1m-37 1h2m1 0h2m3 0h4m1 0h1m2 0h1m3 0h1m2 0h2m1 0h1m2 0h1m1 0h2m-36 1h2m3 0h1m2 0h5m2 0h2m1 0h1m1 0h1m2 0h2m1 0h1m3 0h3m1 0h2m1 0h1m-38 1h7m2 0h2m1 0h1m2 0h1m2 0h3m1 0h1m1 0h1m2 0h1m4 0h3m4 0h2m-38 1h1m5 0h3m1 0h2m2 0h2m1 0h1m1 0h1m7 0h1m1 0h1m1 0h4m2 0h1m-40 1h2m1 0h3m1 0h2m2 0h1m1 0h1m1 0h3m2 0h1m1 0h2m2 0h5m1 0h1m1 0h4m-35 1h1m3 0h1m2 0h2m1 0h1m1 0h1m1 0h2m1 0h1m1 0h1m2 0h1m1 0h1m2 0h1m1 0h1m4 0h1m-37 1h2m1 0h3m3 0h1m3 0h2m1 0h1m3 0h6m1 0h3m1 0h1m1 0h1m2 0h1m1 0h1m-41 1h1m1 0h2m4 0h1m4 0h2m2 0h1m2 0h2m1 0h1m3 0h1m1 0h9m1 0h2m-39 1h2m2 0h1m1 0h1m1 0h4m3 0h2m3 0h2m1 0h3m3 0h2m1 0h3m1 0h3m-41 1h1m1 0h1m1 0h2m2 0h1m1 0h3m2 0h2m1 0h1m4 0h2m1 0h1m2 0h2m1 0h1m3 0h2m2 0h1m-41 1h1m1 0h1m3 0h1m2 0h4m3 0h1m2 0h1m1 0h2m1 0h1m2 0h2m2 0h1m5 0h3m-39 1h2m1 0h1m3 0h1m2 0h1m2 0h1m1 0h2m1 0h1m2 0h4m1 0h1m1 0h3m3 0h4m-39 1h1m4 0h2m1 0h3m1 0h2m2 0h4m1 0h2m2 0h4m3 0h1m1 0h2m-35 1h1m1 0h1m3 0h2m2 0h1m4 0h1m3 0h1m1 0h3m2 0h2m1 0h1m1 0h1m1 0h2m1 0h1m2 0h1m-39 1h1m1 0h8m3 0h3m1 0h1m2 0h3m6 0h2m1 0h2m-35 1h1m2 0h1m2 0h2m1 0h1m1 0h1m1 0h1m2 0h3m1 0h3m3 0h5m2 0h4m1 0h2m-40 1h2m1 0h1m1 0h3m1 0h2m2 0h2m1 0h2m1 0h3m1 0h1m1 0h2m2 0h1m1 0h1m1 0h1m-34 1h1m5 0h1m1 0h1m1 0h1m1 0h3m1 0h1m1 0h1m3 0h2m1 0h1m1 0h1m2 0h1m1 0h1m2 0h5m-41 1h1m1 0h3m1 0h2m1 0h1m1 0h2m1 0h4m1 0h2m1 0h2m1 0h2m2 0h1m1 0h1m1 0h1m3 0h2m-39 1h2m1 0h1m3 0h1m3 0h2m4 0h3m2 0h1m1 0h1m3 0h3m4 0h4m1 0h1m-41 1h3m3 0h1m2 0h4m2 0h1m2 0h1m1 0h2m1 0h1m1 0h1m2 0h1m2 0h3m3 0h1m2 0h1m-41 1h1m3 0h2m1 0h1m1 0h1m1 0h1m4 0h4m4 0h1m1 0h3m5 0h4m1 0h1m-40 1h1m1 0h5m1 0h3m2 0h3m3 0h1m1 0h1m2 0h3m1 0h2m2 0h5m1 0h1m1 0h1m-33 1h2m1 0h1m3 0h9m1 0h1m1 0h2m1 0h1m1 0h1m3 0h4m-40 1h7m1 0h1m2 0h4m1 0h1m2 0h1m4 0h5m1 0h3m1 0h1m1 0h2m1 0h1m-40 1h1m5 0h1m2 0h2m2 0h2m2 0h2m3 0h4m1 0h1m3 0h2m3 0h2m1 0h2m-41 1h1m1 0h3m1 0h1m3 0h2m1 0h6m1 0h4m1 0h1m1 0h10m-37 1h1m1 0h3m1 0h1m4 0h2m2 0h1m1 0h3m3 0h1m1 0h1m1 0h1m3 0h1m3 0h1m3 0h2m-41 1h1m1 0h3m1 0h1m3 0h1m1 0h1m2 0h1m4 0h1m4 0h4m4 0h4m1 0h2m-40 1h1m5 0h1m1 0h3m2 0h1m4 0h1m1 0h1m6 0h1m3 0h1m4 0h3m1 0h1m-41 1h7m5 0h2m5 0h1m1 0h1m3 0h2m1 0h2m1 0h1m1 0h1m1 0h2m1 0h1"/></svg>```.text), "alexpanozo27.github.io/redes-neuronales/c1/perceptron")[Laboratorio 1.2: entrena un perceptrón día a día con el ejemplo del paraguas y comprueba por qué no puede aprender el XOR.]
  ]

  == 1.3 La Inteligencia Artificial en Bolivia y Latinoamérica

  #columns(2, gutter: 1.5em)[
    Es fácil pensar que la IA es una historia que solo ocurre en Estados Unidos, Europa o China, en laboratorios de grandes empresas. Pero América Latina tiene su propio capítulo, con ideas pioneras, desafíos particulares y oportunidades que nos tocan de cerca. Además, la IA que usamos a diario en Bolivia, desde el traductor del teléfono hasta los filtros de las redes sociales, fue entrenada mayormente con datos de otros países, y eso tiene consecuencias que vale la pena entender.

    === Un pionero regional: el proyecto Cybersyn

    Entre 1971 y 1973, el gobierno de Chile impulsó junto al científico británico Stafford Beer el proyecto *Cybersyn*. Su objetivo era ayudar a gestionar las empresas estatales del país en tiempo real, algo muy ambicioso para una época en que Chile tenía apenas unas pocas computadoras.

    #figure(image("imagenes/19-cybersyn.jpg", width: 100%), caption: [La sala de operaciones de Cybersyn, Chile (1971-1973).])

    El sistema funcionaba así: cada día, las fábricas enviaban datos de producción, como cantidades producidas o ausencias de trabajadores, mediante máquinas de télex (una especie de máquina de escribir conectada a la red telefónica). Esos datos llegaban a una computadora central, donde un programa buscaba cambios inusuales y generaba alertas. Las decisiones se discutían en una «sala de operaciones» con un diseño futurista, sillas con botones y pantallas con gráficos.

    Cybersyn no era inteligencia artificial en el sentido actual, y quedó inconcluso tras el golpe de Estado de 1973. Pero fue uno de los primeros intentos en el mundo de usar datos en tiempo real y computadoras para apoyar decisiones a escala nacional, una idea que hoy está en el centro de la IA aplicada a la gestión.

    === Latinoamérica en el mapa de la IA

    Cuando un país quiere desarrollar la IA de forma ordenada, suele elaborar una *estrategia nacional de IA*: un documento que define objetivos, como formar especialistas, invertir en investigación, digitalizar el Estado o establecer reglas éticas. En la región, México fue de los primeros en dar pasos en este sentido en 2018; Argentina, Colombia y Uruguay presentaron sus planes alrededor de 2019 y 2020; y Brasil y Chile aprobaron los suyos en 2021.

    ¿Cómo saber qué tan preparado está cada país? Para eso existe el *Índice Latinoamericano de Inteligencia Artificial (ILIA)*, elaborado por el Centro Nacional de Inteligencia Artificial de Chile (CENIA) con el apoyo de la CEPAL. El índice evalúa a cada país en tres dimensiones:

    - *Factores habilitantes:* lo que se necesita antes de hacer IA, como conexión a internet, centros de datos, disponibilidad de datos y personas formadas.
    - *Investigación, desarrollo y adopción:* cuántas investigaciones se publican, cuántas empresas usan IA, cuánta innovación hay.
    - *Gobernanza:* si el país tiene estrategias, leyes y reglas para usar la IA de forma responsable.

    Sus ediciones muestran a Chile, Brasil y Uruguay como los países más avanzados de la región, mientras que otros países, entre ellos Bolivia, aparecen aún en etapas iniciales.

    La región también busca construir tecnología propia. Un ejemplo es *Latam-GPT*, un modelo de lenguaje abierto impulsado por CENIA junto a instituciones de varios países latinoamericanos. ¿Por qué hace falta? Los grandes modelos de lenguaje se entrenan principalmente con textos en inglés y sobre realidades de otros países. Por eso pueden saber mucho sobre la historia de Estados Unidos y muy poco sobre la Guerra del Chaco, o no entender bien expresiones propias de nuestro español. Un modelo entrenado con textos de la región busca reflejar mejor nuestra cultura, nuestra historia y nuestra forma de hablar.

    En el plano ético, en 2023 los países de la región firmaron la *Declaración de Santiago*, en el marco de una cumbre ministerial con la UNESCO, comprometiéndose a promover una IA ética, que respete los derechos humanos y esté centrada en las personas.

    === Bolivia: desafíos y oportunidades

    Bolivia aún no cuenta con una estrategia nacional de inteligencia artificial ni con una ley específica sobre el tema, y la inversión en investigación es baja comparada con la de los países líderes de la región. Sin embargo, el país sí ha dado pasos en gobierno digital, por ejemplo con la creación en 2015 de la Agencia de Gobierno Electrónico y Tecnologías de Información y Comunicación (AGETIC), encargada de impulsar la digitalización del Estado.

    #figure(image("imagenes/05-bolivia-latam.jpg", width: 100%), caption: [La IA también se piensa desde Bolivia.])

    Aunque a veces no lo notemos, la IA ya está presente en el día a día de los bolivianos:

    - En los *bancos*, los sistemas que detectan movimientos sospechosos en una tarjeta para prevenir fraudes.
    - En las *redes sociales*, los algoritmos que deciden qué publicaciones y videos aparecen primero.
    - En las *empresas*, los asistentes virtuales que responden mensajes de clientes a cualquier hora.
    - En el *transporte*, las aplicaciones que calculan rutas y estiman tiempos de llegada en el tráfico de La Paz, El Alto, Cochabamba o Santa Cruz.
    - En la *educación*, las herramientas de IA generativa que estudiantes y docentes ya usan para buscar información, practicar idiomas o programar.

    Las universidades bolivianas tienen un papel clave. Las carreras de Informática, Ingeniería de Sistemas y Estadística forman a quienes desarrollan proyectos de IA, y muchos trabajos de grado se enfocan en problemas locales. Algunos campos donde la IA puede aportar mucho al país son:

    - *Agricultura:* analizar imágenes satelitales o de drones para vigilar cultivos como la quinua o la soya, anticipar heladas y sequías en el altiplano o detectar plagas.
    - *Salud:* apoyar la lectura de radiografías y otros exámenes en zonas donde hay pocos especialistas.
    - *Medio ambiente:* detectar incendios forestales y deforestación en la Chiquitanía y la Amazonía a partir de imágenes satelitales.
    - *Recursos naturales:* optimizar procesos de minería y energía, y analizar datos geológicos.

    === Nuestros idiomas, un desafío y una oportunidad

    Hay un campo donde Bolivia tiene algo único que aportar: *sus idiomas*. La Constitución Política del Estado reconoce como oficiales, además del castellano, 36 idiomas de las naciones y pueblos indígena originario campesinos, entre ellos el aymara, el quechua y el guaraní, hablados por millones de personas.

    #figure(image("imagenes/06-lenguas-originarias.jpg", width: 100%), caption: [Las lenguas originarias en la era de los datos.])

    Como veremos a lo largo del libro, una IA aprende de los datos con que se la entrena. La mayoría de los modelos casi no conocen estas lenguas porque existen muy pocos textos digitales en ellas: pocos libros digitalizados, pocas páginas web, pocas grabaciones transcritas. A esto se le llama ser una *lengua de pocos recursos* para la IA, y no tiene nada que ver con la riqueza del idioma, sino con la cantidad de datos disponibles en formato digital.

    Hay avances. En 2022, Google Translate incorporó el aymara, el quechua y el guaraní. Desde 2021, la iniciativa académica AmericasNLP organiza competencias internacionales para mejorar la traducción automática de lenguas indígenas americanas, incluidas varias que se hablan en Bolivia. Pero queda muchísimo por hacer, y aquí el talento boliviano puede marcar la diferencia: recopilar textos y grabaciones, crear diccionarios digitales, etiquetar datos con hablantes nativos y entrenar modelos propios. Es una forma concreta en que la IA puede ayudar a preservar y fortalecer nuestra cultura.

    #cap1-recuadro("Para pensar")[
      La IA aprende de los datos que le damos. Si en esos datos no aparecen nuestros idiomas, nuestros paisajes ni nuestros problemas, la IA no los entenderá. Que Bolivia y Latinoamérica produzcan sus propios datos y modelos no es solo un tema tecnológico: es una cuestión de representación y de soberanía.
    ]

    #cap1-qr(bytes(```svg <svg xmlns="http://www.w3.org/2000/svg" width="450" height="450" class="segno" xmlns:c2pa="http://c2pa.org/manifest"><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTpmMWY0M2JkZi1kZWY2LTQ4NDEtYmJkNi1mNWFmNjg1NWVlMGEAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaPwkG+d2OvU46uphY2smtJsAAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDo3YWU1ZWMzNi1lYzFkLTQ4NzgtYmRhZC0xYTljNGFiNzUxOGVscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNoFI9hTvIapLCoitSj+wPIggAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFggbQnavLBL4CaADg/NQ+zA8OTmJyDkfjuXSKH3qprdP36kZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaIpzkw5sBZx6AB6gD55Lyw4AAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRNAAAAAAAAAAAAAAAAAGRoYXNoWCDpDNLRpyIUVLl/dE8iTJEznZ3Tz2EUHZHQiwRZjfQ/dWRuYW1lbmp1bWJmIG1hbmlmZXN0amV4Y2x1c2lvbnOBomVzdGFydBi1Zmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOmYxZjQzYmRmLWRlZjYtNDg0MS1iYmQ2LWY1YWY2ODU1ZWUwYS9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOmIyNTZmYTg1LWZmNmUtNDAxMS05NDRkLTliNzI5OTg4ODkyNHJjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCBtCdq8sEvgJoAOD81D7MDw5OYnIOR+O5dIofeqmt0/fqJjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFggRXKRF6C4thhDHBvgut1g6UEePEDE3VhC1wtlVUjHHHaiY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFgg1xc8TF0IPiSGnc1Tqdjchns5xzeE4gKhXmAg/fncgKh0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQC4Axj2J3XBY+1DZeVOJLAUNVFyR4ku00v/9CpHbPkTNlYmiwhdae2GQ8iwxDLzwmmIi7P3O/XBWLyI8TsHtzXg=</c2pa:manifest></metadata><path transform="scale(10)" class="qrline" stroke="#0a2540" d="M4 4.5h7m4 0h1m1 0h2m2 0h2m2 0h3m2 0h3m1 0h7m-37 1h1m5 0h1m2 0h4m6 0h2m4 0h1m2 0h1m1 0h1m5 0h1m-37 1h1m1 0h3m1 0h1m1 0h3m1 0h1m3 0h2m3 0h3m2 0h1m3 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m2 0h1m3 0h4m1 0h2m3 0h1m1 0h4m1 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m1 0h1m2 0h1m2 0h2m1 0h4m1 0h2m1 0h3m2 0h1m1 0h3m1 0h1m-37 1h1m5 0h1m1 0h2m3 0h1m1 0h2m1 0h1m2 0h1m2 0h2m2 0h1m1 0h1m5 0h1m-37 1h7m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h7m-27 1h1m2 0h2m1 0h2m2 0h3m3 0h1m-26 1h1m2 0h1m1 0h1m1 0h1m1 0h1m4 0h1m3 0h1m1 0h1m2 0h1m2 0h1m1 0h1m1 0h2m1 0h1m-35 1h1m3 0h1m2 0h1m2 0h1m3 0h1m1 0h2m1 0h1m1 0h1m1 0h1m2 0h4m1 0h3m-33 1h1m1 0h1m1 0h3m2 0h3m2 0h1m2 0h1m1 0h1m2 0h7m1 0h2m1 0h2m-34 1h1m2 0h1m1 0h1m1 0h2m1 0h2m2 0h3m2 0h1m1 0h2m1 0h2m1 0h1m4 0h1m1 0h1m-37 1h2m3 0h4m1 0h1m1 0h2m1 0h3m2 0h3m4 0h1m1 0h3m1 0h3m-35 1h1m1 0h1m1 0h1m2 0h1m1 0h1m2 0h1m1 0h1m1 0h2m1 0h1m2 0h1m2 0h2m1 0h1m2 0h1m1 0h1m-29 1h2m1 0h1m2 0h3m4 0h1m2 0h3m2 0h1m1 0h1m1 0h1m1 0h2m-35 1h3m1 0h1m2 0h1m1 0h1m3 0h1m1 0h2m2 0h1m1 0h1m1 0h2m1 0h1m1 0h4m2 0h3m-36 1h4m1 0h2m2 0h2m3 0h1m1 0h3m1 0h1m2 0h1m5 0h1m2 0h3m-34 1h1m4 0h5m2 0h1m2 0h1m5 0h1m3 0h3m1 0h4m-35 1h4m2 0h1m3 0h1m2 0h1m2 0h1m1 0h1m2 0h8m2 0h2m-33 1h2m1 0h1m3 0h6m1 0h1m1 0h1m1 0h7m4 0h1m1 0h2m1 0h1m1 0h1m-36 1h3m1 0h2m1 0h4m1 0h1m1 0h1m3 0h1m1 0h2m4 0h1m1 0h2m2 0h2m-33 1h2m4 0h3m2 0h1m2 0h1m1 0h2m1 0h1m1 0h1m2 0h2m4 0h3m-35 1h1m1 0h1m3 0h3m2 0h1m1 0h1m1 0h5m3 0h7m-30 1h1m1 0h4m2 0h2m2 0h2m1 0h1m4 0h5m3 0h1m2 0h1m2 0h2m-34 1h1m1 0h1m1 0h1m2 0h1m2 0h2m2 0h1m1 0h2m1 0h2m4 0h1m2 0h2m1 0h3m-36 1h1m3 0h1m4 0h1m1 0h1m1 0h4m1 0h4m1 0h1m1 0h4m3 0h1m-31 1h1m1 0h1m1 0h4m4 0h3m2 0h2m2 0h1m3 0h1m1 0h1m1 0h2m-31 1h4m5 0h1m1 0h3m2 0h1m2 0h3m2 0h1m3 0h5m-35 1h5m1 0h1m1 0h2m1 0h2m1 0h2m1 0h2m1 0h5m2 0h6m1 0h1m-27 1h1m2 0h2m3 0h1m1 0h4m1 0h1m1 0h4m3 0h2m-34 1h7m2 0h2m4 0h1m2 0h2m3 0h1m2 0h1m1 0h1m1 0h1m1 0h3m-35 1h1m5 0h1m4 0h1m1 0h4m4 0h1m1 0h2m3 0h1m3 0h1m1 0h1m-35 1h1m1 0h3m1 0h1m1 0h1m1 0h5m3 0h1m1 0h1m2 0h1m4 0h7m1 0h1m-37 1h1m1 0h3m1 0h1m2 0h3m3 0h2m2 0h2m2 0h1m1 0h3m2 0h2m2 0h2m-36 1h1m1 0h3m1 0h1m2 0h1m4 0h1m1 0h3m2 0h4m1 0h1m1 0h1m1 0h2m1 0h1m1 0h1m-36 1h1m5 0h1m1 0h1m6 0h4m2 0h1m2 0h1m1 0h2m4 0h1m1 0h2m-36 1h7m3 0h1m1 0h4m3 0h4m6 0h1m1 0h2m1 0h3"/></svg>```.text), "alexpanozo27.github.io/redes-neuronales/c1/lenguas")[Laboratorio 1.3: traduce frases al aymara, quechua o guaraní con un traductor automático y compáralas con la versión de un hablante.]
  ]

  #figure(image("imagenes/30-mirando-futuro.jpg", width: 85%), caption: [La historia de la IA también se escribe desde aquí.])

  #pagebreak(weak: true)
  = 2. Las caras de la Inteligencia Artificial

  #columns(2, gutter: 1.5em)[
    La expresión «inteligencia artificial» se usa para hablar de cosas muy distintas: del filtro de spam de tu correo, de un robot de película que tiene sentimientos y de un asistente que escribe poemas. Es como la palabra «vehículo», que sirve igual para una bicicleta que para un avión. Para no confundirnos, en esta sección vamos a mirar la IA desde cuatro ángulos:

    + *¿Qué tan inteligente es?* IA débil frente a IA fuerte.
    + *¿Cómo está construida?* IA simbólica frente a IA conexionista.
    + *¿Qué puede hacer de nuevo?* La IA generativa.
    + *¿Qué es cierto y qué no?* Mitos y realidades.
  ]

  == 2.1 Inteligencia Artificial débil vs Inteligencia Artificial fuerte

  #columns(2, gutter: 1.5em)[
    === IA débil o estrecha

    La *IA débil*, también llamada *IA estrecha*, es aquella diseñada para resolver una tarea concreta o un conjunto limitado de tareas. Puede hacerlo extraordinariamente bien, incluso mejor que cualquier humano, pero no sabe hacer nada fuera de su especialidad.

    Ejemplos:
    - Un programa que juega ajedrez a nivel de campeón mundial, pero no sabe jugar a las damas ni explicar por qué le gusta el ajedrez.
    - El reconocimiento facial que desbloquea tu teléfono, que no sabe reconocer a tu perro.
    - El sistema que te recomienda videos según lo que ya viste.
    - Un modelo que detecta neumonía en radiografías de tórax, pero no puede leer una radiografía de rodilla si no fue entrenado para ello.

    La palabra «débil» puede confundir: no significa que sea mala o poco potente. Significa que su inteligencia es *estrecha*, limitada a un campo. Una buena comparación es un especialista que sabe todo sobre un tema y nada sobre los demás, y que además no tiene ninguna conciencia de lo que sabe.

    *Toda la inteligencia artificial que existe hoy es IA débil.* Incluso los asistentes conversacionales más avanzados, que parecen saber de todo, son sistemas entrenados para una tarea específica: generar texto plausible a partir de lo que han visto. Su «especialidad» es muy amplia, porque el lenguaje abarca casi todos los temas, pero sigue siendo una especialidad. No tienen intenciones, deseos ni experiencias propias.

    === IA fuerte o general

    La *IA fuerte* es una idea distinta y, por ahora, hipotética. Se refiere a una máquina que no solo se comporte de forma inteligente, sino que realmente _entienda_ lo que hace, tenga una mente y, quizá, conciencia, igual que una persona.

    #figure(image("imagenes/07-habitacion-china.jpg", width: 100%), caption: [La habitación china: seguir reglas no es entender.])

    El término lo popularizó el filósofo estadounidense John Searle en 1980, con un famoso experimento mental llamado *la habitación china*. Vale la pena explicarlo paso a paso:

    + Imagina a una persona que no sabe ni una palabra de chino, encerrada en una habitación.
    + En la habitación hay un enorme manual, escrito en español, con reglas del tipo: «si recibes estos símbolos, devuelve estos otros símbolos».
    + Por una rendija, alguien desde afuera le pasa papeles con preguntas escritas en chino.
    + La persona busca los símbolos en el manual, copia los símbolos de respuesta que indica y los devuelve por la rendija.
    + El manual es tan bueno que las respuestas son perfectas. Desde afuera, cualquiera pensaría que dentro hay alguien que habla chino con fluidez.

    Pero la persona no entiende nada: solo manipula símbolos siguiendo reglas, sin saber qué significan. Searle argumentó que una computadora hace exactamente eso, porque un programa no es más que un manual de reglas para manipular símbolos. Por lo tanto, concluyó, ejecutar un programa no basta para *comprender*, por muy convincente que sea el resultado. Esto es una crítica directa al test de Turing: una máquina podría pasarlo sin entender nada.

    El argumento ha recibido muchas respuestas. Una de las más conocidas dice que quizá la persona no entiende chino, pero el *sistema completo* (persona más manual más habitación) sí lo entiende. El debate sigue abierto, y es más actual que nunca ahora que los modelos de lenguaje conversan con fluidez en decenas de idiomas.

    === IA general y superinteligencia

    Relacionado con la IA fuerte está el concepto de *Inteligencia Artificial General* (en inglés AGI, _Artificial General Intelligence_). Aquí el énfasis no está en si la máquina tiene conciencia, sino en su *versatilidad*: una AGI sería capaz de aprender y realizar cualquier tarea intelectual que pueda hacer una persona, pasando con flexibilidad de un problema a otro, como hacemos nosotros cuando aprendemos a cocinar, luego a manejar y luego un idioma nuevo, aprovechando lo que ya sabemos.

    Algunos van más lejos y hablan de una *superinteligencia*: un sistema que superaría a los humanos en prácticamente todas las áreas, desde la ciencia hasta la estrategia y la creatividad.

    Hoy existe un gran debate sobre si la AGI llegará, cuándo y cómo. Algunas empresas tecnológicas afirman que está cerca; muchos investigadores son más escépticos y señalan que los sistemas actuales todavía cometen errores que ninguna persona cometería, necesitan muchísimos más datos que un ser humano para aprender y no tienen experiencia directa del mundo físico. Lo importante para el lector es distinguir con claridad *lo que existe* de *lo que se especula*.
  ]

  #cap1-tabla(
    columns: (auto, 1fr, 1fr),
    inset: 7pt,
    stroke: 0.5pt + gray,
    table.header([], text(fill: white)[*IA débil (estrecha)*], text(fill: white)[*IA fuerte (general)*]),
    [*Alcance*], [Una tarea o un grupo limitado de tareas], [Cualquier tarea intelectual humana],
    [*Comprensión*], [Procesa patrones, no «entiende»], [Comprendería de verdad],
    [*Aprendizaje*], [Necesita reentrenarse para tareas nuevas], [Aprendería cosas nuevas por sí misma],
    [*¿Existe hoy?*], [Sí, está en todas partes], [No, es una meta o hipótesis],
    [*Ejemplos*], [Traductores, recomendadores, asistentes de voz, modelos de lenguaje], [Las máquinas de la ciencia ficción],
  )

  #columns(2, gutter: 1.5em)[
    #cap1-recuadro("Para recordar")[
      Toda la IA actual es IA débil: puede ser excelente en lo que fue entrenada, pero no comprende el mundo como una persona. La IA fuerte, una máquina que realmente comprenda y piense, y la IA general, capaz de cualquier tarea humana, siguen siendo preguntas abiertas de la ciencia y la filosofía.
    ]

    #cap1-qr(bytes(```svg <svg xmlns="http://www.w3.org/2000/svg" width="490" height="490" class="segno" xmlns:c2pa="http://c2pa.org/manifest"><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTowODMxZjg1Zi05MjQ3LTQ1MTMtYWM4MS05ZGI0NjMxMDI2OTkAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaM3nN3tzCS9rAqt7FnMnEnoAAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDo2NWQxMjY2Yy04MmRhLTRiMjYtODYwNC1mMGMwOGVhY2U2NzVscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNoEcPsvk8ZIicGJV0HDbOCgAAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFggYrwmgwDOOLy/vA5g0g3kdrwFhianH+syhCFDLes5s4GkZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaKZm5y3AkuyREaQrF700ktoAAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRNAAAAAAAAAAAAAAAAAGRoYXNoWCDkny6qjSvpk5N4yt9fLgo72cSsaDYZJGYBvh9oTg9iwGRuYW1lbmp1bWJmIG1hbmlmZXN0amV4Y2x1c2lvbnOBomVzdGFydBi1Zmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOjA4MzFmODVmLTkyNDctNDUxMy1hYzgxLTlkYjQ2MzEwMjY5OS9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOjhkMTA3OTM2LThhNDMtNDY2MC1iZjZlLTgxMDM4NDJhMzlkM3JjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCBivCaDAM44vL+8DmDSDeR2vAWGJqcf6zKEIUMt6zmzgaJjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFggvbd/BtFS81H9yh5kDulSlHuyDPC4Y9L2W5ugu+p7CZiiY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFggXXlbieMbaYkL7kPCtzbALp849naygZ9tus7n96wGSKd0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQM9HtVdptZ2NI34ghrCGtmV1lLI9AS1/8xv4xbBq+3geE2mZ8rSQzxaZX53hkG2/qB/BUz8K4yMvfRUcwIfDSVY=</c2pa:manifest></metadata><path transform="scale(10)" class="qrline" stroke="#0a2540" d="M4 4.5h7m1 0h3m5 0h1m4 0h1m3 0h1m2 0h2m1 0h2m1 0h7m-41 1h1m5 0h1m3 0h1m2 0h2m1 0h1m1 0h1m1 0h9m1 0h1m1 0h1m1 0h1m5 0h1m-41 1h1m1 0h3m1 0h1m5 0h3m1 0h2m1 0h1m1 0h3m1 0h1m2 0h1m3 0h1m1 0h1m1 0h3m1 0h1m-41 1h1m1 0h3m1 0h1m4 0h1m3 0h1m1 0h2m1 0h1m2 0h2m1 0h1m2 0h1m4 0h1m1 0h3m1 0h1m-41 1h1m1 0h3m1 0h1m1 0h1m5 0h1m1 0h2m1 0h1m1 0h2m5 0h1m1 0h2m2 0h1m1 0h3m1 0h1m-41 1h1m5 0h1m1 0h1m1 0h1m2 0h1m3 0h1m4 0h1m4 0h1m2 0h1m3 0h1m5 0h1m-41 1h7m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h7m-32 1h5m1 0h1m1 0h2m1 0h1m1 0h1m3 0h1m4 0h1m-31 1h7m3 0h1m2 0h2m2 0h1m1 0h2m2 0h4m1 0h1m5 0h2m3 0h1m-39 1h2m3 0h1m2 0h7m1 0h1m1 0h2m6 0h9m1 0h3m-41 1h3m2 0h4m3 0h4m4 0h1m2 0h1m2 0h2m1 0h1m2 0h1m1 0h2m-35 1h5m1 0h1m2 0h3m3 0h1m1 0h1m2 0h1m1 0h1m2 0h2m2 0h6m1 0h1m-35 1h1m1 0h2m1 0h2m1 0h10m2 0h5m1 0h1m1 0h1m1 0h1m1 0h1m1 0h3m-39 1h1m2 0h1m4 0h8m1 0h1m1 0h3m2 0h1m1 0h1m2 0h8m1 0h2m-41 1h3m1 0h3m1 0h1m4 0h1m3 0h1m2 0h1m1 0h3m2 0h1m1 0h2m2 0h1m1 0h4m-38 1h5m3 0h1m1 0h3m1 0h2m2 0h2m2 0h1m3 0h1m6 0h1m4 0h2m-41 1h1m1 0h2m1 0h3m3 0h1m2 0h1m1 0h1m1 0h1m1 0h1m1 0h2m1 0h3m1 0h3m1 0h1m1 0h1m2 0h1m1 0h1m-41 1h2m1 0h1m1 0h1m2 0h3m2 0h2m1 0h1m1 0h3m2 0h1m5 0h4m1 0h4m2 0h1m-40 1h1m1 0h10m5 0h1m2 0h1m5 0h3m6 0h2m1 0h1m-40 1h1m2 0h3m1 0h1m1 0h1m1 0h4m1 0h3m1 0h3m1 0h1m1 0h2m2 0h1m1 0h2m2 0h2m1 0h2m-41 1h1m5 0h1m5 0h1m1 0h3m2 0h1m3 0h2m2 0h3m1 0h1m5 0h3m-40 1h3m1 0h1m2 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h4m2 0h4m1 0h9m2 0h2m-39 1h2m2 0h1m3 0h1m1 0h1m1 0h1m1 0h1m1 0h2m1 0h1m3 0h4m3 0h1m1 0h2m1 0h2m-38 1h1m1 0h1m4 0h2m1 0h1m1 0h5m2 0h1m2 0h2m3 0h1m1 0h1m1 0h4m1 0h1m1 0h1m-40 1h1m1 0h3m1 0h2m7 0h2m1 0h1m2 0h1m2 0h3m1 0h2m8 0h1m-37 1h1m1 0h2m1 0h4m5 0h2m1 0h1m3 0h1m4 0h4m1 0h5m1 0h2m-39 1h1m1 0h4m2 0h1m3 0h1m1 0h7m1 0h1m1 0h2m2 0h1m1 0h1m1 0h1m-34 1h1m2 0h2m1 0h2m1 0h4m1 0h1m1 0h1m2 0h5m2 0h1m3 0h2m3 0h2m1 0h1m-39 1h7m1 0h1m2 0h1m1 0h1m2 0h1m4 0h2m1 0h2m2 0h1m1 0h1m5 0h2m-39 1h2m2 0h1m2 0h1m3 0h2m3 0h3m3 0h1m1 0h1m2 0h1m1 0h12m-41 1h1m3 0h1m1 0h4m2 0h1m3 0h1m1 0h2m2 0h1m4 0h3m2 0h4m2 0h1m-39 1h1m2 0h2m2 0h1m2 0h2m2 0h4m2 0h1m3 0h1m1 0h1m1 0h1m2 0h1m1 0h5m-38 1h1m1 0h5m2 0h4m4 0h1m1 0h2m1 0h1m1 0h3m1 0h2m2 0h5m1 0h1m1 0h1m-33 1h2m4 0h1m1 0h1m3 0h1m2 0h1m1 0h1m4 0h1m1 0h1m3 0h2m2 0h1m-41 1h7m1 0h6m3 0h2m2 0h2m1 0h5m1 0h3m1 0h1m1 0h2m1 0h1m-40 1h1m5 0h1m1 0h1m1 0h1m1 0h1m3 0h1m5 0h4m5 0h2m3 0h2m2 0h1m-41 1h1m1 0h3m1 0h1m1 0h3m6 0h2m2 0h2m3 0h2m1 0h2m1 0h7m1 0h1m-41 1h1m1 0h3m1 0h1m1 0h1m1 0h5m4 0h1m2 0h2m1 0h1m4 0h2m1 0h1m1 0h1m2 0h2m-40 1h1m1 0h3m1 0h1m1 0h1m1 0h1m1 0h4m4 0h1m1 0h1m2 0h4m4 0h5m-38 1h1m5 0h1m1 0h1m4 0h1m1 0h4m2 0h2m3 0h1m1 0h1m2 0h4m1 0h2m1 0h1m-40 1h7m3 0h1m2 0h1m2 0h4m5 0h2m1 0h2m1 0h1m1 0h1m1 0h2m1 0h1"/></svg>```.text), "alexpanozo27.github.io/redes-neuronales/c1/habitacion-china")[Laboratorio 2.1: entra a la habitación china y responde en chino con un manual de reglas, sin entender nada.]
  ]

  == 2.2 Inteligencia Artificial simbólica vs Inteligencia Artificial conexionista

  #columns(2, gutter: 1.5em)[
    Si la sección anterior respondía a la pregunta «¿qué tan inteligente es?», esta responde a «¿cómo está construida por dentro?». A lo largo de la historia hubo dos grandes formas de enfrentar el problema de hacer máquinas inteligentes, dos escuelas que durante décadas compitieron entre sí. Entender la diferencia es clave para este libro, porque las redes neuronales pertenecen a una de ellas.

    === La IA simbólica: enseñar con reglas

    La *IA simbólica* parte de una idea: pensar es manipular símbolos (palabras, conceptos, números) siguiendo reglas lógicas. Si queremos que una máquina sea inteligente, debemos escribirle el conocimiento de forma explícita: qué cosas existen, cómo se relacionan y qué reglas permiten sacar conclusiones.

    Imagina que quieres que una computadora reconozca a un gato. Con el enfoque simbólico escribirías reglas como:

    #block(inset: (left: 16pt))[
      SI tiene cuatro patas, Y tiene bigotes, Y tiene orejas puntiagudas, Y maúlla, ENTONCES es un gato.
    ]

    Este enfoque dominó la IA desde 1956 hasta finales de los años 80. A veces se le llama _GOFAI_ (del inglés _Good Old-Fashioned AI_, «la buena IA de toda la vida»). El _Logic Theorist_ y los sistemas expertos que vimos en las secciones 1.1 y 1.2 son sus ejemplos más conocidos. Hoy sigue presente en muchos lugares: en los programas que calculan impuestos, en los sistemas que planifican rutas o en los motores de reglas de los videojuegos.

    *Ventajas:*
    - Es *transparente*: podemos leer las reglas y saber exactamente por qué el sistema tomó una decisión. Esto es muy importante en áreas como la medicina o el derecho.
    - *No necesita muchos datos*: basta con el conocimiento de un experto.
    - Funciona muy bien en problemas con reglas claras, como la lógica, las matemáticas, la planificación o ciertos diagnósticos.

    *Desventajas:*
    - El mundo real está lleno de excepciones. ¿Y si el gato perdió una pata? ¿Y si está dormido y no maúlla? ¿Y si es una foto y no se le oye? ¿Cómo describes con reglas la diferencia entre un gato y un perro pequeño en una foto borrosa? Escribir todas las reglas es prácticamente imposible.
    - *No aprende*: cada conocimiento nuevo hay que escribirlo a mano.
    - Es *frágil*: ante una situación no prevista, falla.

    === La IA conexionista: aprender con ejemplos

    La *IA conexionista* toma el camino opuesto. En lugar de escribir reglas, construye una red de muchas unidades simples conectadas entre sí, inspiradas en las neuronas del cerebro, y le muestra miles de ejemplos. La red ajusta la fuerza de sus conexiones (sus *pesos*) hasta que aprende sola a distinguir lo que se le pide. Se llama «conexionista» porque el conocimiento no está escrito en ningún lugar concreto: está repartido en las *conexiones* de la red.

    #figure(image("imagenes/08-es-un-gato.jpg", width: 100%), caption: [Reglas contra ejemplos: ¿es un gato?])

    Siguiendo con el gato: no le decimos a la red qué es un bigote ni qué es una oreja. Le mostramos miles de fotos marcadas como «gato» o «no gato», y la red descubre por sí misma qué patrones las diferencian. Curiosamente, cuando los investigadores analizan redes ya entrenadas, encuentran que las primeras capas aprenden a detectar cosas simples, como bordes y manchas de color; las capas intermedias combinan esas piezas en formas, como ojos u orejas; y las últimas reconocen el objeto completo. Nadie se lo enseñó: lo descubrió a partir de los ejemplos.

    Es parecido a cómo aprende un niño. Nadie le da a un niño de dos años una definición de «gato»; ve muchos gatos, alguien le dice «mira, un gato», y con el tiempo aprende a reconocerlos, incluso razas que nunca había visto.

    Sus raíces son la neurona de McCulloch y Pitts (1943) y el perceptrón de Rosenblatt (1958). Tras décadas en segundo plano, este enfoque se impuso a partir de 2012 y hoy es la base del aprendizaje profundo y de todo lo que estudiaremos en el Capítulo II.

    *Ventajas:*
    - *Aprende de los datos*, sin que nadie tenga que escribir reglas.
    - Maneja muy bien información desordenada o imprecisa, como imágenes, sonido o lenguaje.
    - *Mejora con más ejemplos* y puede reconocer casos que nunca vio, si se parecen a los que aprendió.

    *Desventajas:*
    - Necesita *muchos datos* y mucha potencia de cálculo.
    - Suele funcionar como una *caja negra*: la red puede tener millones de pesos y es difícil explicar exactamente por qué tomó una decisión.
    - Puede aprender *atajos equivocados*. Si en todas las fotos de lobos usadas para entrenar hay nieve de fondo, la red puede aprender a reconocer «nieve» en vez de «lobo».
  ]

  #cap1-tabla(
    columns: (auto, 1fr, 1fr),
    inset: 7pt,
    stroke: 0.5pt + gray,
    table.header([], text(fill: white)[*IA simbólica*], text(fill: white)[*IA conexionista*]),
    [*Idea central*], [Pensar es seguir reglas lógicas], [Aprender es ajustar conexiones],
    [*Cómo adquiere conocimiento*], [Un experto lo escribe], [Lo extrae de ejemplos],
    [*Dónde está el conocimiento*], [En reglas legibles], [Repartido en los pesos de la red],
    [*Inspiración*], [La lógica y el razonamiento], [El cerebro y sus neuronas],
    [*Explicabilidad*], [Alta: se pueden leer las reglas], [Baja: «caja negra»],
    [*Ejemplos*], [Sistemas expertos, Deep Blue], [Redes neuronales, reconocimiento de imágenes, ChatGPT],
  )

  #columns(2, gutter: 1.5em)[
    === ¿Y si las combinamos?

    Hoy muchos investigadores piensan que el futuro no está en elegir un bando, sino en unir ambos. Las personas, de hecho, usamos las dos formas de pensar: reconocemos la cara de un amigo al instante, sin razonar (algo parecido a lo conexionista), y resolvemos un problema de matemáticas paso a paso, siguiendo reglas (algo parecido a lo simbólico).

    La *IA neuro-simbólica* busca combinar la capacidad de aprender de las redes neuronales con la capacidad de razonar y explicar de los sistemas simbólicos. AlphaGo es un buen ejemplo de esa combinación: unía redes neuronales, que «intuían» qué jugadas eran prometedoras, con un método de búsqueda clásico que exploraba las consecuencias de esas jugadas paso a paso. También los asistentes actuales combinan ambos mundos cuando, para responder, usan una calculadora o consultan una base de datos en lugar de «adivinar» la respuesta.

    #cap1-recuadro("Para recordar")[
      La IA simbólica le dice a la máquina _cómo_ pensar mediante reglas escritas por personas; la IA conexionista le muestra _ejemplos_ para que aprenda sola. Las redes neuronales, el tema de este libro, son la gran protagonista del enfoque conexionista.
    ]

    #cap1-qr(bytes(```svg <svg xmlns="http://www.w3.org/2000/svg" width="450" height="450" class="segno" xmlns:c2pa="http://c2pa.org/manifest"><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTo2NTVkNGZiMy1iYTI1LTQ2ZjktYmIwZC04ZDk4MzNlYjdlYmQAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaGwZ0x22103LKnNv5hkEBNkAAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDoyNjdjYTRlZi0wODZhLTQ0MGUtODg0Yy02YmFiYzdmOWNmMDlscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNoOOz6d3QTtqlxL4b8vix2mwAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFggpN7UR6K3fTwLp6LbGJn5WXyiZC2CSm7U+nzhn+Zcq/ekZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaD2X5O+O9Kp1uhrJ6Ar9/i0AAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRNAAAAAAAAAAAAAAAAAGRoYXNoWCCQryAGneD6F6vrjHckEGxssc6Kf2C2a2EPZT26Pea+sWRuYW1lbmp1bWJmIG1hbmlmZXN0amV4Y2x1c2lvbnOBomVzdGFydBi1Zmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOjY1NWQ0ZmIzLWJhMjUtNDZmOS1iYjBkLThkOTgzM2ViN2ViZC9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOmU0OWM2M2MzLWZjZDktNDJlNS04MDJmLWEyY2NiNzU5Nzk5MnJjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCCk3tRHord9PAunotsYmflZfKJkLYJKbtT6fOGf5lyr96JjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFgg2IPCKycc04olQ0zFRdsq3Z9ciBUFetqXkuIFSzouvOGiY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFggr4sdkozFm9aEvMoLM9Sxfk1ITKjMkpJq7Lm+ySAq4sR0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQF4MyInnxkDWjLbRRPm+jy1O4s0hpabqPHvt6TwNgJUky1quhHRlF5TjJa/tnQYOYjjGcPqMrPwRx5r3T2O9k+Q=</c2pa:manifest></metadata><path transform="scale(10)" class="qrline" stroke="#0a2540" d="M4 4.5h7m1 0h2m2 0h1m2 0h1m2 0h1m1 0h1m3 0h2m2 0h1m1 0h7m-37 1h1m5 0h1m3 0h2m1 0h3m1 0h3m1 0h1m2 0h1m1 0h3m1 0h1m5 0h1m-37 1h1m1 0h3m1 0h1m2 0h3m8 0h2m2 0h1m1 0h1m1 0h1m1 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m3 0h1m1 0h4m1 0h3m2 0h1m1 0h4m2 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m1 0h4m4 0h2m3 0h3m6 0h1m1 0h3m1 0h1m-37 1h1m5 0h1m1 0h1m5 0h1m1 0h1m1 0h3m3 0h1m2 0h2m1 0h1m5 0h1m-37 1h7m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h7m-26 1h4m1 0h1m1 0h1m1 0h2m1 0h2m1 0h1m1 0h1m-28 1h7m1 0h2m4 0h1m4 0h1m3 0h3m4 0h2m3 0h1m-36 1h2m1 0h1m3 0h3m2 0h1m2 0h2m2 0h1m2 0h1m1 0h2m1 0h2m-28 1h3m1 0h2m8 0h2m2 0h1m1 0h1m2 0h4m1 0h3m3 0h1m-36 1h1m1 0h2m2 0h1m1 0h1m1 0h1m1 0h4m4 0h2m3 0h1m1 0h1m1 0h1m4 0h1m-35 1h1m1 0h1m1 0h2m2 0h2m3 0h4m1 0h2m1 0h1m2 0h3m1 0h2m1 0h1m1 0h2m-34 1h1m1 0h2m4 0h1m7 0h1m1 0h1m2 0h1m1 0h1m3 0h1m1 0h1m1 0h2m-35 1h1m3 0h4m1 0h3m1 0h2m1 0h1m5 0h1m4 0h2m1 0h2m1 0h1m1 0h2m-36 1h2m5 0h1m1 0h1m1 0h2m1 0h1m1 0h1m1 0h2m5 0h1m4 0h1m-26 1h2m3 0h1m1 0h2m2 0h1m1 0h1m1 0h2m1 0h4m2 0h3m1 0h2m-35 1h1m1 0h3m1 0h2m2 0h3m1 0h1m1 0h1m1 0h3m2 0h3m1 0h2m4 0h1m-34 1h3m1 0h4m1 0h1m2 0h1m4 0h1m2 0h1m3 0h3m1 0h4m1 0h3m-36 1h1m1 0h1m4 0h4m2 0h1m2 0h3m1 0h1m1 0h1m4 0h1m1 0h3m3 0h1m-33 1h4m1 0h2m3 0h1m1 0h3m1 0h1m1 0h2m1 0h2m2 0h4m1 0h1m-35 1h4m3 0h1m2 0h1m3 0h3m1 0h1m1 0h1m2 0h1m7 0h1m2 0h1m-35 1h9m1 0h1m1 0h1m1 0h2m3 0h1m2 0h1m3 0h2m2 0h1m3 0h3m-36 1h1m1 0h1m4 0h4m2 0h2m1 0h2m1 0h2m7 0h3m4 0h1m-36 1h2m1 0h1m1 0h3m3 0h1m2 0h2m1 0h1m1 0h1m1 0h1m2 0h2m3 0h1m1 0h1m1 0h2m-36 1h1m2 0h2m2 0h2m2 0h1m1 0h2m3 0h1m4 0h1m4 0h1m2 0h1m1 0h1m-34 1h1m1 0h2m1 0h9m1 0h1m1 0h4m1 0h1m1 0h1m2 0h2m1 0h3m1 0h3m-37 1h1m1 0h2m6 0h1m1 0h1m4 0h1m3 0h1m2 0h1m1 0h1m1 0h2m1 0h3m1 0h2m-37 1h1m1 0h1m1 0h1m1 0h3m2 0h3m3 0h3m2 0h5m1 0h7m-27 1h1m2 0h3m1 0h4m2 0h1m1 0h1m4 0h1m3 0h1m-33 1h7m1 0h1m1 0h3m2 0h3m3 0h1m2 0h1m1 0h1m1 0h1m1 0h1m1 0h2m1 0h2m-37 1h1m5 0h1m1 0h1m1 0h1m1 0h4m2 0h5m5 0h1m3 0h1m2 0h2m-37 1h1m1 0h3m1 0h1m1 0h3m4 0h1m2 0h1m2 0h1m1 0h10m1 0h1m1 0h1m-37 1h1m1 0h3m1 0h1m1 0h1m4 0h2m1 0h1m1 0h1m1 0h5m5 0h1m1 0h4m-36 1h1m1 0h3m1 0h1m1 0h1m1 0h2m2 0h1m2 0h1m1 0h1m1 0h1m4 0h1m2 0h1m1 0h1m1 0h2m1 0h1m-37 1h1m5 0h1m1 0h1m2 0h1m3 0h1m1 0h7m2 0h5m1 0h1m3 0h1m-37 1h7m2 0h1m1 0h2m5 0h2m2 0h2m1 0h3m1 0h1m3 0h4"/></svg>```.text), "alexpanozo27.github.io/redes-neuronales/c1/gato")[Laboratorio 2.2: escribe reglas para reconocer un gato y compáralas con una neurona que aprende con ejemplos.]
  ]

  == 2.3 La era de la Inteligencia Artificial generativa

  #columns(2, gutter: 1.5em)[
    === De reconocer a crear

    Durante la mayor parte de su historia, la IA se dedicó a *reconocer y clasificar*: ¿esta foto tiene un gato?, ¿este correo es spam?, ¿esta transacción es fraude?, ¿esta radiografía muestra neumonía? A este tipo de IA se le llama _discriminativa_, porque aprende a distinguir (discriminar) entre categorías. Su respuesta es siempre una etiqueta o un número.

    #figure(image("imagenes/20-ia-generativa.jpg", width: 100%), caption: [De clasificar a crear.])

    La *IA generativa* da un paso más: en lugar de decir qué hay en una imagen, *crea* una imagen nueva; en lugar de clasificar un texto, *escribe* uno. Aprende los patrones de millones de ejemplos y luego produce contenido original que sigue esos patrones: texto, imágenes, música, voz, video o incluso código de programación.

    Una forma sencilla de verlo:

    - Una IA *discriminativa* es como un crítico de arte: mira un cuadro y te dice si es de Picasso o no.
    - Una IA *generativa* es como un aprendiz de pintor que estudió miles de cuadros de Picasso y ahora pinta uno nuevo «al estilo de» Picasso.

    === Cómo llegamos hasta aquí

    - *2013-2014, las primeras redes que imaginan.* Aparecieron los _autoencoders variacionales_ (VAE), redes que aprenden a comprimir una imagen en unos pocos números y a reconstruirla, y que pueden generar imágenes nuevas variando esos números. En 2014, Ian Goodfellow propuso las *redes generativas antagónicas* (GAN): dos redes neuronales que compiten entre sí. Una, la «falsificadora», genera imágenes; la otra, la «detective», intenta descubrir cuáles son falsas y cuáles reales. Cada vez que la detective atrapa una falsificación, la falsificadora aprende a hacerlas mejor; cada vez que la falsificadora engaña a la detective, la detective aprende a ser más atenta. Al competir, ambas mejoran, hasta que la falsificadora produce imágenes muy realistas. De aquí nacieron los primeros rostros fotográficos de personas que no existen.
    - *2017, el Transformer.* La arquitectura que vimos en la sección 1.2 permitió entrenar modelos de lenguaje enormes con cantidades gigantescas de texto.
    - *2018-2020, los modelos GPT.* OpenAI presentó sucesivas versiones de sus modelos GPT (_Generative Pre-trained Transformer_, «Transformer generativo preentrenado»). Con GPT-3, en 2020, se vio que un modelo suficientemente grande podía escribir ensayos, responder preguntas y traducir sin haber sido entrenado específicamente para cada una de esas tareas.
    - *2022, el año de la explosión.* Aparecieron generadores de imágenes a partir de texto como DALL·E 2, Midjourney y Stable Diffusion: escribías «un llama astronauta en el salar de Uyuni, estilo acuarela» y obtenías la imagen en segundos. Muchos de ellos usan *modelos de difusión*, que aprenden a partir de imágenes a las que se les va agregando «ruido» (puntitos aleatorios, como la estática de un televisor) hasta volverlas irreconocibles, y luego a hacer el camino inverso: partir de puro ruido y quitarlo paso a paso hasta que aparece una imagen nueva. A fin de año llegó ChatGPT. La IA generativa pasó de los laboratorios a los bolsillos de millones de personas.
    - *Desde 2023.* Se multiplicaron los modelos y asistentes (GPT-4, Gemini, Claude, Llama y muchos otros), capaces de trabajar con texto, imágenes y audio a la vez, y surgieron herramientas que generan video y música a partir de una descripción.

    === ¿Cómo «escribe» un modelo de lenguaje?

    Un modelo de lenguaje grande (en inglés LLM, _Large Language Model_) es una red neuronal enorme, con miles de millones de pesos, entrenada con una tarea en apariencia muy simple: *predecir la siguiente palabra* de un texto. (En realidad trabaja con fragmentos de palabras llamados _tokens_, pero para entender la idea podemos pensar en palabras.)

    Veamos cómo funciona paso a paso:

    *Paso 1: el entrenamiento.* Al modelo se le muestran enormes cantidades de texto: libros, artículos, páginas web. Se le tapa la siguiente palabra y se le pide que la adivine. Si se equivoca, se ajustan sus pesos para que la próxima vez acierte un poco más (con la retropropagación que vimos en la sección 1.2). Esto se repite miles de millones de veces. Para adivinar bien, el modelo tiene que aprender gramática, vocabulario, datos sobre el mundo y hasta formas de razonar, porque todo eso está presente en el lenguaje humano.

    *Paso 2: la predicción.* Cuando ya está entrenado, le damos el comienzo de un texto y el modelo calcula qué tan probable es cada palabra posible como continuación. Por ejemplo, ante la frase «El cielo de La Paz es muy…», podría calcular algo así (los números son ilustrativos):

    #cap1-tabla(
      columns: (1fr, 1fr),
      inset: 6pt,
      align: center,
      stroke: 0.5pt + gray,
      table.header(text(fill: white)[*Posible siguiente palabra*], text(fill: white)[*Probabilidad*]),
      [azul], [42 %],
      [despejado], [18 %],
      [bonito], [12 %],
      [limpio], [7 %],
      [otras palabras], [21 %],
    )

    *Paso 3: la elección.* El modelo elige una palabra, normalmente una de las más probables, aunque con algo de azar para que el texto no sea siempre igual. Este nivel de azar se controla con un ajuste llamado *temperatura*: con temperatura baja, el modelo elige casi siempre la palabra más probable y sus textos son predecibles; con temperatura alta, se arriesga con palabras menos probables y sus textos son más creativos, pero también más propensos a errores.

    *Paso 4: repetir.* La palabra elegida se agrega al texto («El cielo de La Paz es muy azul») y se vuelve al paso 2 para predecir la siguiente. Palabra a palabra se construyen frases, párrafos y textos completos.

    *Paso 5: el ajuste para conversar.* Un modelo que solo predice palabras no es todavía un buen asistente. Por eso, después del entrenamiento principal, se lo entrena con ejemplos de conversaciones y con la evaluación de personas que indican qué respuestas son útiles, correctas y seguras. Así aprende a seguir instrucciones, a responder preguntas y a negarse a ayudar con cosas dañinas.

    Conviene no olvidar lo esencial: el modelo genera lo que es _probable_ según los textos que vio, no necesariamente lo que es _verdadero_. Cuando no conoce la respuesta, puede «completar» con algo que suena convincente pero es falso.

    === Dónde encaja la IA generativa

    Como planteamos al inicio de este libro, mucha gente piensa que «inteligencia artificial» es sinónimo de ChatGPT. En realidad, la IA generativa es solo la capa más reciente y visible de una serie de ideas que se contienen unas a otras, como muñecas rusas:

    #cap1-capas

    - La *Inteligencia Artificial* es el campo completo: cualquier técnica para que una máquina realice tareas inteligentes, incluidas las reglas escritas a mano.
    - El *Aprendizaje Automático* (_machine learning_) es la parte de la IA en la que la máquina aprende a partir de datos en lugar de seguir reglas escritas por personas (lo veremos en la sección 6).
    - Las *Redes Neuronales* son una de las técnicas de aprendizaje automático, inspirada en el cerebro.
    - El *Aprendizaje Profundo* usa redes neuronales con muchas capas.
    - La *IA Generativa* usa aprendizaje profundo para crear contenido nuevo.

    Por lo tanto: toda IA generativa moderna es aprendizaje profundo; todo aprendizaje profundo usa redes neuronales; pero no toda IA es generativa, ni siquiera toda IA usa redes neuronales.

    === Las promesas y los riesgos

    La IA generativa ya ayuda a escribir, programar, diseñar, traducir, estudiar e investigar. Puede explicar un tema de diez maneras distintas hasta que lo entiendas, ayudarte a encontrar un error en tu código o crear ilustraciones para una presentación. Pero también trae desafíos nuevos:

    #figure(image("imagenes/21-riesgos-generativa.jpg", width: 100%), caption: [¿Real o falso? El reto de los deepfakes.])

    - *Alucinaciones:* el modelo puede inventar datos, citas o referencias bibliográficas con total seguridad. Se llaman así porque el modelo «ve» algo que no existe.
    - *Desinformación y deepfakes:* es posible crear audios, fotos y videos falsos muy convincentes de personas reales, por ejemplo de un político diciendo algo que nunca dijo.
    - *Derechos de autor:* se debate si es justo entrenar modelos con obras de artistas y escritores sin su permiso y sin pagarles.
    - *Sesgos:* los modelos reproducen los prejuicios presentes en sus datos de entrenamiento (lo veremos en la sección 7.1).
    - *Privacidad:* lo que escribimos a un asistente puede quedar almacenado; no conviene compartir datos personales o confidenciales.
    - *Impacto en el trabajo y la educación:* cambia la forma en que se hacen muchas tareas y en que se evalúa el aprendizaje. Usar la IA para aprender ayuda; usarla para no pensar, no.

    #cap1-recuadro("Para recordar")[
      La IA generativa crea contenido nuevo (texto, imágenes, audio, video) a partir de los patrones que aprendió. Un modelo de lenguaje escribe prediciendo, una tras otra, la palabra más probable. Es una herramienta poderosa y útil, pero no «sabe» lo que dice: produce lo probable, no necesariamente lo verdadero. Siempre conviene verificar.
    ]

    #cap1-qr(bytes(```svg <svg xmlns="http://www.w3.org/2000/svg" width="450" height="450" class="segno" xmlns:c2pa="http://c2pa.org/manifest"><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTo5ZjE2ODRkNS1mNDg0LTQ1Y2EtOGQ3OS1iNjI4ZDY5Zjk4NzIAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaLMHgX4naxWDZd02RRVY02YAAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDpmMzA2OTdhMi0wMmQ0LTQ4MmEtOWY1OC00ZDQ0Y2M3NTlhOWFscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNos/oZMB0rSCuo8M/zsK23kQAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFggJcMhwdn1ZR3UTu6QzyHY26579yWsXKnI5KoNaeHhstOkZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaMk0+5CBCVTJnuvaxcoo+w8AAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRNAAAAAAAAAAAAAAAAAGRoYXNoWCBBFw0FHOfnTvH4wNq/cIQOtLEV37UZl90AUvJ4CTtkG2RuYW1lbmp1bWJmIG1hbmlmZXN0amV4Y2x1c2lvbnOBomVzdGFydBi1Zmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOjlmMTY4NGQ1LWY0ODQtNDVjYS04ZDc5LWI2MjhkNjlmOTg3Mi9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOjY0YjQzMzdlLTAwYmYtNDY1NC1hMzIzLWY5ZjRiN2FkOThiM3JjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCAlwyHB2fVlHdRO7pDPIdjbrnv3Jaxcqcjkqg1p4eGy06JjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFgguki53opZkQoPIGyEASHvHK911gNElQ+5IGDEJL77tR2iY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFgg6mgRx5mbo4ABvDyGHzTmzKPEtIdl8UHjUHS1xOIev7J0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQI7K9Vt+xu2FPbviqFC2niJvCiPLImlMtMIRPsz/948ZWGc+CwD24kh2oYlmCj8GphmURsZ3hR0ewf3lYaMzCI0=</c2pa:manifest></metadata><path transform="scale(10)" class="qrline" stroke="#0a2540" d="M4 4.5h7m2 0h3m1 0h2m4 0h3m1 0h1m2 0h3m1 0h7m-37 1h1m5 0h1m2 0h1m1 0h2m4 0h1m1 0h2m3 0h2m2 0h1m1 0h1m5 0h1m-37 1h1m1 0h3m1 0h1m1 0h1m2 0h2m3 0h2m1 0h1m1 0h2m3 0h1m3 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m2 0h2m2 0h4m2 0h1m3 0h1m1 0h4m1 0h1m1 0h3m1 0h1m-37 1h1m1 0h3m1 0h1m1 0h1m2 0h1m2 0h1m2 0h4m1 0h2m1 0h3m2 0h1m1 0h3m1 0h1m-37 1h1m5 0h1m1 0h2m5 0h2m1 0h1m2 0h1m2 0h3m1 0h1m1 0h1m5 0h1m-37 1h7m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h7m-27 1h1m4 0h3m2 0h3m3 0h1m-26 1h1m2 0h1m1 0h1m1 0h1m1 0h1m2 0h4m2 0h1m1 0h1m2 0h1m2 0h1m1 0h1m1 0h2m1 0h1m-35 1h1m1 0h3m2 0h1m2 0h1m3 0h1m1 0h2m1 0h1m1 0h1m1 0h1m2 0h4m1 0h3m-32 1h1m2 0h3m2 0h4m1 0h2m1 0h1m1 0h1m2 0h7m1 0h2m1 0h2m-31 1h1m1 0h1m1 0h2m1 0h1m2 0h1m1 0h2m2 0h1m1 0h2m1 0h4m4 0h1m1 0h1m-37 1h2m3 0h3m2 0h1m2 0h5m2 0h3m6 0h3m1 0h3m-35 1h1m1 0h1m1 0h1m1 0h1m2 0h1m1 0h4m1 0h3m3 0h1m2 0h2m1 0h1m2 0h1m1 0h1m-30 1h3m1 0h3m1 0h2m3 0h2m1 0h4m2 0h1m1 0h1m1 0h1m1 0h2m-35 1h3m2 0h1m1 0h1m1 0h2m1 0h2m1 0h2m2 0h3m1 0h2m1 0h1m1 0h4m2 0h3m-36 1h3m2 0h1m1 0h1m2 0h2m2 0h1m2 0h1m2 0h2m7 0h1m2 0h3m-34 1h1m1 0h1m4 0h2m1 0h1m1 0h1m2 0h2m3 0h2m3 0h3m1 0h4m-35 1h7m2 0h1m1 0h1m1 0h1m2 0h3m2 0h3m1 0h4m2 0h2m-33 1h2m1 0h1m1 0h1m2 0h3m3 0h1m1 0h1m3 0h3m6 0h1m1 0h2m1 0h2m-35 1h3m2 0h5m2 0h1m1 0h2m1 0h1m2 0h2m4 0h1m1 0h2m2 0h3m-36 1h1m1 0h2m4 0h2m3 0h1m5 0h1m1 0h1m1 0h1m2 0h2m4 0h3m-34 1h1m4 0h3m2 0h1m1 0h1m3 0h3m3 0h2m1 0h4m-29 1h1m2 0h2m2 0h2m2 0h2m6 0h5m3 0h1m2 0h1m2 0h2m-32 1h1m1 0h1m2 0h1m2 0h1m2 0h2m1 0h2m1 0h2m4 0h2m1 0h2m1 0h3m-36 1h1m1 0h1m1 0h1m4 0h1m1 0h1m2 0h1m3 0h4m1 0h1m1 0h4m3 0h1m-29 1h1m1 0h4m3 0h2m4 0h2m2 0h1m3 0h1m1 0h1m1 0h2m-29 1h2m5 0h1m3 0h2m1 0h1m2 0h3m2 0h1m3 0h5m-35 1h2m1 0h2m1 0h1m2 0h1m1 0h2m1 0h2m1 0h2m2 0h4m2 0h6m1 0h1m-27 1h1m7 0h1m1 0h2m3 0h1m1 0h4m3 0h2m-34 1h7m2 0h1m2 0h1m2 0h1m2 0h3m1 0h2m2 0h1m1 0h1m1 0h1m1 0h3m-35 1h1m5 0h1m4 0h1m1 0h6m2 0h1m1 0h2m3 0h1m3 0h1m1 0h1m-35 1h1m1 0h3m1 0h1m1 0h1m1 0h1m1 0h3m2 0h1m1 0h3m1 0h2m3 0h7m1 0h1m-37 1h1m1 0h3m1 0h1m2 0h4m2 0h2m1 0h3m2 0h1m1 0h3m2 0h2m2 0h2m-36 1h1m1 0h3m1 0h1m3 0h1m1 0h1m1 0h1m1 0h1m3 0h5m1 0h1m1 0h1m1 0h2m1 0h1m1 0h1m-36 1h1m5 0h1m1 0h3m1 0h1m2 0h2m1 0h4m1 0h1m2 0h2m4 0h1m1 0h2m-36 1h7m3 0h1m1 0h4m2 0h1m1 0h3m6 0h1m1 0h2m1 0h3"/></svg>```.text), "alexpanozo27.github.io/redes-neuronales/c1/palabras")[Laboratorio 2.3: un mini modelo de lenguaje que leyó este capítulo predice la siguiente palabra; juega con la «temperatura».]
  ]

  == 2.4 Mito vs Realidad en la Inteligencia Artificial

  #columns(2, gutter: 1.5em)[
    Pocas tecnologías han generado tantas ideas equivocadas como la inteligencia artificial. Algunas vienen del cine, donde las máquinas suelen ser robots conscientes; otras de la publicidad, que llama «inteligente» a casi cualquier producto; y otras del simple desconocimiento. Con lo que ya aprendimos en este capítulo, podemos separar lo que es mito de lo que es realidad.

  #figure(image("imagenes/22-mito-realidad.jpg", width: 100%), caption: [La sombra suele ser más grande que la máquina.])


    #cap1-mito[«La IA piensa y siente como un ser humano.»][
      Los sistemas actuales procesan datos y encuentran patrones estadísticos. No tienen emociones, deseos ni conciencia. Que un asistente escriba «me alegra ayudarte» no significa que sienta alegría: aprendió que esa frase es apropiada en ese contexto. Recuerda el efecto ELIZA (sección 1.2): tendemos a ver comprensión humana donde solo hay patrones.
    ]

    #cap1-mito[«Inteligencia artificial es lo mismo que ChatGPT.»][
      Los chatbots son solo una de las muchas aplicaciones de la IA. También es IA el filtro de spam, el GPS que calcula la ruta más rápida, el sistema que detecta fraudes bancarios y el que ayuda a leer radiografías. La IA existe desde 1956; ChatGPT apareció en 2022.
    ]

    #cap1-mito[«La IA es objetiva porque es una máquina.»][
      La IA aprende de datos creados por personas, y esos datos pueden contener prejuicios. Si un sistema de selección de personal se entrena con contrataciones pasadas que favorecían a un grupo, repetirá ese favoritismo. La objetividad no viene de la máquina, sino del cuidado con que se elijan los datos y se revisen los resultados.
    ]

    #cap1-mito[«Si lo dice la IA, debe ser verdad.»][
      Los modelos generativos pueden «alucinar»: inventar fechas, nombres o fuentes con total seguridad, porque producen lo probable, no lo verdadero (sección 2.3). La IA es una herramienta de apoyo, no una fuente de verdad. Siempre hay que contrastar la información importante.
    ]

    #cap1-mito[«La IA aprende sola, sin ayuda humana.»][
      Detrás de cada sistema hay personas que recolectan y etiquetan datos, diseñan la arquitectura, eligen cómo medir el error, ajustan el entrenamiento y revisan los resultados. Incluso los grandes modelos de lenguaje se perfeccionan con evaluaciones hechas por personas.
    ]

    #cap1-mito[«Más datos siempre es mejor.»][
      Los datos son la materia prima de la IA, pero la calidad importa tanto como la cantidad. Datos con errores, duplicados o sesgos producen modelos con errores y sesgos. Por eso, preparar y limpiar los datos ocupa gran parte del trabajo en un proyecto de IA (secciones 4 y 5).
    ]

    #cap1-mito[«La IA va a reemplazar todos los trabajos.»][
      La IA automatiza tareas, no necesariamente profesiones completas. Algunos empleos cambiarán mucho, otros desaparecerán y surgirán otros nuevos, como ya ocurrió con la llegada de las computadoras e internet. El impacto real es significativo, pero depende de cómo las empresas, los gobiernos y las personas decidan usarla, y de que la gente se prepare para trabajar junto a ella.
    ]

    #cap1-mito[«La IA pronto tomará el control, como en las películas.»][
      Los robots rebeldes de la ciencia ficción no describen la tecnología actual, que es IA débil. Los riesgos reales y presentes son otros: desinformación, vigilancia, sesgos, mal uso y dependencia excesiva. Existe un debate serio sobre los riesgos de sistemas futuros más capaces, y por eso se discute cómo regular y desarrollar la IA de forma responsable (sección 7).
    ]

    #cap1-mito[«Para entender la IA hay que ser un genio de las matemáticas.»][
      Las ideas centrales de la IA y de las redes neuronales pueden entenderse con ejemplos cotidianos, como hicimos en este capítulo con la neurona que decide si cruzar la calle o el perceptrón que aprende a llevar paraguas. Las matemáticas ayudan a profundizar, pero no son una barrera para comenzar.
    ]

    #cap1-recuadro("Para recordar")[
      La IA no es magia ni una mente artificial: es un conjunto de técnicas que aprenden patrones a partir de datos. Es poderosa, pero también limitada y dependiente de las decisiones humanas. Conocer sus límites es el primer paso para usarla bien.
    ]

    #cap1-qr(bytes(```svg <svg xmlns="http://www.w3.org/2000/svg" width="490" height="490" class="segno" xmlns:c2pa="http://c2pa.org/manifest"><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTplZTI4OWY4MS04ZDYyLTQzZGMtODg2NS0zMmUyMmUwYTc2YzYAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaJW3VchwgL8V67xkStwBUkkAAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDo5NTk4MGI0Yy0wMDhjLTRkZjEtYWFkMS0xYTFkZGIyOTFmNmFscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNo3rb6lx96RnFFdiSWgKs4RAAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFggSPCfsPaETO4q+UR2d6FreMfKQCosNXz+vt6VAW8Ux3+kZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaFh9jleD7GVuHgQW/35B+fQAAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRNAAAAAAAAAAAAAAAAAGRoYXNoWCB4y8LVk3uv5Aus8wiFv73HXvsj/mdXVXfVBaj8Ey0aXWRuYW1lbmp1bWJmIG1hbmlmZXN0amV4Y2x1c2lvbnOBomVzdGFydBi1Zmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOmVlMjg5ZjgxLThkNjItNDNkYy04ODY1LTMyZTIyZTBhNzZjNi9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOmM2ODk0YTQ2LThiODItNDU4MC04NTQxLThlN2E2ZDNjOTliMnJjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCBI8J+w9oRM7ir5RHZ3oWt4x8pAKiw1fP6+3pUBbxTHf6JjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFgg3hiO2k2LMwh164Di5Xc6u/9HfRtvkhKgxWizJlL5zUKiY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFggrHj4ArtDKECkRrnl9e5jzbMv7dDvadWF0BoNenDGRCJ0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQHymiya7skMMN/pNnXplkehfltPtgHXjYnLjEslb+JYZfwSvrACFMZBQzlCtRKi75/9qAEdPt5c9jImZb/bxVRs=</c2pa:manifest></metadata><path transform="scale(10)" class="qrline" stroke="#0a2540" d="M4 4.5h7m1 0h1m4 0h1m1 0h1m2 0h1m1 0h1m1 0h1m5 0h1m2 0h2m1 0h7m-41 1h1m5 0h1m3 0h1m2 0h1m1 0h2m3 0h1m1 0h1m4 0h2m1 0h1m1 0h1m1 0h1m5 0h1m-41 1h1m1 0h3m1 0h1m2 0h1m2 0h5m2 0h3m2 0h1m1 0h1m1 0h1m3 0h1m1 0h1m1 0h3m1 0h1m-41 1h1m1 0h3m1 0h1m2 0h3m1 0h1m1 0h1m1 0h2m1 0h1m1 0h1m1 0h1m4 0h1m4 0h1m1 0h3m1 0h1m-41 1h1m1 0h3m1 0h1m1 0h2m6 0h2m1 0h1m1 0h2m3 0h1m1 0h1m1 0h2m2 0h1m1 0h3m1 0h1m-41 1h1m5 0h1m1 0h3m6 0h2m2 0h2m4 0h1m2 0h1m3 0h1m5 0h1m-41 1h7m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h1m1 0h7m-30 1h2m1 0h2m4 0h1m1 0h1m3 0h1m4 0h1m-31 1h7m1 0h3m1 0h4m3 0h1m4 0h3m1 0h1m5 0h2m3 0h1m-41 1h2m1 0h2m2 0h1m2 0h2m1 0h1m1 0h1m2 0h4m2 0h1m3 0h9m1 0h3m-41 1h1m1 0h2m1 0h4m2 0h1m1 0h2m1 0h1m2 0h1m3 0h1m2 0h2m1 0h1m2 0h2m1 0h1m3 0h1m-35 1h1m1 0h1m2 0h1m4 0h1m2 0h1m1 0h2m4 0h2m2 0h3m2 0h1m1 0h1m2 0h1m-41 1h1m2 0h7m1 0h8m1 0h1m2 0h1m1 0h3m1 0h1m1 0h1m3 0h1m1 0h2m1 0h1m-41 1h2m3 0h1m4 0h5m1 0h3m1 0h1m1 0h1m1 0h2m1 0h2m1 0h8m1 0h2m-41 1h3m2 0h2m1 0h1m2 0h1m1 0h4m1 0h1m2 0h1m4 0h1m2 0h2m2 0h1m1 0h4m-38 1h3m1 0h1m6 0h1m1 0h2m2 0h1m3 0h1m1 0h1m1 0h1m1 0h1m3 0h1m1 0h1m4 0h2m-41 1h5m1 0h3m3 0h1m7 0h1m3 0h3m2 0h2m2 0h1m1 0h1m2 0h1m1 0h1m-41 1h2m3 0h1m3 0h1m4 0h2m2 0h2m3 0h3m4 0h3m1 0h4m2 0h1m-40 1h1m2 0h3m1 0h1m1 0h3m9 0h1m2 0h4m7 0h2m1 0h1m-40 1h1m1 0h4m2 0h3m1 0h3m2 0h1m1 0h5m1 0h1m1 0h1m2 0h1m1 0h2m2 0h2m1 0h2m-41 1h1m5 0h2m4 0h5m4 0h1m1 0h2m1 0h6m5 0h3m-40 1h4m4 0h1m1 0h2m2 0h2m1 0h5m1 0h3m2 0h13m-41 1h1m1 0h8m2 0h1m1 0h1m1 0h1m2 0h1m5 0h4m3 0h1m1 0h4m-38 1h2m2 0h2m1 0h1m1 0h3m1 0h4m1 0h1m1 0h5m3 0h1m1 0h1m1 0h6m2 0h1m-41 1h1m2 0h5m2 0h1m1 0h2m1 0h1m1 0h2m1 0h1m3 0h3m1 0h2m7 0h3m-40 1h1m3 0h1m2 0h5m2 0h5m1 0h1m1 0h2m4 0h4m1 0h5m1 0h2m-41 1h2m1 0h6m1 0h3m1 0h1m2 0h2m1 0h3m1 0h1m1 0h2m2 0h1m1 0h1m1 0h1m-34 1h1m1 0h2m2 0h2m1 0h4m1 0h1m1 0h1m3 0h4m2 0h1m3 0h3m2 0h2m-38 1h4m1 0h3m1 0h1m4 0h4m4 0h5m2 0h1m1 0h1m5 0h2m1 0h1m-41 1h1m4 0h1m1 0h1m7 0h4m2 0h2m2 0h1m1 0h1m1 0h12m-41 1h1m3 0h1m1 0h6m2 0h1m2 0h2m1 0h2m1 0h2m2 0h1m1 0h1m2 0h4m2 0h1m-39 1h1m2 0h2m2 0h1m1 0h1m1 0h2m1 0h2m2 0h4m1 0h1m2 0h2m5 0h5m-38 1h1m1 0h1m2 0h2m2 0h3m4 0h1m2 0h2m2 0h7m1 0h6m1 0h1m1 0h1m-33 1h1m1 0h1m1 0h2m1 0h3m5 0h1m2 0h1m2 0h2m1 0h1m3 0h2m2 0h1m-41 1h7m1 0h1m1 0h10m1 0h1m2 0h1m2 0h3m1 0h2m1 0h1m1 0h2m1 0h1m-40 1h1m5 0h1m1 0h1m2 0h4m2 0h2m3 0h1m3 0h1m4 0h2m3 0h2m2 0h1m-41 1h1m1 0h3m1 0h1m1 0h1m1 0h1m7 0h2m2 0h1m4 0h1m2 0h1m1 0h7m1 0h1m-41 1h1m1 0h3m1 0h1m1 0h1m1 0h5m2 0h1m1 0h1m1 0h3m1 0h2m3 0h2m1 0h1m1 0h1m3 0h1m-40 1h1m1 0h3m1 0h1m1 0h1m3 0h1m2 0h1m4 0h2m3 0h4m4 0h4m1 0h1m-39 1h1m5 0h1m1 0h1m5 0h3m1 0h1m2 0h2m3 0h1m1 0h1m2 0h4m1 0h2m1 0h1m-40 1h7m3 0h1m1 0h1m3 0h4m1 0h2m2 0h2m1 0h2m1 0h1m1 0h1m1 0h2m1 0h1"/></svg>```.text), "alexpanozo27.github.io/redes-neuronales/c1/mito-o-realidad")[Laboratorio 2.4: cuestionario «¿mito o realidad?» para poner a prueba lo aprendido en este capítulo.]

    === Preguntas de repaso

    + ¿Por qué Turing decidió reemplazar la pregunta «¿pueden pensar las máquinas?» por un juego? ¿Qué crítica le hace Searle?
    + Usando la tabla de la neurona de McCulloch y Pitts, ¿qué umbral necesitarías para que la neurona se active cuando al menos una de las dos entradas esté encendida?
    + ¿Qué diferencia al perceptrón de Rosenblatt de la neurona de McCulloch y Pitts?
    + ¿Qué tres ingredientes explican el éxito del aprendizaje profundo a partir de 2012?
    + ¿Por qué la mayoría de los modelos de IA conocen poco el aymara o el quechua? ¿Qué se podría hacer para cambiarlo?
    + Da un ejemplo de IA débil que uses todos los días. ¿Por qué no es IA fuerte?
    + Si tuvieras que construir un sistema para calcular el impuesto de un salario, ¿usarías IA simbólica o conexionista? ¿Y para reconocer billetes falsos en fotos? Justifica.
    + Explica con tus palabras cómo un modelo de lenguaje «escribe» un texto y por qué puede inventar información.

    === Glosario del capítulo

    #block(inset: (left: 8pt))[
      *Algoritmo:* secuencia ordenada de pasos para resolver un problema, como una receta de cocina. \
      *Alucinación:* respuesta inventada por un modelo de IA que suena convincente pero es falsa. \
      *Aprendizaje automático:* parte de la IA en la que la máquina aprende a partir de datos en lugar de seguir reglas escritas a mano. \
      *Aprendizaje profundo:* aprendizaje con redes neuronales de muchas capas. \
      *Efecto ELIZA:* tendencia a atribuir comprensión humana a una máquina que solo sigue patrones. \
      *IA débil o estrecha:* IA especializada en una tarea o un grupo limitado de tareas. Es toda la IA que existe hoy. \
      *IA fuerte:* hipotética IA que comprendería y tendría mente propia. \
      *IA general (AGI):* hipotética IA capaz de realizar cualquier tarea intelectual humana. \
      *IA generativa:* IA que crea contenido nuevo, como texto, imágenes o audio. \
      *Modelo de lenguaje (LLM):* red neuronal entrenada para predecir la siguiente palabra de un texto. \
      *Neurona artificial:* unidad que recibe entradas, las combina y decide si se activa. \
      *Peso:* número que indica la importancia de una conexión en una red neuronal; es lo que se ajusta al aprender. \
      *Perceptrón:* primera neurona artificial capaz de aprender ajustando sus pesos (Rosenblatt, 1958). \
      *Retropropagación:* algoritmo que permite entrenar redes de varias capas corrigiendo los pesos desde la salida hacia atrás. \
      *Sistema experto:* programa que resuelve problemas de un área concreta usando reglas escritas por especialistas. \
      *Test de Turing:* prueba en la que un juez intenta distinguir por escrito entre una persona y una máquina. \
      *Transformer:* arquitectura de red neuronal basada en la «atención», base de los modelos de lenguaje actuales. \
      *Umbral:* valor que la suma de entradas debe alcanzar para que una neurona se active.
    ]

    === Referencias de las secciones 1 y 2

    #text(size: 9.5pt)[
    - Turing, A. M. (1950). Computing Machinery and Intelligence. _Mind_, 59(236), 433–460.
    - McCulloch, W. S. y Pitts, W. (1943). A logical calculus of the ideas immanent in nervous activity. _Bulletin of Mathematical Biophysics_, 5, 115–133.
    - McCarthy, J., Minsky, M., Rochester, N. y Shannon, C. (1955). _A Proposal for the Dartmouth Summer Research Project on Artificial Intelligence_.
    - Rosenblatt, F. (1958). The perceptron: A probabilistic model for information storage and organization in the brain. _Psychological Review_, 65(6), 386–408.
    - Weizenbaum, J. (1966). ELIZA: A computer program for the study of natural language communication between man and machine. _Communications of the ACM_, 9(1), 36–45.
    - Minsky, M. y Papert, S. (1969). _Perceptrons_. MIT Press.
    - Searle, J. R. (1980). Minds, brains, and programs. _Behavioral and Brain Sciences_, 3(3), 417–457.
    - Rumelhart, D. E., Hinton, G. E. y Williams, R. J. (1986). Learning representations by back-propagating errors. _Nature_, 323, 533–536.
    - Krizhevsky, A., Sutskever, I. y Hinton, G. E. (2012). ImageNet Classification with Deep Convolutional Neural Networks. _NeurIPS_.
    - Goodfellow, I. et al. (2014). Generative Adversarial Nets. _NeurIPS_.
    - Silver, D. et al. (2016). Mastering the game of Go with deep neural networks and tree search. _Nature_, 529, 484–489.
    - Vaswani, A. et al. (2017). Attention Is All You Need. _NeurIPS_.
    - Russell, S. y Norvig, P. (2020). _Artificial Intelligence: A Modern Approach_ (4.ª ed.). Pearson.
    - Medina, E. (2011). _Cybernetic Revolutionaries: Technology and Politics in Allende's Chile_. MIT Press.
    - CENIA y CEPAL. _Índice Latinoamericano de Inteligencia Artificial (ILIA)_. Ediciones 2023 y 2024.
    ]
  ]

]
