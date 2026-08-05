#import "@preview/touying:0.6.1": *
#import "@preview/colorful-boxes:1.4.3": *
#import "@preview/muchpdf:0.1.2": muchpdf

#let problem(title, body) = colorbox(title: title, color: "purple", inset: 1em)[
  #set par(spacing: 1em)
  #body
]
#let theorem(title, body) = colorbox(title: title, color: "red", body, inset: 1em)
#let lemma(title, body) = colorbox(title: title, color: "blue", body, inset: 1em)
#let definition(title, body) = colorbox(title: title, color: "green", body, inset: 1em)
#let reduction-rule(title, body) = colorbox(title: title, color: "teal", body, inset: 1em)

#let primary = purple.darken(40%)
#let corchetear(body, primary-color: blue) = [#text(primary-color)[\[]#body#text(primary-color)[\]]]

#import themes.simple: *  
#show: simple-theme.with(
  aspect-ratio: "16-9",
  config-colors(primary: primary),
  config-common(
    // show-notes-on-second-screen: right
  ),
  // config-page(footer: context [
  //   #set text(fill: gray, size: 0.6em)
  //   #h(1fr) #counter(page).display() / #utils.last-slide-number
  // ])
)

#show link: set text(fill: blue)
#show cite: set text(fill: gray.darken(10%), size: 0.9em)

#set text(size: 0.9em)

#let Entrada = text(weight: "bold")[Entrada]
#let Parámetro = text(weight: "bold")[Parámetro]
#let Pregunta = text(weight: "bold")[Pregunta]

#let minors = math.cal("F")
#let graphClass = math.cal("G")
#let anotherGraphClass = math.cal("C")
#let labeledMinors = math.cal("Q")
#let parameterize(problem, parameter) = [#box[#problem$\(parameter\)$]]
#let VertexDeletion = [$anotherGraphClass$-#smallcaps([Vertex Deletion])]
#let VertexCover = smallcaps([Vertex Cover])
#let FVS = smallcaps([Feedback Vertex Set])
#let Fdeletion = smallcaps([$minors$-Minor Deletion])
#let fvs = math.sans("fvs")
#let bigO = math.cal("O")

#let modulator = $X_graphClass$
#let Fdeletionparam = parameterize(Fdeletion, $|modulator|$)
#let conjecture = [$sans("NP") subset.eq.not sans("coNP")\/sans("poly")$]
#let td = $sans("td")$
#let edf = $sans("ed")_minors$
#let poly = math.sans("poly")
#let FPT = math.sans("FPT")
#let yes = math.sans("sí")
#let no = math.sans("no")

//////////////////////////////////////////////////////////////////////

#title-slide[
  #show heading.where(level: 1): it => {
    corchetear(text(0.7em)[#it.body], primary-color: primary)
  }

  #place(
    top+left,
    dx: -450pt,
    dy: -450pt, 
    rotate(0.6rad)[#square(size: 700pt, fill: primary.lighten(92%))]
  )
  #place(
    top+left,
    dx: -200pt,
    dy: -400pt, 
    rotate(1rad)[#square(size: 500pt, fill: primary.lighten(80%))]
  )
  #place(
    top+left,
    dx: -270pt,
    dy: -450pt, 
    rotate(0.8rad)[#square(size: 500pt, fill: primary.lighten(20%))]
  )

  #place(
    bottom + right,
    dx: 450pt,
    dy: 450pt, 
    rotate(0.6rad)[#square(size: 700pt, fill: primary.lighten(92%))]
  )
  #place(
    bottom + right,
    dx: 200pt,
    dy: 400pt, 
    rotate(1rad)[#square(size: 500pt, fill: primary.lighten(80%))]
  )
  #place(
    bottom + right,
    dx: 270pt,
    dy: 450pt, 
    rotate(0.8rad)[#square(size: 500pt, fill: primary.lighten(20%))]
  )
  // #place(top+center, dy: -2em)[
  //   #rect(fill: purple.darken(20%), width: 150%, height: 1.5em)
  // ]

  = Kernelización

  #v(-1em)
  Eric Brandwein


  Departamento de Computación, FCEyN, Universidad de Buenos Aires, Argentina

]


// #empty-slide[
//   #align(horizon)[
//     #problem(VertexCover)[
//       #set par(spacing: 1em)
      
//       #text(weight: "bold")[Entrada]: Un grafo $G$ y un entero $k$.

//       #text(weight: "bold")[Pregunta]: ¿Existe un conjunto $X subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X$ es un conjunto independiente?
//     ]
//   ]
// ]

== #VertexCover
#align(center, image("img/vertex-cover.svg", width: 30%))


#focus-slide[
  #VertexCover es $sans("NP")$-hard $==>$ nos rendimos?
]

// == #VertexCover
// #align(horizon)[
// *Algoritmo fuerza bruta*: probar todos los subconjuntos de vértices de tamaño a lo sumo $k$. #pause

// _Complejidad_: $O(n^k)$.

// #pause

// Podemos hacer algo mejor?
// ]


// == #VertexCover (preprocesado)
// #alternatives[
//   Qué pasa si $v in V(G)$ tiene más de $k$ vecinos?
// ][
//   #lemma("Lema")[Si $v in V(G)$ tiene más de $k$ vecinos, entonces $v$ pertenece a toda solución de #VertexCover de tamaño a lo sumo $k$.]
// ]

// #pause
// #reduction-rule("Regla 1")[Si $exists v in V(G)$ con $d(v) > k$, entonces agregar $v$ a la solución, eliminar $v$ de $G$, y disminuir $k$ en 1.]

