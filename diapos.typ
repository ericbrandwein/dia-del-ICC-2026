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
  ][
    #image("img/kernel-vertex-cover-removido.svg", width: 40%)
  ][
    #image("img/kernel-vertex-cover-bueno-2.svg", width: 40%)
  ][
    #image("img/kernel-vertex-cover-removido-2.svg", width: 40%)
  ]
  #uncover("8-")[#place(center+bottom, dy: -1em, text(1.5em)[*¡Sí!*])]
]


==
Si un vértice tiene grado mayor a $k$, entonces pertenece a toda solución de tamaño a lo sumo $k$ $==>$ sacamos ese vértice y reducimos $k$ en 1.

==
Nos quedan todos vértices de grado a lo sumo $k$ $==>$ si hay más de $k^2$ aristas, entonces no hay solución de tamaño a lo sumo $k$.

==
Tenemos un grafo resultante de tamaño $O(k^2)$ que es equivalente al original.


// #empty-slide[
//   #align(horizon)[
//     #grid(
//       columns: (1fr, auto, 1fr),
//       alternatives[
//         #align(center+horizon, image("img/grafo-reduccion-sin-pintar.svg", height: 60%))
//       ][
//         #align(center+horizon, image("img/grafo-reduccion-pintado-mal.svg", height: 60%))
//       ],
//       uncover("3-", text(3em)[$arrow.r.squiggly.long$]),
//       alternatives-match((
//         "-2": [],
//         "3": [
//           #align(center+horizon, image("img/grafo-reduccion-pintado-bien.svg", height: 60%))
//         ]
//       )),
//     )
//   ]
// ]

// == Kernels
// #align(horizon)[
//   #grid(
//     columns:(1fr, auto, 1fr),
//     row-gutter: 2em,
//     alternatives[
//       #align(center+horizon, image("img/kernel-original-chico.svg", height: 60%))
//     ][
//       #align(center+horizon, image("img/kernel-original-pintados-eliminados-chico.svg", height: 60%))
//     ][
//       #align(center+horizon, image("img/kernel-original-tachados-chico.svg", height: 60%))
//     ][
//       #align(center+horizon, image("img/kernel-original-tachados-chico.svg", height: 60%))
//     ][
//       #align(center+horizon, image("img/kernel-original-pintados-eliminados-chico.svg", height: 60%))
//     ][
//       #align(center+horizon, image("img/kernel-original-pintado-chico.svg", height: 60%))
//     ][
//       #align(center+horizon, image("img/kernel-original-chico.svg", height: 60%))
//     ],
//     alternatives-match((
//       "4": text(3em)[$arrow.r.squiggly.long$],
//       "6": text(3em)[$arrow.l.squiggly.long$]
//     )),
//     alternatives-match((
//       "-3": [],
//       "4, 7": [
//         #v(2.5em)
//         #align(center+horizon, image("img/kernel-nuevo-chico.svg", height: 35%))
//       ],
//       "5-6": [
//         #v(2.5em)
//         #align(center+horizon, image("img/kernel-nuevo-pintado-chico.svg", height: 35%))
//       ],
//     )),
//     align(center)[#uncover("7-")[#text(1.5em)[Original]]],
//     [],
//     align(center)[#uncover("7-")[#text(1.5em)[Kernel]]],
//   )
// ]

==
#align(horizon)[
#definition("Kernel")[
  Un _kernel_ para un problema parametrizado $Pi$ es un algoritmo en tiempo polinomial que, dada una instancia $(I, k)$ de $Pi$, devuelve una instancia $(I', k')$ de $Pi$ tal que:
  - $|I'| + k' <= f(k)$ para alguna función computable $f$, y
  - $(I, k)$ es una instancia $yes$ si y solo si $(I', k')$ es una instancia $yes$.
]
#pause
Un kernel es _polinomial_ si $f$ es un polinomio ($O(k^c)$).
]
#speaker-note[
  - Nos vamos a enfocar en kernels polinomiales
]

