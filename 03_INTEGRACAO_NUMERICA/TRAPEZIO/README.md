# Regra do Trapézio Adaptativa

Calcula `∫₀³ (2 + 3x²) dx` pela regra do trapézio, dobrando o número de
subintervalos `N` até a diferença entre duas estimativas sucessivas ficar
abaixo da tolerância (`tol = 1e-6`).

## Método

```
I = h * ( (f(a)+f(b))/2 + Σ_{i=2}^{N} f(x_i) )
```

A cada iteração `N` dobra (`N = N*2`); o laço para quando
`|I_novo - I_antigo| < tol`, um critério de parada por convergência (em
vez de fixar `N` de antemão, como nas outras pastas de integração) — útil
quando não se sabe de antemão quantos pontos bastam pra atingir a precisão
desejada.

## Verificação do valor exato

Mesma função e mesmo intervalo de
[`INTEGRATION_NUMERICA`](../INTEGRATION_NUMERICA/):
`∫₀³(2+3x²)dx = 33`. O script não imprime o erro contra esse valor, mas
converge para ele (a regra do trapézio é exata para polinômios de grau 1;
aqui o erro vem só do termo `3x²`, que cai como `O(h²)` e é varrido pelo
refinamento adaptativo).

## Parâmetros do script

- `N` parte de 2 e dobra até convergir — não é um parâmetro fixo, é o
  próprio objetivo do método adaptativo.
