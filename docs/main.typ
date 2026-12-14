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
  "F2 - Subtração truncada",
  $f: NN^2 -> NN$,
  $f(m, n) = cases(m - n & "se" m >= n, 0 & "caso contrário")$,
  "assets/F2.png",
)

== Ideia Geral

A máquina recebe $1^(m+1)\#1^(n+1)$ na fita e consome pares de `1`s das extremidades em direção ao separador `#`, sem necessidade de símbolos auxiliares:

1. O bloco `ir_fim_direita` move o cabeçote até o símbolo não-branco mais à direita.
  - Se lê `1` (ainda há unidades em $n$), apaga-o (`□`), move uma posição à esquerda e aciona `voltar_inicio`.
  - Se lê `#` ($n$ terminou primeiro, logo $m >= n$), substitui `#` por `1` (garantindo a codificação $1^((m - n) + 1)$), aciona `voltar_inicio` para posicionar o cabeçote no `1` mais à esquerda e encerra no estado final.
2. Ao retornar pelo bloco `voltar_inicio`, o cabeçote lê o símbolo mais à esquerda:
  - Se lê `1` (ainda há unidades em $m$), apaga-o (`□`), move uma posição à direita e retorna a `ir_fim_direita`, repetindo o laço.
  - Se lê `#` ($m$ terminou primeiro, logo $m < n$), substitui `#` por `1` (representando $0$), move à direita e aciona `apagar_resto_dir` para limpar os `1`s restantes de $n$, encerrando com o cabeçote sobre o único `1` da fita.

== Blocos e Símbolos Auxiliares

- *`ir_fim_direita`*:
  - *Condição:* Cabeçote posicionado sobre qualquer símbolo não-branco (`1` ou `#`).
  - *Resultado:* Fita inalterada; cabeçote posicionado sobre o símbolo não-branco mais à direita.
  - *Funcionamento:* Avança para a direita sobre `1` e `#` até encontrar branco (`□`), recuando uma célula à esquerda.
- *`voltar_inicio`*:
  - *Condição:* Cabeçote posicionado sobre qualquer símbolo não-branco (`1` ou `#`).
  - *Resultado:* Fita inalterada; cabeçote posicionado sobre o símbolo não-branco mais à esquerda.
  - *Funcionamento:* Recua para a esquerda sobre `1` e `#` até encontrar branco (`□`), avançando uma célula à direita.
- *`apagar_resto_dir`*:
  - *Condição:* Cabeçote posicionado imediatamente à direita do `1` que substituiu o `#` (sobre `1` ou `□`).
  - *Resultado:* Todos os `1`s à direita são apagados; cabeçote posicionado sobre o único `1` restante na fita.
  - *Funcionamento:* Percorre a fita para a direita substituindo `1` por `□` até encontrar `□`; em seguida, recua para a esquerda sobre os brancos até parar (`S`) sobre o `1`.
- *Símbolos auxiliares:* Nenhum.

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
  "M2 - Divisão inteira",
  $f: NN^2 -> NN$,
  $f(m, n) = floor(m / n)$,
  "assets/M2.png",
)

== Ideia Geral

1. O bloco `prepara` apaga o primeiro `1` do dividendo, avança até o divisor após `#`, marca um `1` com `S` e anexa um novo `#` ao final da fita seguido de `1` (preparando o espaço do quociente).
2. Em loop, `subtrai_divisor` percorre até `S`, marca um `1` do divisor com `X`, volta à esquerda até o branco e marca um `1` do dividendo com `Y`; ao completar um grupo do divisor, `anexa_um` escreve um `1` no fim da fita e `restaura_divisor` retorna os `X` do divisor para `1`.
3. Quando não há mais `1`s suficientes no divisor (ou quando o dividendo se esgota), `ir_inicio` retorna ao início da fita e `apaga_arg` remove os argumentos iniciais até chegar ao quociente final.

== Blocos e Símbolos Auxiliares