#empty-slide(align(horizon)[
#problem(parameterize(VertexCover, $k$))[
  #set par(spacing: 1em)

  #text(weight: "bold")[Entrada]: Un grafo $G$ y un entero $k$.

  #text(weight: "bold")[Parámetro]: $k$.

  #text(weight: "bold")[Pregunta]: ¿Tiene $G$ un conjunto $X$ de a lo sumo $k$ vértices tal que $G without X$ es un conjunto independiente?
]

Existe un *kernel polinomial* para #parameterize(VertexCover, $k$) de tamaño $O(k^2)$.
])

// #empty-slide[
//   #set align(horizon)
//   #grid(
//     columns: (1fr, 1fr),
//     problem(parameterize(FVS, $k$))[
//       #set par(spacing: 1em)

//       #text(weight: "bold")[Entrada]: Un grafo $G$ y un entero $k$.

//       #text(weight: "bold")[Parámetro]: $k$.

//       #text(weight: "bold")[Pregunta]: ¿Existe un conjunto $X subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X$ es un *bosque*?
//     ],
//     align(center+horizon)[
//       #image("img/feedback-vertex-set.svg", height: 60%)
//     ]
//   )

//   #pause

//   #parameterize(FVS, $k$) también admite un kernel polinomial de tamaño $O(k^2)$. @quadratic-kernel-for-fvs
// ]

==
Sea $anotherGraphClass$ una clase de grafos.

#problem(parameterize(VertexDeletion, $k$))[
  #set par(spacing: 1em)
  #text(weight: "bold")[Entrada]: Un grafo $G$ y un entero $k$.

  #text(weight: "bold")[Parámetro]: $k$.

  #text(weight: "bold")[Pregunta]: ¿Existe un conjunto $X_anotherGraphClass subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X_anotherGraphClass in anotherGraphClass$?
]

¿Kernels polinomiales? #pause Ni idea. Pero, ¿y si restringimos a $anotherGraphClass$...?

// ==
// #v(-2em)
// #align(horizon)[
// #definition("Minor")[
//   Un grafo $H$ es un _menor_ de un grafo $G$ si $H$ se puede obtener a partir de $G$ mediante una secuencia de borrados de vértices, borrados de aristas y contracciones de aristas.
// ]
// #alternatives[#align(center)[
//   #image("img/minor.jpg", width: 60%)
// ]][
// Una clase de grafos $graphClass$ es _$minors$-minor-free_ si ningún grafo de $graphClass$ contiene a ningún grafo de $minors$ como menor.

// Una clase de grafos $graphClass$ es _cerrada por menores_ si para todo grafo $G in graphClass$, todo menor de $G$ también está en $graphClass$.
// ]

// ]
// #speaker-note[- Definamos el problema así:]

==
Sea $minors$ un conjunto finito fijo de grafos.
#problem(parameterize(Fdeletion, $k$))[
  #set par(spacing: 1em)
  #text(weight: "bold")[Entrada]: Un grafo $G$ y un entero $k$.

  #text(weight: "bold")[Parámetro]: $k$.

  #text(weight: "bold")[Pregunta]: ¿Existe un conjunto $X_minors subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X_minors$ es *$minors$-minor-free*?
]
#pause
#VertexCover = ${K_2}$-#smallcaps[Minor Deletion].

== Otros problemas
#align(horizon)[
- #FVS = ${K_3}$-#smallcaps[Minor Deletion].

- #smallcaps[Planar Vertex Deletion] = ${K_5, K_(3,3)}$-#smallcaps[Minor Deletion].

- #smallcaps[Treewidth-$t$ Vertex Deletion].

- etc.
]

==
#align(horizon)[
- #parameterize(Fdeletion, $k$) admite un kernel polinomial cuando $minors$ contiene un grafo planar. @planar-F-deletion-kernel @deterministic-approximation-for-planar-F-deletion

#pause
- #parameterize(smallcaps[Planar Vertex Deletion],$k$) admite un kernel polinomial _aproximado_. @vertex-planarization-approximate-kernel

