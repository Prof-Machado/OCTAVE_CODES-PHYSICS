# Integração Numérica: Riemann, Trapézio e Simpson

Calcula `∫ v(t) dt` de `t=0` a `t=3`, com `v(t) = 2 + 3t²`, pelos três
métodos clássicos de quadratura, comparando o erro de cada um contra o
valor exato.

## Métodos

- **Soma de Riemann** (ponto à esquerda): `Σ v(t_i) * Δt`.
- **Trapézio**: `Σ (v(t_i) + v(t_{i+1}))/2 * Δt` — aproxima cada faixa por
  um trapézio em vez de um retângulo.
- **Simpson (1/3)**: usa parábolas a cada 2 subintervalos,
  `Σ (v_{2i-1} + 4v_{2i} + v_{2i+1}) * Δt/3`; exata para polinômios até
  grau 3, por isso reproduz o valor exato aqui (`v` é grau 2).

## Verificação do valor exato

`∫₀³ (2 + 3t²) dt = [2t + t³]₀³ = 6 + 27 = 33` — conferido à mão e bate
com `exato = 33` no script.

## Parâmetros do script

- `N = 33` pontos (32 subintervalos): precisa ser ímpar número de nós
  (par de subintervalos) para o Simpson fechar os pares `(2i-1, 2i, 2i+1)`
  sem sobrar; `N=33` satisfaz isso (`N-1=32` é par).