- *`prepara`*: Configura a fita inicial apagando um `1` do dividendo, marcando o início do divisor com `S` e criando o delimitador `#` e o primeiro `1` do quociente no fim da fita.
- *`subtrai_divisor`*: Consome um `1` do divisor marcando-o com `X` e pareia com um `1` do dividendo marcando-o com `Y`, repetindo até completar o divisor ou esgotar o dividendo/divisor.
- *`anexa_um`*: Avança até o fim da fita e escreve `1` para incrementar o quociente quando uma subtração completa ocorre.
- *`restaura_divisor`*: Retorna para a esquerda convertendo os marcadores `X` de volta em `1` para permitir novas subtrações.
- *`ir_inicio`*: Move o cabeçote para a esquerda até o branco e avança uma casa à direita para o início da fita.
- *`apaga_arg`*: Apaga símbolos da fita até o `#` (avançando uma posição após ele) para limpar os argumentos intermediários ao final.
- *`S`*: Marca o `1` inicial do divisor e delimita a região do divisor durante as rodadas de subtração.
- *`X`*: Marca temporariamente cada `1` consumido do divisor durante uma rodada, sendo restaurado para `1` em seguida.
- *`Y`*: Marca cada `1` do dividendo já pareado/consumido durante o processo de divisão.



#pagebreak()

#projeto(
  "D1 - Busca mínima numa tupla de inteiros",
  $f: N_ZZ -> ZZ$,
  $f(X) = min(X)$,
  "assets/D1.png",
)

== Ideia Geral

1. O cabeçote lê o primeiro elemento da tupla usando `prox_num`; se não houver mais elementos após ele (fim da fita), a máquina retorna ao início com `ir_inicio` e encerra em `qf`.
2. Caso exista um próximo elemento, `ir_inicio` reposiciona o cabeçote no início e o bloco `comparar` confronta os dois primeiros inteiros da tupla levando em conta os sinais (`+` ou `-`) e a magnitude em unário, escrevendo `G` (maior), `L` (menor) ou `E` (igual) à esquerda do primeiro número.
3. De acordo com o resultado da comparação e os sinais dos operandos, `apaga_primeiro` ou `apaga_segundo` elimina o maior elemento da fita (usando `andar_dir_X` para deslocar o primeiro número sobre o espaço apagado quando necessário), repetindo o ciclo até restar apenas o menor inteiro.

== Blocos e Símbolos Auxiliares

- *`prox_num`*: Percorre um inteiro a partir de seu sinal (`+` ou `-`) até alcançar o delimitador `,` ou o espaço em branco ao final da fita.
- *`ir_inicio`*: Move o cabeçote para a esquerda até o primeiro espaço em branco e avança uma casa para o início do conteúdo da fita.
- *`comparar`*: Compara a quantidade de `1`s dos dois primeiros números marcando-os com `A`, restaura os `1`s ao final e escreve à esquerda do primeiro elemento `G` (primeiro maior), `L` (primeiro menor) ou `E` (iguais).
- *`apaga_primeiro`*: Apaga o sinal, todos os `1`s e o separador `,` do primeiro número da fita, posicionando o cabeçote no início do elemento seguinte.
- *`apaga_segundo`*: Substitui o separador `,` e o segundo número por `X` e aciona `andar_dir_X` para deslocar o primeiro número para a direita, eliminando o segundo argumento sem deixar lacunas.
- *`andar_dir_X`*: Desloca o sinal e os `1`s do primeiro número sobre as posições marcadas com `X`, removendo os marcadores ao final.
- *`A`*: Marca temporariamente os `1`s já pareados durante a comparação de magnitude no bloco `comparar`.
- *`G`, `L`, `E`*: Indicam o resultado da comparação de magnitude entre os dois primeiros elementos (maior, menor ou igual, respectivamente), sendo apagados logo em seguida.
- *`X`*: Preenche temporariamente a região do segundo número apagado para guiar o deslocamento do primeiro número à direita.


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
