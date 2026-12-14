# turing-machines JFLAP

Repositório contendo implementações de Máquinas de Turing desenvolvidas no **JFLAP** para o trabalho prático da disciplina **Linguagens Formais e Autômatos (DIM0606)**.

---

## Máquinas Implementadas

| id | Problema | Definição | Máquina Principal |
| :--- | :--- | :--- | :--- | 
| **F1** | Sucessor ímpar do dobro | $f: \mathbb{N} \to \mathbb{N}, \quad f(n) = 2n + 1$ | `F1/F1.jff` | 
| **F2** | Subtração truncada | $f: \mathbb{N}^2 \to \mathbb{N}, \quad f(m, n) = \max(0, m - n)$ | `F2/main.jff` | 
| **M1** | Multiplicação | $f: \mathbb{N}^2 \to \mathbb{N}, \quad f(m, n) = m \cdot n$ | `M1/M1.jff` | 
| **M2** | Divisão inteira | $f: \mathbb{N}^2 \to \mathbb{N}, \quad f(m, n) = \lfloor m / n \rfloor$ | `M2/main.jff` | 
| **D1** | Mínimo de uma tupla de inteiros | $f: N_{\mathbb{Z}} \to \mathbb{Z}, \quad f(X) = \min(X)$ | `D1/main.jff` | 
| **D2** | $i$-ésima projeção em tupla de racionais | $f: \mathbb{N}_{\mathbb{Q}} \times \mathbb{N} \to \mathbb{Q}, \quad f(X, i) = X_i$ | `D2/D2.jff` |

---

## Estrutura do Repositório

```text
turing-machines/
├── D1/                 # Mínimo em tupla de inteiros
├── D2/                 # Projeção em tupla de racionais
├── F1/                 # Sucessor ímpar do dobro
├── F2/                 # Subtração truncada
├── M1/                 # Multiplicação
├── M2/                 # Divisão inteira
├── docs/
│   └── relatorio.pdf   # Relatório do trabalho 
```
---

## Integrantes

- **Raoni Silva**
- **Thiago Freire**
- **Gabriel Carvalho**
- **Heitor Campos**
- **Francisco Gabriel**
- **Alexandre Ribeiro**