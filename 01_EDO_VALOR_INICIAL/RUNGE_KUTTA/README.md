# Runge-Kutta de 4ª ordem (RK4)

Mesma EDO do [`EULER_DIRETO`](../EULER_DIRETO/): `y'' = -x`, como sistema
`y' = z`, `z' = -x`, com `y(0) = 20` e `z(0) = 0`.

## Método

O RK4 estima a derivada em 4 pontos dentro de cada passo (início, dois no
meio, fim) e combina as inclinações numa média ponderada:

```
k1 = f(x(i))
k2 = f(x(i) + dx/2)   (usa k1)
k3 = f(x(i) + dx/2)   (usa k2)
k4 = f(x(i) + dx)     (usa k3)

y(i+1) = y(i) + dx*(k1 + 2*k2 + 2*k3 + k4)/6
```

aplicado a cada componente do sistema (`y` e `z`). O erro local é `O(dx^5)`
e o global `O(dx^4)`, bem melhor que o Euler explícito para o mesmo `dx`.

## Parâmetros do script

- Mesmos `a = 20`, `L = 1`, `n = 41` do Euler, de propósito: dá pra comparar
  diretamente a precisão dos dois métodos na mesma malha.
- Como `f(x,z) = (z, -x)` não depende de `y`, os `k`'s de `z` ficam simples
  (só dependem de `x`); isso é esperado para este problema específico, não
  uma simplificação do RK4 em geral.
