# Diferenças Finitas com Condição de Dirichlet

Resolve `y'' = -x` em `[0, 1]`, com `y(0) = a = 20` e `y(1) = b = 3140/153`
(as duas condições de Dirichlet, valor fixo nas duas pontas).

## Método

Aproxima a segunda derivada pela diferença central:

```
y''(x_i) ≈ (V(i-1) - 2V(i) + V(i+1)) / dx^2
```

e monta o sistema linear `K*V = d` só para os nós internos (os de ponta já
são conhecidos: `V(1)=a`, `V(n)=b`). `K` é tridiagonal com `-2` na
diagonal e `1` nas vizinhas; o vetor `d` carrega `-dx^2*f(x)` e absorve as
condições de contorno nos dois extremos (`d(1) -= a`, `d(n-2) -= b`).

## Verificação da solução exata usada no script

A solução analítica de `y'' = -x` é `y = -x^3/6 + C1*x + C2`.

- `y(0) = C2 = a = 20` ✓ (conferido à mão)
- `y(1) = -1/6 + C1 + 20 = b = 3140/153` ⟹
  `C1 = 3140/153 - 20 + 1/6 = 211/306 ≈ 0.689542`

O valor `C1 = 211/306` escrito no script bate exatamente com essa conta
(verificado também numericamente com Python: `3140/153 - 20 + 1/6 == 211/306`
a menos de erro de ponto flutuante).

## Parâmetros do script

- `n = 41` nós, malha igual à usada nos métodos de PVI, pra comparar erro
  entre as abordagens no mesmo `dx`.
