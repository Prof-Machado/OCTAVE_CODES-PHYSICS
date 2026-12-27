# Bisseção

Complementa o [`NEWTON_RAPHSON`](../NEWTON_RAPHSON/) (que precisa de
derivada e boa aproximação inicial) com o método mais robusto possível:
exige só uma mudança de sinal, sem derivada, convergência linear mas
garantida.

## Problema: nível de energia do poço de potencial finito 1D

Em mecânica quântica, um poço de potencial finito de meia-largura `a` e
profundidade `V0` (unidades com `ħ²/2m = 1`) tem estados ligados pares
(função de onda simétrica) cuja energia `E` satisfaz:

```
sqrt(E) * tan(sqrt(E)*a) = sqrt(V0 - E),   0 < E < V0
```

O script usa a forma equivalente sem a tangente:

```
g(E) = sqrt(E)*sin(sqrt(E)*a) - sqrt(V0-E)*cos(sqrt(E)*a) = 0
```

que evita a singularidade de `tan` em `sqrt(E)*a = π/2` — um cuidado
numérico real, não só estético: perto desse ponto `tan` dispara e um
algoritmo ingênuo pode confundir a divergência com uma troca de sinal.

Diferente de `NEWTON_RAPHSON` (Kepler, uma única raiz óbvia), aqui há
**múltiplos níveis de energia possíveis** — cada um pede um intervalo
inicial diferente. Isso é exatamente onde bisseção (robusta, só precisa
do sinal) é mais segura que Newton (que pode escapar para o nível errado
se a aproximação inicial não for boa).

## Verificação

Sem forma fechada geral, mas dois testes objetivos:

1. **Resíduo**: o `E` encontrado satisfaz `|g(E)| < tol` (impresso pelo
   script) e está no intervalo físico `0 < E < V0`.
2. **Limite do poço infinito**: quando `V0 → ∞`, o estado fundamental
   deve tender a `E₁ = (π/(2a))²` (poço infinito, 1º estado par). Com
   `V0=20, a=1` a diferença é grande (poço raso, ligado fracamente); em
   testes à parte (fora do script, só para conferir a física) aumentar
   `V0` para 200, 2000, 20000, 200000 mostra o valor de `E` convergindo
   monotonicamente para `2.4674011...` = `(π/2)²`, confirmando que a
   equação e o método estão certos.

## Parâmetros

- `V0 = 20`, `a = 1`: poço raso o bastante para ter só 2 estados pares
  ligados (`E ≈ 1.64` e `E ≈ 13.89`), ilustrando bem o caso de múltiplas
  raízes.
- Intervalo `[0.01, 5]`: contém só a primeira raiz (`E ≈ 1.64`) — foi
  escolhido observando o gráfico de `g(E)` antes de rodar a bisseção,
  como o método exige.