#pause
- ¿Y para otros $minors$? #emoji.person.shrug
]
#speaker-note[- ¿Y si probamos parámetros más chicos? ¿Con la estructura del grafo de entrada?]

== ¿Parámetros más chicos?
#problem(parameterize(VertexCover, $fvs$))[
  #set par(spacing: 1em)

  #text(weight: "bold")[Entrada]: Un grafo $G$ y un entero $k$.

  #text(weight: "bold")[Parámetro]: *$fvs(G)$.*

  #text(weight: "bold")[Pregunta]: ¿Existe un conjunto $X subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X$ es un conjunto independiente?
]

Notar que $fvs(G) <= k$; sino, la respuesta es $no$.

¿Igual admite un kernel polinomial? #pause *¡Sí!* @JansenB13

#empty-slide(align(horizon)[
  Sea $minors$ un conjunto finito fijo de grafos, y $graphClass$ una clase de grafos fija cerrada por menores.
  #problem(Fdeletionparam)[
    #Entrada: Un grafo $G$, un entero $k$*, y un conjunto $modulator$ tal que $G without modulator in graphClass$*.

    #Parámetro: *$|modulator|$.*

    #Pregunta: ¿Existe un conjunto $X_minors subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X_minors$ es $minors$-minor-free?
  ]
])

// #empty-slide(align(horizon)[
//   #grid(
//     columns: (1fr, auto, 1fr),
//     row-gutter: 2em,
//     align(center+horizon, alternatives(
//       image("img/modulador-recortado.svg", width: 70%),
//       image("img/modulador-fvs.svg", width: 70%)
//     )),
//     uncover("3-", text(3em)[$arrow.r.squiggly.long$]),
//     uncover("3-",
//       align(center+horizon, image("img/modulador-vc.svg", width: 70%))
//     ),
//     align(center+horizon, 
//       text(1.5em, alternatives($G$, $G, #text(rgb("00cf99"))[$modulator$]$))
//     ),
//     [],
//     align(center+horizon, 
//       uncover("3-", text(1.5em, $G, #text(purple)[$X_minors$]$))
//     ),

//   )
// ])


#empty-slide(align(horizon)[
  #v(-1em)
  Sea $minors$ un conjunto finito fijo de grafos, y $graphClass$ una clase de grafos fija cerrada por menores.
  #problem(Fdeletionparam)[
    #Entrada: Un grafo $G$, un entero $k$*, y un conjunto $modulator$ tal que $G without modulator in graphClass$*.

    #Parámetro: *$|modulator|$.*

    #Pregunta: ¿Existe un conjunto $X_minors subset.eq V(G)$ de a lo sumo $k$ vértices tal que $G without X_minors$ es $minors$-minor-free?
  ]
  *Dicotomías:* #Fdeletionparam admite un kernel polinomial _si y solo si_ $graphClass$ cumple ciertas condiciones.
])

#focus-slide[
  #underline[Teorema @vertex-cover-bridge-depth]
  
  Asumiendo #conjecture, #parameterize(VertexCover, $|modulator|$) admite un kernel polinomial si y solo si todo grafo en $graphClass$ tiene _bridge-depth_ $< c$.
  #speaker-note[- bridge-depth generaliza FVS y treedepth]
]

==
#align(horizon)[
  Asumiendo #conjecture, #parameterize(FVS,$|modulator|$) admite un kernel polinomial *si y solo si* $graphClass$ tiene $edf$ acotada. @FVS-via-EDF-DAM
]

// ==
// #align(horizon)[
// #definition("Treedepth decomposition")[
//   Una _treedepth decomposition_ de un grafo conexo $G$ es un árbol enraizado $T$ sobre $V(G)$ tal que para toda arista ${u, v} in E(G)$ se cumple que $u$ es ancestro de $v$ o $v$ es ancestro de $u$. //Una treedepth decomposition de un grafo disconexo es una unión disjunta de descomposiciones de treedepth de sus componentes conexas.
// ]
// #speaker-note[- ¿Qué pasa en grafos disconexos?]

