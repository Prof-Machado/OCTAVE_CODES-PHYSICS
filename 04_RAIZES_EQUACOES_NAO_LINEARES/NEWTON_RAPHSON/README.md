# Newton-Raphson (Equação de Kepler)

Resolve a equação de Kepler `M = E - e*sin(E)` para a anomalia excêntrica
`E`, dada a anomalia média `M` e a excentricidade orbital `e`. É uma
equação transcendente sem solução fechada — o exemplo clássico de física
computacional para métodos de raízes.

## Método

Newton-Raphson aproxima a raiz de `f(E) = E - e*sin(E) - M` iterando

```
E_novo = E - f(E)/f'(E),   f'(E) = 1 - e*cos(E)
```

a partir de um chute inicial. Convergência quadrática perto da raiz
(número de dígitos corretos dobra a cada iteração), desde que o chute
inicial esteja razoavelmente próximo e `f'(E) ≠ 0`.

## Parâmetros do script

- `e = 0.1` (excentricidade moderada, órbita bem elíptica mas longe da
  parabólica) e `M = 1.0` rad são só valores ilustrativos da equação de
  Kepler; qualquer `0 ≤ e < 1` e `M` real funcionam.
- Chute inicial `E = M`: boa aproximação para `e` pequeno, já que
  `E ≈ M + e*sin(M)` para excentricidades baixas.
- `tol = 1e-10` e `max_it = 50`: a convergência quadrática faz o método
  atingir essa tolerância em poucas iterações (tipicamente menos de 10
  para `e=0.1`); `max_it` é só uma salvaguarda contra loop infinito.
