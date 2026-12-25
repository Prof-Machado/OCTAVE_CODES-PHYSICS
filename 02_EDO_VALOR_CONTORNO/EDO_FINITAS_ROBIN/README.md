# Diferenças Finitas com Condição de Robin

Resolve `y'' = -x` em `[0, 1]`, com `y(0) = a = 20` (Dirichlet, ponta
esquerda) e, na ponta direita, a condição de Robin (mista):

```
alf * y'(1) + bet * y(1) = gam,   alf = 100, bet = 2, gam = 60
```

## Método

Igual à versão Dirichlet nos nós internos (diferença central pra `y''`),
mas no nó da direita não há valor de `y` conhecido — só a combinação de
`y` e `y'`. A saída é o **nó fantasma** `V(n+1)`: aproxima-se
`y'(1) ≈ (V(n+1) - V(n-1)) / (2dx)`, substitui-se na condição de Robin pra
isolar `V(n+1)` em função de `V(n-1)` e `V(n)`, e essa expressão entra na
equação de diferenças finitas do último nó — por isso a última linha de
`K` tem `2` na posição `(n-1,n-2)` (em vez de `1`, pelo fator 2 do nó
fantasma) e o termo `2*dx*bet/alf` na diagonal.

## Verificação da solução exata usada no script

Com `y = -x^3/6 + C1*x + C2`, `C2 = a = 20` (mesma condição à esquerda).
Aplicando a condição de Robin em `x=1`:

```
alf*(C1 - 1/2) + bet*(C1 - 1/6 + 20) = gam
```

Isolando `C1` com `alf=100, bet=2, gam=60`:

```
C1 = (gam + alf/2 + bet/6 - 20*bet) / (alf + bet) = 211/306 ≈ 0.689542
```

Conferido à mão e com Python (frações exatas): o resultado bate com o
`C1 = 211/306` escrito no script. Não é coincidência de cópia do
Dirichlet — é porque os parâmetros `alf, bet, gam` foram escolhidos
exatamente para reproduzir a mesma solução analítica do caso Dirichlet,
isolando o efeito da condição de contorno no erro numérico.

## Parâmetros do script

- `alf = 100`, `bet = 2`, `gam = 60`: ver dedução acima — resultam no mesmo
  `C1` do caso Dirichlet.
- `n = 41`, mesma malha das outras pastas de contorno.