// #alternatives[
// #align(center)[
// #image("img/treedepth.png", width: 55%)
// ]
// ][
//   El _treedepth_ de $G$ es la profundidad mínima (en cantidad de vértices) de una treedepth decomposition de $G$.
// ]
// ]

// ==
// #v(-2em)
// #align(horizon)[
//   #grid(columns: (1fr, 1fr), inset: 1em,
//     definition([$minors$-elimination forest])[
//       Un _$minors$-elimination forest_ es una treedepth decomposition donde las hojas son, en cambio, subgrafos inducidos de $G$ que son $minors$-minor-free.
//       Las aristas siguen sin poder cruzar entre ramas distintas.
//     ],
//     alternatives[
//       #align(center)[
//         #image("img/edf.jpg", width: 100%)
//       ]
//     ][
//       La _distancia de eliminación a $minors$-minor-free_ $edf(G)$ es la profundidad mínima de un $minors$-elimination forest de $G$.
//     ]
//   )
// ]

== 
#align(horizon)[
  Asumiendo #conjecture, #parameterize(FVS,$|modulator|$) admite un kernel polinomial *si y solo si* $graphClass$ tiene $edf$ acotada @FVS-via-EDF-DAM.

  ¿Qué pasa con #Fdeletion para otros $minors$?
]

== Lo que sabemos: kernels polinomiales
#align(horizon)[
- #parameterize(Fdeletion, $k$) admite un kernel polinomial cuando $minors$ contiene un grafo planar.

- #parameterize(smallcaps[Planar Vertex Deletion],$k$) admite un kernel polinomial aproximado.
#pause
- Para todo $minors$ conexo, #Fdeletionparam admite un kernel polinomial cuando $graphClass$ tiene treedepth acotada. @minor-hitting
#speaker-note[
  - Puede ser más grande que $k$
  - ¿Cotas inferiores?
]
]

== Lo que sabemos: no hay kernels polinomiales
#align(horizon)[
Asumiendo #conjecture, para $minors$ biconexos de al menos tres vértices con al menos un grafo planar, #Fdeletionparam *no* admite un kernel polinomial cuando $graphClass$ tiene $edf$ no acotada. @FVS-via-EDF-DAM
]

== Resumen
#align(horizon)[
Para #Fdeletionparam con $minors$ biconexos de al menos tres vértices y con al menos un planar:

- $exists c: td(graphClass) < c ==>$ kernel polinomial.

- $exists.not c: edf(graphClass) < c ==>$ no hay kernel polinomial.

¿Y si $edf(graphClass) < c$, pero $td(graphClass)$ no está acotado?
]

== Nuestros resultados
#align(horizon)[
#theorem("Teorema 1")[Para $minors$ conexo y $graphClass$ con $edf$ acotada, si #Fdeletion$\(k\)$ admite un kernel polinomial (aproximado), entonces #Fdeletionparam admite un kernel polinomial (aproximado).]
]

#slide[#align(horizon)[
  #theorem("Corolario 1")[Asumiendo #conjecture, para $minors$ conexo con al menos un grafo planar, #Fdeletionparam admite un kernel polinomial cuando $graphClass$ tiene $edf$ acotada.]
  #pause
  Antes solo se conocía para #VertexCover y #FVS.

#speaker-note[
  - En realidad no necesitamos el modulador para planar F deletion porque podemos encontrar uno con un algoritmo aproximado [citar]
]
]]

#slide(align(horizon)[
  Incluye:
  - #parameterize(smallcaps[Cactus Vertex Deletion], $|modulator|$) ($minors = {K_4 - e}$).
  - #parameterize(smallcaps[Outerplanar Vertex Deletion], $|modulator|$) ($minors = {K_4, K_(2,3)}$).
  - #parameterize(smallcaps[$d$-Pseudoforest Deletion], $|modulator|$).
  - #parameterize(smallcaps[Treewidth-$t$ Vertex Deletion], $|modulator|$) para todo $t$ fijo.
  - #parameterize(smallcaps[Pathwidth-$t$ Vertex Deletion], $|modulator|$) para todo $t$ fijo.
  - #parameterize(smallcaps[Treedepth-$t$ Vertex Deletion], $|modulator|$) para todo $t$ fijo.
  - #parameterize(smallcaps[Branchwidth-$t$ Vertex Deletion], $|modulator|$) para todo $t$ fijo.
  - etc.
])

