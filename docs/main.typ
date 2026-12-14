#set page(margin: 2cm)
#set text(font: "New Computer Modern", size: 11pt, lang: "pt")
#set heading(numbering: "1.1.")
#set par(justify: true)

#align(center)[
  #text(size: 16pt, weight: "bold")[Computando Funções com Máquinas de Turing no JFLAP]

  #v(0.2em)
  Linguagens Formais e Autômatos --- DIM0606
  #v(0.2em)
  Relatório do Trabalho Prático

  #v(0.8em)
  Integrantes: Raoni Silva, Thiago Freire, Gabriel Carvalho, Heitor Campos, Francisco Gabriel, Alexandre
]

#v(1em)

#let projeto(titulo, assinatura, definicao, dominio_info, img_path) = [
  = #titulo

  - *Assinatura:* #assinatura
  - *Definição:* #definicao
  - *Análise de Domínio:* #dominio_info

  #if img_path != none {
    figure(
      image(img_path, width: 85%),
      caption: [Diagrama da máquina principal --- #titulo],
    )
  }
]

= Introdução e Convenções Adotadas
Resumo do trabalho e confirmação das convenções obrigatórias da disciplina (MT determinística de fita única, codificações, fita limpa ao final e cabeçote na posição mais à esquerda)[cite: 1, 2].

#pagebreak()

// --- FÁCIL ---
#projeto(
  "Projeto Fácil: F2 - Subtração Truncada",
  $f: NN^2 -> NN$,
  $f(m, n) = cases(m - n & "se " m >= n, 0 & "senão")$,
  "Total em NN^2.",
  "assets/F1.png",
)

== Ideia Geral e Pseudocódigo
Seu texto e pseudocódigo aqui...

== Blocos e Símbolos Auxiliares
Sua tabela de blocos, símbolos e complexidade aqui...

#pagebreak()

// --- MÉDIO ---
#projeto(
  "Projeto Médio: M2 - Divisão Inteira",
  $f: NN^2 -> NN$,
  $f(m, n) = floor(m / n)$,
  "Parcial (indefinida para n = 0).",
  none,
)

== Ideia Geral e Pseudocódigo
Seu texto e pseudocódigo aqui...

#pagebreak()

// --- DIFÍCIL ---
#projeto(
  "Projeto Difícil: D1 - Busca Mínima numa Tupla de Inteiros",
  $f: N_ZZ -> ZZ$,
  $f(X) = min(X)$,
  "Total sobre N_ZZ.",
  "assets/F1.png",
)

== Ideia Geral e Pseudocódigo
Seu texto e pseudocódigo aqui...
