# Quadratura de Gauss-Legendre (2 pontos)

Calcula `∫₀³ (2 + 3x²) dx` pela quadratura gaussiana de 2 pontos, que usa
só duas avaliações da função — muito menos que os métodos de malha fixa
das outras pastas — e ainda assim é exata aqui.

## Método

1. Muda a variável de `[a,b]` para `[-1,1]`: `g(t) = f((b-a)/2*t + (a+b)/2)`.
2. Avalia `g` nos nós de Gauss-Legendre de 2 pontos,
   `t = ±1/√3`, com pesos `w1=w2=1`.
3. `I = (b-a)/2 * (w1*g(t1) + w2*g(t2))`.

A quadratura de Gauss-Legendre com `k` pontos é exata para polinômios de
grau até `2k-1`. Com `k=2`, isso cobre grau até 3 — e `f(x)=2+3x²` é grau
2, por isso o erro aqui é só o de arredondamento de ponto flutuante, não
erro de método.

## Verificação do valor exato

`∫₀³(2+3x²)dx = 33`, mesma conta das demais pastas de integração.

## Parâmetros do script

- 2 pontos (`t1,t2 = ∓1/√3`, `w1=w2=1`) é o mínimo necessário para integrar
  exatamente um polinômio de grau 2; é a escolha natural pra ilustrar o
  método com o menor número de avaliações possível.
