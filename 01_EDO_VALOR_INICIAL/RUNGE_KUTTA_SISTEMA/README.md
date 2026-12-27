# Runge-Kutta 4ª ordem para sistema acoplado de EDOs

Resolve o oscilador harmônico `y'' + w²y = 0` escrito como sistema de 1ª
ordem:

```
y1' = y2
y2' = -w² * y1
```

Diferente do [`RUNGE_KUTTA`](../RUNGE_KUTTA/), onde `z' = -x` não depende
de `y` (as duas equações não se realimentam), aqui `y2'` depende de `y1` e
vice-versa — é um acoplamento genuíno, que exige tratar `y1,y2` como um
vetor de estado dentro dos 4 estágios do RK4.

## Verificação

A solução é fechada e exata:

```
y1(t) = y10*cos(wt) + (y20/w)*sin(wt)
y2(t) = -y10*w*sin(wt) + y20*cos(wt)
```

O script compara a saída numérica com essa fórmula ponto a ponto (erro
máximo da ordem de `1e-7` para `w=2π`, `n=401` pontos em 2 períodos) e
também imprime a energia mecânica `E = y2²/2 + w²y1²/2`, que deve
permanecer praticamente constante ao longo da integração — RK4 não
conserva energia exatamente, mas o erro de truncamento é pequeno o
suficiente para não ser visível no gráfico.

## Gráficos

- `y1(t)` numérico sobreposto à solução exata.
- Retrato de fase `y2` vs `y1`, que deve ser uma elipse fechada — tipo de
  gráfico que nenhum outro método do repositório mostra até aqui.

## Parâmetros

- `w = 2π` (período `T=1`), `y10=1`, `y20=0`: oscilador partindo do
  repouso com amplitude 1.
- `n=401` pontos em `2T`: 2 períodos completos, o bastante para ver o
  retrato de fase fechar sem acumular erro de truncamento visível.