#slide[#align(horizon)[
  #theorem("Corolario 2")[Asumiendo #conjecture, para $minors$ biconexos de al menos tres vértices con al menos un grafo planar, #Fdeletionparam admite un kernel polinomial *si y solo si* $graphClass$ tiene $edf$ acotada.]

  #pause
  Generaliza la dicotomía para #FVS.
]]

#slide[#align(horizon)[
  Incluye:
  - #parameterize(smallcaps[Cactus Vertex Deletion], $|modulator|$) ($minors = {K_4 - e}$).
  - #parameterize(smallcaps[Outerplanar Vertex Deletion], $|modulator|$) ($minors = {K_4, K_(2,3)}$).
  - #parameterize(smallcaps[Treewidth-$t$ Vertex Deletion], $|modulator|$) para todo $t$ fijo.
  - #parameterize(smallcaps[Branchwidth-$t$ Vertex Deletion], $|modulator|$) para todo $t$ fijo.
  - etc.
]]

#slide[#align(horizon)[
  #theorem("Corolario 3")[#smallcaps[Planar Vertex Deletion]$\(|modulator|\)$ admite un kernel polinomial aproximado cuando $graphClass$ tiene elimination distance a grafos planares acotada.]

  #pause
  Generaliza el kernel aproximado para #parameterize(smallcaps[Planar Vertex Deletion], $k$).
]]

// == Prueba del Teorema 1
// #align(horizon)[
// Seguimos el enfoque del kernel para #Fdeletionparam cuando $graphClass$ tiene treedepth acotada @minor-hitting.


// 1. Reducir la cantidad de componentes conexas de $G without X_graphClass$ a $poly(|X_graphClass|)$.

// 2. Reducir el tamaño de cada componente conexa a $poly(|X_graphClass|)$.
// ]

// == Paso 2: Reducir el tamaño de las componentes

// 1. Agregar a $X_graphClass$ la raíz de la descomposición de $edf$ de cada componente.
// #only("1")[
//   #align(center)[
//     #image("img/step-2.jpg", width: 45%)
//   ]
// ]
// #only("2-")[
//   2. Reducir la cantidad de componentes usando de nuevo el Paso 1.
// ]
// #only("2")[
//   #align(center)[
//     #image("img/step-2-removing-components.jpg", width: 40%)
//   ]
// ]
// #only("3-")[
//   3. Repetir hasta que $edf(G without X_graphClass) = 0$.
//   4. Aplicar el kernel polinomial (aproximado) para #Fdeletion$\(k\)$.
// ]

// == Paso 1: Reducir la cantidad de componentes
// #align(horizon)[
//   *Idea*: Agregarle a la demo del kernel para #parameterize(Fdeletion, $td$) el caso base para las hojas $minors$-minor-free.

// ]

// #empty-slide[
//   #align(center)[
//     #image("img/base-case.png", width: 70%)
//     Entre definiciones y demo, 14 paginitas (de las 50 del #link("https://arxiv.org/pdf/2512.13210")[paper]).
//   ]
// ]


// == Paso 1: Reducir la cantidad de componentes
// #align(horizon)[
// *Idea:* sacar componentes para las que se puede sumar libremente una solución óptima. 
// ]
// ==
// #align(center+horizon)[
//   #muchpdf(read("img/our-techniques.pdf", encoding: none), width: 46%)
// ]


// == Menores etiquetados
// #align(horizon)[
// Son como menores normales, pero los vértices están marcados con un conjunto de etiquetas de un conjunto finito $X$.

