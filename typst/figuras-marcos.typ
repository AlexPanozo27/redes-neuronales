// ===================================================================
// FIGURAS DIBUJADAS EN TYPST · Secciones de Marcos (Cap. I y Cap. II)
// No usan paquetes ni imágenes externas: se dibujan solas.
// Cómo usarlas en main.typ:
//   1. Pega este archivo completo UNA vez, antes del Capítulo I.
//   2. Escribe la llamada (por ejemplo  #figm-ciclo-fases()) donde
//      indica el comentario «DÓNDE VA» de cada figura.
// ===================================================================

#let figm-azul = rgb("#0A2540")
#let figm-celeste = rgb("#3B82F6")
#let figm-claro = rgb("#DBEAFE")
#let figm-naranja = rgb("#F59E0B")
#let figm-crema = rgb("#FEF3C7")
#let figm-verde = rgb("#10B981")
#let figm-verde-claro = rgb("#D1FAE5")
#let figm-gris = rgb("#64748B")
#let figm-rojo = rgb("#EF4444")

// Flecha de (x1,y1) a (x2,y2); úsala dentro de un box con place.
#let figm-flecha(a, b, color: figm-gris, grosor: 1.2pt) = {
  let (x1, y1) = a
  let (x2, y2) = b
  place(line(start: (x1, y1), end: (x2, y2), stroke: grosor + color))
  let dx = (x2 - x1) / 1pt
  let dy = (y2 - y1) / 1pt
  let ang = calc.atan2(dx, dy)
  let p(r, t) = (x2 + r * calc.cos(ang + t) * 1pt, y2 + r * calc.sin(ang + t) * 1pt)
  place(polygon(fill: color, (x2, y2), p(-7, 25deg), p(-7, -25deg)))
}

// Caja con texto centrada en (x, y).
#let figm-caja(x, y, w, h, cuerpo, fill: figm-claro, stroke: figm-celeste, size: 8.5pt) = place(
  dx: x - w / 2, dy: y - h / 2,
  box(width: w, height: h, fill: fill, stroke: 1pt + stroke, radius: 5pt, inset: 3pt,
    align(center + horizon, text(size: size, fill: figm-azul, cuerpo))),
)

// Círculo con texto centrado en (x, y).
#let figm-circulo(x, y, r, cuerpo, fill: figm-claro, stroke: figm-celeste, size: 8.5pt) = place(
  dx: x - r, dy: y - r,
  box(width: 2 * r, height: 2 * r, circle(radius: r, fill: fill, stroke: 1.2pt + stroke,
    align(center + horizon, text(size: size, fill: figm-azul, weight: "bold", cuerpo)))),
)

#let figm-marco(alto, cuerpo, pie) = figure(
  box(width: 13cm, height: alto, cuerpo),
  caption: pie,
  kind: image,
)

