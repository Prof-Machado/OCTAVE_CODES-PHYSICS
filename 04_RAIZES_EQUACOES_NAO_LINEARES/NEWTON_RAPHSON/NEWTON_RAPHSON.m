clc
clear
close all

% Equação de Kepler: M = E - e*sin(E)
% Dado o anomalia média M e a excentricidade e, encontra a anomalia
% excêntrica E por Newton-Raphson. Não tem solução fechada: é o
% exemplo clássico de física computacional pra esse método.

e = 0.1;
M = 1.0;

f  = @(E) E - e*sin(E) - M;
fp = @(E) 1 - e*cos(E);

E = M;
tol = 1e-10;
max_it = 50;

for it = 1:max_it
    fE = f(E);
    E_novo = E - fE/fp(E);
    printf("it %2d: E = %.10f  residuo = %.3e\n", it, E, fE);
    if abs(E_novo - E) < tol
        E = E_novo;
        break
    end
    E = E_novo;
end

printf("\n=== NEWTON-RAPHSON (equação de Kepler) ===\n");
printf("E convergido: %.10f\n", E);
printf("Residuo final |E - e*sin(E) - M|: %.3e\n", abs(f(E)));
