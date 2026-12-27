# **OCTAVE CODES - PHYSICS**
> Cálculos modelados nas matérias de Física Computacional I e II no software GNU Octave <br>
> FACULDADE DE FÍSICA | INSTITUTO DE CIENCIAS EXATAS E NATURAIS | **UFPA**

<p align="center">
  <img src="https://readme-typing-svg.herokuapp.com?size=30&duration=3000&color=0A66C2&center=true&vCenter=true&width=900&lines=FACFIS;ICEN;UNIVERSIDADE+FEDERAL+DO+PARÁ"/>
</p>


<p align="center">

<!-- PROJETO -->
<img src="https://img.shields.io/badge/Física%20Computacional-UFPA-0A66C2?style=for-the-badge" />
<img src="https://img.shields.io/badge/ICEN-Instituto%20de%20Ciências%20Exatas%20e%20Naturais-1E90FF?style=for-the-badge" />
<img src="https://img.shields.io/badge/Faculdade-de%20Física-004080?style=for-the-badge" />

<br>

<!-- STACK -->
<img src="https://img.shields.io/badge/GNU%20Octave-Ambiente%20Computacional-darkblue?style=for-the-badge&logo=gnu" />
<img src="https://img.shields.io/badge/Programação-Científica-green?style=for-the-badge" />
<img src="https://img.shields.io/badge/Cálculo-Numérico-orange?style=for-the-badge" />
<img src="https://img.shields.io/badge/Análise-de%20Dados-blueviolet?style=for-the-badge" />

<br>

<!-- CONTEXTO ACADÊMICO -->
<img src="https://img.shields.io/badge/Disciplina-Física%20Computacional%201-red?style=for-the-badge" />
<img src="https://img.shields.io/badge/Disciplina-Física%20Computacional%202-red?style=for-the-badge" />
<img src="https://img.shields.io/badge/Universidade-UFPA-blue?style=for-the-badge" />

<br>

<p align="center">

<img src="https://komarev.com/ghpvc/?username=Prof-Machado&label=Visualizações&color=0e75b6&style=for-the-badge" />

</p>


## Conteúdo

Os métodos estão agrupados por categoria. Cada pasta tem um `README.md`
próprio explicando o método, a equação resolvida e os parâmetros do
script.

### 1. EDO — Problema de Valor Inicial (`01_EDO_VALOR_INICIAL/`)

| Pasta | Método |
|---|---|
| [`EULER_DIRETO`](01_EDO_VALOR_INICIAL/EULER_DIRETO/) | Método de Euler explícito para EDO |
| [`RUNGE_KUTTA`](01_EDO_VALOR_INICIAL/RUNGE_KUTTA/) | Método de Runge-Kutta de 4ª ordem para EDO |
| [`RUNGE_KUTTA_SISTEMA`](01_EDO_VALOR_INICIAL/RUNGE_KUTTA_SISTEMA/) | Runge-Kutta para sistema acoplado de EDOs (oscilador harmônico) |

### 2. EDO — Problema de Valor de Contorno (`02_EDO_VALOR_CONTORNO/`)

| Pasta | Método |
|---|---|
| [`SHOOTING`](02_EDO_VALOR_CONTORNO/SHOOTING/) | Método do tiro para problema de contorno |
| [`EDO_FINITAS_DIRICHLET`](02_EDO_VALOR_CONTORNO/EDO_FINITAS_DIRICHLET/) | Diferenças finitas com condição de Dirichlet |
| [`EDO_FINITAS_ROBIN`](02_EDO_VALOR_CONTORNO/EDO_FINITAS_ROBIN/) | Diferenças finitas com condição de Robin |
| [`EDO_FEM`](02_EDO_VALOR_CONTORNO/EDO_FEM/) | Elementos finitos lineares 1D |

### 3. Integração Numérica (`03_INTEGRACAO_NUMERICA/`)

| Pasta | Método |
|---|---|
| [`INTEGRATION_NUMERICA`](03_INTEGRACAO_NUMERICA/INTEGRATION_NUMERICA/) | Integração numérica: retângulos, trapézios e Simpson |
| [`PONTO_MEDIO`](03_INTEGRACAO_NUMERICA/PONTO_MEDIO/) | Regra do ponto médio |
| [`TRAPEZIO`](03_INTEGRACAO_NUMERICA/TRAPEZIO/) | Regra do trapézio com tolerância (adaptativa) |
| [`GAUSS`](03_INTEGRACAO_NUMERICA/GAUSS/) | Quadratura de Gauss com 2 pontos |

### 4. Raízes de Equações Não Lineares (`04_RAIZES_EQUACOES_NAO_LINEARES/`)

| Pasta | Método |
|---|---|
| [`NEWTON_RAPHSON`](04_RAIZES_EQUACOES_NAO_LINEARES/NEWTON_RAPHSON/) | Newton-Raphson aplicado à equação de Kepler (órbitas) |
| [`BISSECAO`](04_RAIZES_EQUACOES_NAO_LINEARES/BISSECAO/) | Bisseção aplicada ao nível de energia do poço de potencial finito |

## Como rodar

```bash
octave 01_EDO_VALOR_INICIAL/RUNGE_KUTTA/RUNGE_KUTTA.m
```

## ⭐ Apoie o Projeto

Se você gostou:

```bash
⭐ Dê uma estrela no repositório
🍴 Faça um fork
```


<!-- REPOS -->
---

## Repositórios

| Área | Repositório | Descrição |
|---|---|---|
| Site e portfólio | [LINKSTREE](https://github.com/Prof-Machado/linkstree) | Site pessoal com os projetos OEFCI, ISS e KUBRIK |
| Física básica | [MOYSES-FISICA-1](https://github.com/Prof-Machado/MOYSES-FISICA-1) | Soluções do Curso de Física Básica 1 (Mecânica) |
| Física e matemática | [MATH-PHYSICS-CODE-PLOTS](https://github.com/Prof-Machado/MATH-PHYSICS-CODE-PLOTS) | Problemas resolvidos com código e gráfico |
| Física e matemática | [MATH-PHYSICS-JS-ANIMATIONS](https://github.com/Prof-Machado/MATH-PHYSICS-JS-ANIMATIONS) | Animações em HTML, CSS e JavaScript |
| Física e engenharia química | [PHYSICS-CHEMENG-SIMULATIONS-TABLES](https://github.com/Prof-Machado/PHYSICS-CHEMENG-SIMULATIONS-TABLES) | Simulações com animação e tabela de resultados |
| Física computacional | **OCTAVE_CODES-PHYSICS** (este) | Métodos numéricos em Octave |
| Física computacional | [MATHEMATICA_CODES_FUNCTIONS](https://github.com/Prof-Machado/MATHEMATICA_CODES_FUNCTIONS) | Funções em Wolfram Mathematica |
| HackaTruck MakerSpace | [Desafios-HackaTruck-MakerSpace](https://github.com/Prof-Machado/Desafios-HackaTruck-MakerSpace) | Aulas e desafios em Swift |
| HackaTruck MakerSpace | [Hacka.Nutri](https://github.com/Prof-Machado/Hacka.Nutri) | Aplicativo de saúde em Swift |