// -------------------------------------------------------------------
// FIGURA 1 · Mapa de la IA (cajas dentro de cajas)
// DÓNDE VA: Cap. I, al final de «Antes de empezar: ¿qué entendemos por inteligencia?»
// -------------------------------------------------------------------
#let figm-mapa-ia() = figm-marco(6cm, {
  let anillo(w, h, fill, titulo, nota) = place(center + bottom,
    box(width: w, height: h, fill: fill, radius: 10pt, stroke: 1pt + figm-celeste, inset: 6pt,
      align(center + top, text(size: 9pt, fill: figm-azul)[*#titulo* \ #text(size: 7.5pt, nota)])))
  anillo(13cm, 6cm, figm-claro.lighten(40%), "Inteligencia artificial", "máquinas que hacen tareas que parecen inteligentes")
  anillo(10cm, 4.6cm, figm-claro, "Aprendizaje automático", "aprenden de ejemplos en vez de seguir reglas escritas a mano")
  anillo(7cm, 3.2cm, figm-celeste.lighten(55%), "Redes neuronales", "aprenden con muchas neuronas artificiales conectadas")
  anillo(4.2cm, 1.8cm, figm-naranja.lighten(55%), "Aprendizaje profundo", "redes con muchas capas")
}, [La inteligencia artificial vista como cajas dentro de cajas. Las redes neuronales son una forma de aprendizaje automático, y el aprendizaje profundo es una red neuronal con muchas capas.])

// -------------------------------------------------------------------
// FIGURA 2 · Línea de tiempo de la IA
// DÓNDE VA: Cap. I, al inicio de 1.2 «Hitos que marcaron la IA»
// -------------------------------------------------------------------
#let figm-linea-tiempo() = figm-marco(5.2cm, {
  let hitos = (
    (1943, "Neurona de McCulloch y Pitts", false),
    (1950, "Test de Turing", true),
    (1956, "Dartmouth: nace el nombre IA", false),
    (1958, "Perceptrón de Rosenblatt", true),
    (1974, "Primer invierno", false),
    (1980, "Sistemas expertos", true),
    (1987, "Segundo invierno", false),
    (1997, "Deep Blue vence a Kaspárov", true),
    (2012, "AlexNet: aprendizaje profundo", false),
    (2017, "Transformer", true),
    (2022, "ChatGPT llega al público", false),
  )
  let x(a) = 0.3cm + (a - 1940) / (2025 - 1940) * 12.4cm
  let y0 = 2.6cm
  // inviernos
  for (a, b) in ((1974, 1980), (1987, 1993)) {
    place(dx: x(a), dy: y0 - 0.25cm, rect(width: x(b) - x(a), height: 0.5cm, fill: figm-celeste.lighten(70%), stroke: none))
  }
  figm-flecha((0.2cm, y0), (12.9cm, y0), color: figm-azul, grosor: 2pt)
  for (i, (a, t, arriba)) in hitos.enumerate() {
    let invierno = t.contains("invierno")
    let c = if invierno { figm-celeste } else { figm-naranja }
    let largo = if calc.rem(i, 4) < 2 { 0.7cm } else { 1.35cm }
    let ye = if arriba { y0 - largo } else { y0 + largo }
    place(line(start: (x(a), y0), end: (x(a), ye), stroke: 0.8pt + c))
    place(dx: x(a) - 0.11cm, dy: y0 - 0.11cm, circle(radius: 0.11cm, fill: c))
    let dyt = if arriba { ye - 0.85cm } else { ye + 0.05cm }
    place(dx: x(a) - 1.1cm, dy: dyt, box(width: 2.2cm, align(center,
      text(size: 6.5pt, fill: figm-azul)[*#a* \ #t])))
  }
}, [Algunos hitos de la inteligencia artificial. Las franjas celestes marcan los dos «inviernos», épocas en que el dinero y el entusiasmo se enfriaron.])

// -------------------------------------------------------------------
// FIGURA 3 · IA débil, IA general y superinteligencia
// DÓNDE VA: Cap. I, en 2.1, después de «IA general y superinteligencia»
// -------------------------------------------------------------------
#let figm-escalera-ia() = figm-marco(4.6cm, {
  let pasos = (
    ("IA débil o estrecha", "Hace UNA tarea muy bien: traducir, recomendar, reconocer caras.", "Existe hoy", figm-verde, figm-verde-claro),
    ("IA general", "Haría cualquier tarea intelectual humana y pasaría de una a otra.", "No existe aún", figm-naranja, figm-crema),
    ("Superinteligencia", "Superaría a las personas en casi todo.", "Hipótesis", figm-rojo, figm-rojo.lighten(80%)),
  )
  for (i, (t, d, e, c, f)) in pasos.enumerate() {
    let h = 2.2cm + i * 1.15cm
    place(dx: i * 4.4cm, dy: 4.6cm - h, box(width: 4.2cm, height: h, fill: f, stroke: 1pt + c, radius: (top: 6pt), inset: 5pt,
      align(left + top, text(size: 7.8pt, fill: figm-azul)[*#t* \ #d \ #text(fill: c, weight: "bold")[#e]])))
  }
}, [Tres niveles de inteligencia artificial. Todo lo que usamos hoy, incluido ChatGPT, está en el primer escalón.])

// -------------------------------------------------------------------
// FIGURA 4 · Reglas contra ejemplos (programación clásica vs aprendizaje)
// DÓNDE VA: Cap. I en 2.2 (simbólica vs conexionista) o Cap. II en 10.3
//           «Programar reglas o aprender de ejemplos»
// -------------------------------------------------------------------
#let figm-reglas-ejemplos() = figm-marco(5.4cm, {
  let fila(y, t, a, b, centro, sal, fill, st) = {
    place(dx: 0cm, dy: y - 0.9cm, text(size: 8.5pt, weight: "bold", fill: st, t))
    figm-caja(1.4cm, y - 0.3cm, 2.6cm, 0.6cm, a, size: 7.5pt)
    figm-caja(1.4cm, y + 0.45cm, 2.6cm, 0.6cm, b, size: 7.5pt)
    figm-flecha((2.8cm, y), (4.6cm, y))
    figm-caja(6.5cm, y, 3.6cm, 1.3cm, centro, fill: fill, stroke: st, size: 8.5pt)
    figm-flecha((8.4cm, y), (10.2cm, y))
    figm-caja(11.6cm, y, 2.6cm, 0.9cm, sal, fill: fill, stroke: st, size: 8pt)
  }
  fila(1.3cm, "Programación clásica", [Reglas escritas \ por una persona], [Datos nuevos], [*Programa*], [Respuestas], figm-claro, figm-celeste)
  fila(4.1cm, "Aprendizaje automático (redes neuronales)", [Muchos ejemplos], [Respuestas correctas], [*Entrenamiento*], [*Reglas* aprendidas \ (los pesos)], figm-crema, figm-naranja)
}, [En la programación clásica una persona escribe las reglas. En el aprendizaje automático la máquina las descubre a partir de ejemplos con su respuesta correcta.])

// -------------------------------------------------------------------
// FIGURA 5 · Neurona biológica frente a neurona artificial
// DÓNDE VA: Cap. II, en 10.1 «Del cerebro a la fórmula»
// -------------------------------------------------------------------
#let figm-bio-artificial() = figm-marco(6.4cm, {
  // fila biológica
  let yb = 1.4cm
  for (i, dy) in (-0.7cm, 0cm, 0.7cm).enumerate() {
    place(line(start: (0.6cm, yb + dy), end: (2.4cm, yb), stroke: 1.4pt + figm-verde))
  }
  figm-circulo(3cm, yb, 0.65cm, [Soma], fill: figm-verde-claro, stroke: figm-verde, size: 7.5pt)
  place(line(start: (3.65cm, yb), end: (8.2cm, yb), stroke: 2.5pt + figm-verde))
  for dy in (-0.4cm, 0cm, 0.4cm) { place(line(start: (8.2cm, yb), end: (8.9cm, yb + dy), stroke: 1.4pt + figm-verde)) }
  place(dx: 0cm, dy: 0cm, text(size: 7.5pt, fill: figm-verde)[*Dendritas* (reciben)])
  place(dx: 4.6cm, dy: yb - 0.55cm, text(size: 7.5pt, fill: figm-verde)[*Axón* (lleva la señal)])
  place(dx: 9.1cm, dy: yb - 0.25cm, text(size: 7.5pt, fill: figm-verde)[*Sinapsis* (pasa la \ señal a otra neurona)])
  // fila artificial
  let ya = 4.6cm
  for (i, t) in ("x₁", "x₂", "x₃").enumerate() {
    let y = ya + (i - 1) * 0.8cm
    figm-circulo(0.5cm, y, 0.32cm, t, size: 7.5pt)
    figm-flecha((0.85cm, y), (2.5cm, ya + (i - 1) * 0.25cm), color: figm-celeste)
    place(dx: 1.3cm, dy: y - 0.42cm + (1 - i) * 0.12cm, text(size: 7pt, fill: figm-naranja)[w#sub[#(i + 1)]])
  }
  figm-circulo(3.1cm, ya, 0.6cm, [Σ + b], size: 8pt)
  figm-flecha((3.7cm, ya), (5.2cm, ya), color: figm-celeste)
  figm-caja(6.2cm, ya, 2cm, 0.9cm, [Activación \ f(z)], size: 7.5pt)
  figm-flecha((7.2cm, ya), (8.6cm, ya), color: figm-celeste)
  figm-circulo(9.1cm, ya, 0.45cm, [y], fill: figm-crema, stroke: figm-naranja)
  place(dx: 9.8cm, dy: ya - 0.3cm, text(size: 7.5pt, fill: figm-azul)[*Salida* hacia la \ siguiente neurona])
  place(dx: 0cm, dy: ya + 1.25cm, text(size: 7.5pt, fill: figm-azul)[*Entradas × pesos*])
  // correspondencias
  for (x1, x2) in ((1.5cm, 1.5cm), (3cm, 3.1cm), (6cm, 6.2cm)) {
    place(line(start: (x1, yb + 0.9cm), end: (x2, ya - 1.2cm), stroke: (paint: figm-gris, thickness: 0.7pt, dash: "dashed")))
  }
}, [Arriba, la neurona del cerebro; abajo, la neurona artificial. Las líneas punteadas unen las piezas que cumplen el mismo papel: las dendritas son las entradas con sus pesos, el soma es la suma y la decisión de «disparar» es la función de activación.])

// -------------------------------------------------------------------
// FIGURA 6 · Anatomía de un nodo con el ejemplo «¿salgo a correr?»
// DÓNDE VA: Cap. II, en 10.2, antes de «Ejemplo resuelto: ¿salgo a correr?»
// -------------------------------------------------------------------
#let figm-nodo-correr() = figm-marco(5cm, {
  let ent = (("¿Hace sol?", "1", "0.6"), ("¿Tengo tiempo?", "1", "0.8"), ("¿Estoy cansado?", "1", "−0.9"))
  let yc = 2.4cm
  for (i, (t, v, w)) in ent.enumerate() {
    let y = 0.7cm + i * 1.7cm
    figm-caja(1.5cm, y, 2.9cm, 0.75cm, [#t #h(2pt) *x = #v*], size: 7.5pt)
    figm-flecha((2.95cm, y), (5.4cm, yc + (i - 1) * 0.35cm), color: figm-celeste)
    place(dx: 3.6cm, dy: (y + yc) / 2 - 0.45cm, box(fill: white, inset: 1pt, text(size: 7.5pt, fill: figm-naranja, weight: "bold")[w = #w]))
  }
  figm-circulo(6.2cm, yc, 0.85cm, [Σ \ #text(size: 6.5pt, weight: "regular")[sesgo −0.2]], size: 9pt)
  figm-flecha((7.05cm, yc), (8.3cm, yc), color: figm-celeste)
  place(dx: 7.1cm, dy: yc - 0.5cm, text(size: 7pt, fill: figm-azul)[z = 0.3])
  figm-caja(9.3cm, yc, 1.9cm, 1cm, [¿z > 0? \ escalón], size: 7.5pt)
  figm-flecha((10.25cm, yc), (11.2cm, yc), color: figm-celeste)
  figm-caja(12.1cm, yc, 1.7cm, 1.1cm, [*Sí, \ salgo* \ y = 1], fill: figm-crema, stroke: figm-naranja, size: 7.5pt)
  place(dx: 4.3cm, dy: 4.4cm, text(size: 7pt, fill: figm-gris)[0.6·1 + 0.8·1 − 0.9·1 − 0.2 = 0.3])
}, [Un nodo decide si salir a correr. Cada entrada se multiplica por su peso, se suma el sesgo y la función escalón convierte el resultado en «sí» o «no».])

// -------------------------------------------------------------------
// FIGURA 7 · De un nodo a una red: capas
// DÓNDE VA: Cap. II, en 10.2 «Un nodo solo hace poco; muchos hacen mucho»
// -------------------------------------------------------------------
#let figm-red-capas() = figm-marco(5.6cm, {
  let capas = ((3, "Capa de entrada", figm-verde-claro, figm-verde), (4, "Capa oculta", figm-claro, figm-celeste), (4, "Capa oculta", figm-claro, figm-celeste), (2, "Capa de salida", figm-crema, figm-naranja))
  let xs = (1.5cm, 4.8cm, 8.1cm, 11.4cm)
  let pos(c, j, n) = (xs.at(c), 2.6cm + (j - (n - 1) / 2) * 1.1cm)
  for c in range(3) {
    let n1 = capas.at(c).at(0)
    let n2 = capas.at(c + 1).at(0)
    for a in range(n1) { for b in range(n2) {
      place(line(start: pos(c, a, n1), end: pos(c + 1, b, n2), stroke: 0.5pt + figm-gris.lighten(40%)))
    } }
  }
  for (c, (n, t, f, s)) in capas.enumerate() {
    for j in range(n) {
      let (x, y) = pos(c, j, n)
      figm-circulo(x, y, 0.33cm, [], fill: f, stroke: s)
    }
    place(dx: xs.at(c) - 1.3cm, dy: 5.05cm, box(width: 2.6cm, align(center, text(size: 7.5pt, fill: figm-azul, weight: "bold", t))))
  }
}, [Una red neuronal es muchos nodos ordenados en capas. Cada línea es una conexión con su propio peso; aprender es ajustar todos esos pesos.])

// -------------------------------------------------------------------
// FIGURA 8 · Las 8 fases forman un ciclo
// DÓNDE VA: Cap. II, en 10.4 «No es una línea, es un ciclo»
// -------------------------------------------------------------------
#let figm-ciclo-fases() = figm-marco(7.2cm, {
  let fases = ("1. Definir el problema", "2. Recolectar datos", "3. Preparar datos", "4. Diseñar la red", "5. Entrenar", "6. Evaluar", "7. Desplegar", "8. Monitorear")
  let cx = 6.5cm
  let cy = 3.6cm
  let rx = 4.6cm
  let ry = 2.75cm
  let pt(i) = {
    let a = -90deg + i * 45deg
    (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  }
  for i in range(8) {
    let (x1, y1) = pt(i)
    let (x2, y2) = pt(calc.rem(i + 1, 8))
    let f = 0.28
    figm-flecha((x1 + (x2 - x1) * f, y1 + (y2 - y1) * f), (x1 + (x2 - x1) * (1 - f), y1 + (y2 - y1) * (1 - f)), color: figm-celeste)
  }
  for (i, t) in fases.enumerate() {
    let (x, y) = pt(i)
    let (fl, st) = if i < 3 { (figm-verde-claro, figm-verde) } else if i < 6 { (figm-claro, figm-celeste) } else { (figm-crema, figm-naranja) }
    figm-caja(x, y, 2.9cm, 0.8cm, [*#t*], fill: fl, stroke: st, size: 7.5pt)
  }
  figm-circulo(cx, cy, 1.1cm, [Proyecto \ #text(size: 7pt, weight: "regular")[tizón en \ la papa]], fill: white, stroke: figm-azul, size: 8pt)
}, [Las ocho fases de un proyecto de red neuronal. Verde: los datos; azul: el modelo; naranja: el uso real. Cuando el monitoreo detecta cambios, el ciclo vuelve a empezar.])

// -------------------------------------------------------------------
// FIGURA 9 · Alarma de anomalías del sistema de inscripciones
// DÓNDE VA: Cap. II, en 17.2, al inicio de «Caso guiado: una alarma...»
// -------------------------------------------------------------------
#let figm-alarma-servidor() = figm-marco(4.6cm, {
  let y = 2cm
  figm-caja(1.5cm, y, 2.8cm, 2.6cm, [*Servidor de inscripciones* \ #v(2pt) #text(size: 6.8pt)[CPU · memoria \ peticiones/min \ errores · tiempo de respuesta]], size: 7.5pt)
  figm-flecha((2.95cm, y), (4.1cm, y), color: figm-celeste)
  figm-caja(5.1cm, y, 1.9cm, 1.1cm, [Preparar \ (escalar)], size: 7.5pt)
  figm-flecha((6.1cm, y), (7.1cm, y), color: figm-celeste)
  figm-caja(8.2cm, y, 2.1cm, 1.4cm, [*Red neuronal* \ #text(size: 6.8pt)[aprendió lo «normal»]], fill: figm-crema, stroke: figm-naranja, size: 7.5pt)
  figm-flecha((9.3cm, y), (10.2cm, y), color: figm-celeste)
  figm-caja(11.7cm, y - 0.75cm, 2.6cm, 0.9cm, [Puntaje bajo: \ todo normal], fill: figm-verde-claro, stroke: figm-verde, size: 7.2pt)
  figm-caja(11.7cm, y + 0.75cm, 2.6cm, 0.9cm, [Puntaje alto: \ *alarma al equipo*], fill: figm-rojo.lighten(80%), stroke: figm-rojo, size: 7.2pt)
  place(dx: 3cm, dy: 3.75cm, text(size: 7pt, fill: figm-gris)[Si la alarma se equivoca, el equipo lo anota y la red se vuelve a entrenar (fase 8).])
}, [Cómo vigila una red neuronal el servidor de inscripciones: recibe las métricas cada minuto, las compara con lo que aprendió como normal y avisa cuando algo se sale de lo común.])