// - Al contraer aristas, se combinan los conjuntos de etiquetas.
// - Se pueden sacar etiquetas de los vértices.
// ]

// == Cómo chequear si una componente es "independiente"
// #let lemma5 = lemma("Lema 5")[Para $minors$ conexo y $eta in NN$ fijo, dado un grafo $C$ etiquetado por $X$ con $edf(C) <= eta$ y grafos conexos etiquetados por $X$ $labeledMinors$, se puede:
//   1. calcular el tamaño de un conjunto óptimo de #Fdeletion para $C$ en $O(|V(C)|)$; y
//   2. decidir si existe un conjunto óptimo de #Fdeletion que le pegue a todos los $labeledMinors$-menores etiquetados en tiempo $f(labeledMinors) dot poly(|V(C)|)$.
// ]
// #align(horizon)[
// #lemma5
// #pause
// "Fácil" cuando $C$ tiene treedepth acotada o cuando $minors$ contiene un grafo planar usando el teorema de Courcelle.
// ]



// == Prueba del Lema 5
// #slide[#align(horizon)[
// 1. Reducir el problema al caso _no etiquetado_.

// 2. Resolver el problema no etiquetado con programación dinámica sobre el $minors$-elimination forest, adaptando @vertex-deletion-parameterized-by-elimination-distance-arxiv.

// #speaker-note[
//   - El problema no hablaba de Q
// ]
// ]]

// == Prueba del Lema 5: Paso 1
// #slide[#align(horizon)[
//   $G_1,...,G_ell$ gadgets biconexos que son incomparables por menores dos a dos y ninguno es menor de $G$.

// #align(center+horizon)[
//   #box(width: 75%)[
//   #grid(columns: (1fr, 1fr), 
//     muchpdf(read("img/gluing-gadgets.pdf", encoding: none)), 
//     muchpdf(read("img/bad-good-minor-model.pdf", encoding: none))
//   )
//   ]
// ]
// #pause
// *Importante:* $edf(G) >= sans("ed")_(minors^+)(G^+)$.
// ]]

// ==
// #align(horizon)[
// #lemma5
// ¡$labeledMinors$ podría tener tamaño $poly(|X|)$!
// ]

// == Considerando un $labeledMinors$ chico
// #let lemma6 = lemma("Lema 6")[Para $minors$ conexo, y $labeledMinors$ cumpliendo ciertas condiciones #{emoji.sparkles}_mágicas_ #{emoji.sparkles}, todas las soluciones óptimas de #Fdeletion en un grafo $C$ dejan un $labeledMinors$-menor si y solo si todas dejan un $labeledMinors^star$-menor para algún $labeledMinors^star subset.eq labeledMinors$ de tamaño $g(edf(C), minors)$.]

// #align(horizon)[
// #lemma6
// #pause
// $labeledMinors$ corresponde a los _blocking sets_ en la literatura.
// #pause

// Generaliza el resultado para treedepth $arrow.double$ tuvimos que agregar el caso base para el $minors$-elimination forest.

// ]
// #speaker-note[
//   - La demostración tiene 20 páginas, contando las definiciones necesarias
//   - Encima le agregamos como 10 páginas más
// ]

// #slide[#align(center+horizon)[
//   #image("img/blocking-sets.jpg", width: 60%)
// ]
// ]

// == Paso 1: Reducir la cantidad de componentes
// #align(horizon)[
// Chequear si una componente $C$ de $G without X$ tiene una solución óptima que le pegue a todos los $labeledMinors^star$-menores en $C$ para todo $labeledMinors^star subset.eq labeledMinors$ de tamaño a lo sumo $g(eta, minors)$, y si pasa eso, sacarla.

// #pause
// *Problema:* igual puede quedar una banda de componentes.
// ]

// == ¿Y las otras componentes?
// #align(horizon)[
// *Observación clave 1:* Para toda solución óptima $Y$ de #Fdeletion en $G$, hay a lo sumo $|X|$ componentes $C$ en $G without X$ tales que el conjunto $Y inter C$ no es una solución óptima de #Fdeletion en $C$.

