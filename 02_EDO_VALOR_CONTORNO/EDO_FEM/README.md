# Elementos Finitos Lineares 1D (FEM)

Resolve o mesmo problema de contorno das pastas de diferenças finitas,
`y'' = -x` em `[0,1]`, `y(0) = a = 20`, `y(1) = b = 3140/153`, mas pela
formulação de elementos finitos (forma fraca) em vez de diferenças.

## Método

Cada subintervalo `[x_i, x_{i+1}]` é um elemento linear. A matriz de
rigidez local

```
Ke = (1/dx) * [1 -1; -1 1]
```

vem da integral `∫ φ_i' φ_j' dx` das funções de forma lineares (hat
functions), e o vetor de carga local

```
Fe = dx/2 * [x_i; x_{i+1}]
```

vem de `∫ φ_i * f(x) dx` com `f(x) = x` (aproximação trapezoidal nos nós).
As matrizes locais são somadas ("assembly") na matriz global `K` e vetor
`F`; depois impõem-se as condições de Dirichlet zerando a linha do nó de
contorno e fixando o valor (`K(1,:)=0; K(1,1)=1; F(1)=a`, igual na ponta
direita).

## Verificação da solução exata usada no script

Mesma equação e mesmas condições de contorno do caso Dirichlet por
diferenças finitas, então a solução exata é a mesma:
`y = -x^3/6 + C1*x + C2`, com `C2 = 20` e `C1 = 211/306` — já verificado
à mão e com Python em [`EDO_FINITAS_DIRICHLET/README.md`](../EDO_FINITAS_DIRICHLET/README.md).

## Parâmetros do script

- `n = 41` nós / `n-1 = 40` elementos lineares, mesma resolução das demais
  pastas de contorno, pra comparar o erro do FEM com o das diferenças
  finitas na mesma malha.
