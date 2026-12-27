clc
clear
close all

% Poco de potencial finito 1D (unidades com hbar^2/2m = 1), meia-largura a,
% profundidade V0. Estados pares (funcao de onda simetrica) existem para
% E em (0,V0) que satisfazem:
%   sqrt(E)*tan(sqrt(E)*a) = sqrt(V0-E)
% Reescrita sem a tangente (evita a singularidade de tan em sqrt(E)*a=pi/2):
%   g(E) = sqrt(E)*sin(sqrt(E)*a) - sqrt(V0-E)*cos(sqrt(E)*a) = 0

V0 = 20; a = 1;
g = @(E) sqrt(E)*sin(sqrt(E)*a) - sqrt(V0-E)*cos(sqrt(E)*a);

% Intervalo do estado fundamental (1o zero de g, escolhido observando o
% grafico de g(E) em (0,V0) - ha troca de sinal unica nesse intervalo)
lo = 0.01; hi = 5;
tol = 1e-8; max_it = 100;

if g(lo)*g(hi) > 0
    error('Intervalo sem troca de sinal - escolha outro [lo,hi]');
end

for it=1:max_it
    mid = (lo+hi)/2;
    if abs(g(mid)) < tol || (hi-lo)/2 < tol
        break
    end
    if g(lo)*g(mid) < 0
        hi = mid;
    else
        lo = mid;
    end
end

E_fundamental = mid;

printf("\n=== BISSECAO (poco de potencial finito) ===\n");
printf("Iteracoes: %d\n", it);
printf("E fundamental encontrado: %.8f\n", E_fundamental);
printf("Residuo |g(E)|: %.3e\n", abs(g(E_fundamental)));

% Verificacao: no limite V0 -> infinito, E_fundamental deve tender a
% (pi/(2a))^2 (poco infinito, 1o estado par)
E_inf = (pi/(2*a))^2;
printf("Limite poco infinito (pi/2a)^2: %.6f\n", E_inf);
printf("Diferenca (esperada grande p/ V0 finito): %.6f\n", E_inf - E_fundamental);

Es = linspace(0.01, V0-0.01, 500);
plot(Es, g(Es), 'b', 'LineWidth', 1.5)
hold on
plot(E_fundamental, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r')
plot([0.01, V0-0.01], [0 0], 'k--')
xlabel('E'); ylabel('g(E)')
title('Bissecao: raiz = nivel de energia do estado fundamental (par)')
legend('g(E)', 'Raiz encontrada')
grid on
