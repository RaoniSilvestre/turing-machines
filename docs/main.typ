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

#let projeto(titulo, assinatura, definicao, img_path) = [
  = #titulo

  - *Assinatura:* #assinatura
  - *Definição:* #definicao

  #if img_path != none {
    figure(
      image(img_path, width: 85%),
      caption: [Diagrama da máquina principal --- #titulo],
    )
  }
]

#projeto(
  "F1: Sucessor ímpar do dobro",
  $f: NN -> NN$,
  $f(n) = 2n + 1$,
  "assets/F1.png",
)

== Ideia Geral

1. O cabeçote se move até o conteúdo da fita que representa o índice e troca os dois primeiros `1` por `X`.
2. Enquanto ainda houver `1` do lado direito do `#`, o cabeçote se move até o `#` e em seguida se move até o primeiro `1` mais à esquerda e o troca por `X`; após isso, o cabeçote se move até o primeiro elemento da tupla e o apaga.
3. Por fim, o cabeçote se move até o primeiro elemento da fita e apaga tudo que ficou à sua direita.

== Blocos e Símbolos Auxiliares

- *`:`*: Sua função é dividir o conteúdo da fita; do seu lado esquerdo fica a entrada, enquanto à sua direita fica a resposta em construção.

#pagebreak()

#projeto(
  "M1 - Multiplicação",
  $f: NN^2 -> NN$,
  $f(m, n) = m * n$,
  "assets/M1.png",
)

== Ideia Geral

1. Primeiramente toda entrada é percorrida até o final; em seguida é colocado o símbolo `:`, e a resposta será construída à direita desse símbolo.
2. Enquanto o multiplicador não possui um único `1`, o cabeçote se move até o `1` mais à direita do multiplicador e o troca por `X`.
  - Enquanto o multiplicando não possui apenas um único `1`, o cabeçote é movido até o `1` mais à esquerda do multiplicando e o troca por `X`; em seguida, o cabeçote se move até o último símbolo em branco à direita e o troca por `1`. Ao fim deste laço, todos os `X` do multiplicando são trocados por `1`.
3. Por fim, todo conteúdo à esquerda do `:` é apagado e o `:` é trocado por `1`.

== Blocos e Símbolos Auxiliares

- *`:`*: Sua função é dividir o conteúdo da fita; do seu lado esquerdo fica a entrada, enquanto à sua direita fica a resposta em construção.
- *`X`*: Sua função é servir como um marcador para os `1` indicando que foram "consumidos", além de ajudar no processo de restaurar o multiplicando.

#pagebreak()

#projeto(
  "D2 – i-ésima projeção numa tupla de racionais ",
  $f: NN_QQ times NN -> QQ$,
  $f(X, i) = X_i$,
  "assets/D2.png",
)

== Ideia Geral

1. O cabeçote se move até o conteúdo da fita que representa o índice e troca os dois primeiros `1` por `X`.
2. Enquanto ainda houver `1` do lado direito do `#`, o cabeçote se move até o `#` e em seguida se move até o primeiro `1` mais a esquerda e o troca por `X`, após isso o cabeçote se move até o primeiro elemento da tupla e o apaga.
3. Por fim, o cabeçote se move até o primeiro elemento da fita e apaga tudo que ficou à sua direita.

== Blocos e Símbolos Auxiliares

- *`X`*: Sua função é servir como um marcador para os `1` do índice indicando que foram "consumidos".