// == #VertexCover (preprocesado)
// #reduction-rule("Regla 1")[Si $exists v in V(G)$ con $d(v) > k$, entonces agregar $v$ a la solución, eliminar $v$ de $G$, y disminuir $k$ en 1.]

// #alternatives[
//   Cuántas aristas puedo cubrir con $k$ vértices ahora? 
// ][
//   #reduction-rule("Regla 2")[Si $|E(G)| > k^2$, devolver $no$.]
// ]
// #pause
// _Complejidad_: #pause $O(n^3 + 2^(k^2) dot k^2)$.


// ==
// #problem(parameterize(VertexCover, $k$))[
//   #set par(spacing: 1em)

//   #text(weight: "bold")[Entrada]: Un grafo $G$ y un entero $k$.

//   *#text(weight: "bold")[Parámetro]: $k$.*

//   #text(weight: "bold")[Pregunta]: ¿Existe un conjunto $X subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X$ es un conjunto independiente?
// ]
// #pause

// Hay un algoritmo $#FPT (bigO(f(k) dot n^c))$ para #parameterize(VertexCover, $k$).

// #pause
// Pero incluso hay algo mejor...

== ¿Hay un vertex cover con $k <= 2$ vértices?
#align(center+horizon)[
  #alternatives[
    #image("img/kernel-vertex-cover.svg", width: 40%)
  ][
    #image("img/kernel-vertex-cover-aristas.svg", width: 40%)
  ][
    #image("img/kernel-vertex-cover-malo.svg", width: 40%)
  ][
    #image("img/kernel-vertex-cover-malo-tachado.svg", width: 40%)
  ][
    #image("img/kernel-vertex-cover-bueno.svg", width: 40%)
  ]  
]

== ¿Hay un vertex cover con *$k <= 1$* vértices?
#align(center+horizon)[
  #alternatives[
    #image("img/kernel-vertex-cover-removido.svg", width: 40%)
  ][
    #image("img/kernel-vertex-cover-bueno-2.svg", width: 40%)
  ]
]

== ¿Hay un vertex cover con *$k <= 0$* vértices?
#align(center+horizon)[
  #image("img/kernel-vertex-cover-removido-2.svg", width: 40%)
  #place(center+bottom, dy: -1em, text(1.5em)[*¡Sí!*])
]

== ¿Hay un vertex cover con $k <= 2$ vértices?
#align(center+horizon)[
  #grid(
    columns: (1fr, auto, 1fr),
    [
      #image("img/kernel-vertex-cover.svg", width: 60%)
      #text(1.5em)[Original]
    ],
    [
      #text(2em)[$arrow.r.squiggly.long$]
    ],
    [
      #image("img/kernel-vertex-cover-removido-2.svg", width: 60%)
      #text(1.5em)[Kernel]
    ]
  )
]


== Preguntas
#align(horizon)[
  #set text(1.1em)
- ¿Cuán chico podemos hacer el kernel?

- ¿Podemos hacer que el tamaño del kernel dependa de alguna propiedad del grafo, como ser por ej. el coloreo mínimo?
]

#centered-slide[
  // #v(-6em)

  #place(
    top+left,
    dx: -450pt,
    dy: -450pt, 
    rotate(0.6rad)[#square(size: 700pt, fill: primary.lighten(92%))]
  )
  #place(
    top+left,
    dx: -200pt,
    dy: -400pt, 
    rotate(1rad)[#square(size: 500pt, fill: primary.lighten(80%))]
  )
  #place(
    top+left,
    dx: -270pt,
    dy: -450pt, 
    rotate(0.8rad)[#square(size: 500pt, fill: primary.lighten(20%))]
  )

  #place(
    bottom + right,
    dx: 450pt,
    dy: 450pt, 
    rotate(0.6rad)[#square(size: 700pt, fill: primary.lighten(92%))]
  )
  #place(
    bottom + right,
    dx: 200pt,
    dy: 400pt, 
    rotate(1rad)[#square(size: 500pt, fill: primary.lighten(80%))]
  )
  #place(
    bottom + right,
    dx: 270pt,
    dy: 450pt, 
    rotate(0.8rad)[#square(size: 500pt, fill: primary.lighten(20%))]
  )
  #text(2em, weight: "bold")[¿Gracias?]

  #text(1.5em)[¡Preguntas!]

// #place(bottom+center, dy: 1.5em)[
//     #set par(spacing: -0.1em)
//     #rect(fill: gradient.linear(angle: 90deg, white, blue.lighten(60%)), width: 150%, height:3em)
//     #rect(fill: blue.lighten(60%), width: 150%, height:5em)
//   ]

//   #place(bottom+center, dy: 2.3em)[
//     #set par(spacing: 0.1em)
//     #align(left)[
//       #h(1fr) #emoji.cloud #h(11em) #emoji.cloud #h(2em) #emoji.sun #h(-1.5em)

//       #v(-0.6em)
//       #h(1fr) #emoji.cloud #h(20em) #emoji.cloud #h(10em)
//     ]
//     #v(1em)
//     #align(left)[
//       #text(0.8em)[#emoji.running#emoji.running]
//       #h(2em)#text(0.8em)[#emoji.running#h(-1.3em)#super[#emoji.face.bandage]]
//       #super[#emoji.hammer]#h(-0.5em)#emoji.running
//       #h(13em) #text(1.1em)[#emoji.tree]#emoji.house #h(3em)
//       #emoji.rabbit #h(4em) #emoji.tree
//     ]
    
//     #rect(fill: gradient.linear(angle: 90deg, green.lighten(20%), green.darken(50%)), width: 150%)
//   ]
]