// // DIbujito de un grafo con muchas componentes que toma una solucion no optima en cada una 
// ]

// #slide[
// *Observación clave 2:* Si muchas ($O(|X|)$) componentes dejan los mismos fragmentos con una solución óptima, entonces agregar otra componente de ese tipo con su solución óptima no cambia nada.

// #align(center+horizon)[
//   #image("img/free-components.jpg", width: 50%)
// ]]

// == Paso 1: Reducir la cantidad de componentes
// #align(horizon)[
// Para cada subconjunto $labeledMinors^star subset.eq labeledMinors$ de tamaño a lo sumo $g(eta, minors)$, marcar como mucho $h(eta, minors) dot |X|$ componentes que dejen algún fragmento de $labeledMinors^star$ con todas las soluciones óptimas. Borrar el resto, y disminuir $k$ en $"OPT"(C)$ por cada $C$ borrada.
// ]

// ==
// #align(horizon)[
// #lemma6
// ]

// #focus-slide(background: white)[
  
// #align(center)[#image("img/base-case.png", width: 70%)]
// ]
// == Considerando un $labeledMinors$ chico: el caso base

// #let leaf = $sans("Hoja")$
// #let rest = $sans("Resto")$
// #slide[#align(horizon)[
//   // - poner foto de lo complejo que es el base case en realidad?
// #lemma([Caso base: $minors$-libre de menores (simplificado)])[ 
//   Sea $minors$ conexo y sea $labeledMinors$ que cumple las condiciones #{emoji.sparkles}_mágicas_ #{emoji.sparkles}. Para un grafo $G$ con separación $(leaf, S, rest)$, donde $G[leaf]$ es $minors$-minor-free, todas las soluciones óptimas de #Fdeletion en $G$ que dejan un $labeledMinors$-menor en $G[leaf union S]$ también dejan un $labeledMinors^star$-menor para algún $labeledMinors^star subset.eq labeledMinors$ de tamaño a lo sumo $g'(|S|, minors)$. 
// ]
// ]]

// #let breaker = $sans("Separador")$

// #slide[
// #align(horizon)[
// *Observación clave:* Toda solución óptima tiene a lo sumo $|S|$ vértices en $leaf$.
// #align(horizon+center)[
//   #image("img/better-take-S.jpg", width: 65%)
// ]
// ]]

// #slide[
// #align(horizon)[
//   1. Encontrar un conjunto chico $breaker$ que pegue a todos los $labeledMinors$-menores en $G[leaf union S]$.

//   2. Marcar una cantidad acotada de etiquetas en vértices de $G[leaf union S]$ para cada vértice $v in breaker$, de modo que si una solución evita $v$, entonces tiene que dejar un $labeledMinors$-menor usando solo etiquetas marcadas.
// ]
// ]


// == Resumen
// #align(horizon)[
//   + Reducir la cantidad de componentes a $poly(|X|)$.
//     #enum(numbering: "(i)",
//       enum.item[Detectar qué componentes en $G without X$ dejan un $labeledMinors^star$-menor para algún $labeledMinors^star subset.eq labeledMinors$ chico.],
//       enum.item[Marcar $h(eta, minors) dot |X|$ de ellas para cada $labeledMinors^star subset.eq labeledMinors$.],
//       enum.item[Tirar el resto de las $C$, bajando $k$ en OPT$(C)$ cada vez.]
//     )

//   + Reducir el tamaño de cada componente a $poly(|X|)$ agregando repetidamente a $X$ la raíz del bosque de eliminación de $minors$.
//   + Usar el kernel polinomial (aproximado) para #parameterize(Fdeletion, $k$) en cada componente.
// ]

== Lo que se viene #emoji.crystal
#align(horizon)[
- Dicotomías para $minors$ no biconexos.

- ¿Cotas inferiores para $minors$ no planares?
]

== Bibliografía
#bibliography(title: none, style: "iso-690-author-date", "references.bib")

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


