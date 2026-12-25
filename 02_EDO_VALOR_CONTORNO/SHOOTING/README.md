# Método do Tiro (Shooting Method)

Resolve o problema de contorno `y'' = -x`, `y(0) = a = 20`,
`y(1) = b = 3140/153`, transformando-o numa sequência de problemas de
valor inicial.

## Método

Um problema de contorno (valor dado nas duas pontas) não dá pra integrar
direto como um PVI (que só precisa de condições em um ponto). O tiro
contorna isso "chutando" a inclinação inicial `z(0) = y'(0)` e integrando
pra frente (aqui com Euler); o valor de `y` obtido em `x=1` é comparado com
o alvo `b`.

A correção da inclinação usa a **secante** entre dois chutes (`s1`, `s2`):

```
s = s2 - (y2(fim) - b) * (s2 - s1) / (y2(fim) - y1(fim))
```

já que `y(1)` é função linear de `z(0)` para uma EDO linear como esta — por
isso a secante converge em uma única correção de verdade (o laço de 20
iterações é folga de sobra, não necessidade).

## Parâmetros do script

- `s1 = 0`, `s2 = 10` são só dois chutes iniciais distintos; qualquer par
  diferente funcionaria, pois o problema é linear.
- `n = 41` casa com a malha usada no Euler/RK4, pra comparação direta.
