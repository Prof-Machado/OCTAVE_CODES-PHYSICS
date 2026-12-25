# Euler Direto (Explícito)

Resolve a EDO de 2ª ordem `y'' = -x`, reescrita como sistema de 1ª ordem:

```
y' = z
z' = -x
```

com condições iniciais `y(0) = a = 20` e `z(0) = 0`.

## Método

O método de Euler explícito avança a solução em cada passo `dx` usando só a
derivada no ponto atual:

```
y(i+1) = y(i) + dx * z(i)
z(i+1) = z(i) + dx * (-x(i))
```

É o integrador mais simples que existe (ordem 1): fácil de implementar, mas
o erro local cresce com `dx^2` e o erro acumulado com `dx`. Serve de
referência para comparar com métodos de ordem mais alta, como o
[`RUNGE_KUTTA`](../RUNGE_KUTTA/).

## Parâmetros do script

- `L = 1`, `n = 41` → `dx = L/(n-1) = 0.025`, malha fina o bastante pra o
  erro de Euler (ordem `dx`) ficar pequeno visualmente no gráfico.
- `a = 20` é o valor inicial de `y`; `z(1) = 0` corresponde a `y'(0) = 0`.

A solução exata do problema é `y(x) = -x^3/6 + C1*x + C2`, com `C2 = a` e
`C1 = 211/306` (ver dedução nas pastas de contorno, que resolvem a mesma
equação com condições diferentes).
