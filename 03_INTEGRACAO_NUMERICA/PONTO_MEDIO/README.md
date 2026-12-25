# Regra do Ponto Médio

Calcula `∫₀³ (2 + 3x²) dx` aproximando cada faixa `[x_i, x_i+h]` por um
retângulo cuja altura é `f` avaliada no **ponto médio** da faixa
(`x_i + h/2`), não na ponta como no Riemann simples.

## Método

```
I ≈ h * Σ f(a + (i+0.5)*h),   i = 0..N-1
```

O ponto médio é mais preciso que o retângulo de ponta (ordem `O(h²)` por
faixa, igual ao trapézio) porque os erros de cada lado da parábola que
passa pelo ponto médio se cancelam parcialmente.

## Verificação do valor exato

`∫₀³ (2+3x²)dx = 6+27 = 33` — mesma conta de
[`INTEGRATION_NUMERICA`](../INTEGRATION_NUMERICA/), confere com
`exato = 33`.

## Parâmetros do script

- `N = 32` subintervalos: qualquer `N` serve para o ponto médio (não tem
  a restrição de paridade do Simpson); `N=32` dá `h = 3/32`, malha fina o
  bastante pra erro pequeno.
