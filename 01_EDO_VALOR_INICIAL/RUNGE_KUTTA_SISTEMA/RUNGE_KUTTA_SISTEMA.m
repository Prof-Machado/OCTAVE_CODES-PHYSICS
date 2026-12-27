clc
clear
close all

% Oscilador harmonico y'' + w^2*y = 0, escrito como sistema acoplado:
%   y1' = y2
%   y2' = -w^2*y1
% (diferente do RUNGE_KUTTA.m escalar, aqui y2' depende de y1: acoplamento real)

w = 2*pi; y10 = 1; y20 = 0;
T = 2*pi/w; n = 401;

t = linspace(0, 2*T, n);
dt = t(2)-t(1);

y1 = zeros(1,n); y2 = zeros(1,n);
y1(1) = y10; y2(1) = y20;

for i=1:n-1
    k1a = y2(i);
    k1b = -w^2*y1(i);

    k2a = y2(i) + dt/2*k1b;
    k2b = -w^2*(y1(i) + dt/2*k1a);

    k3a = y2(i) + dt/2*k2b;
    k3b = -w^2*(y1(i) + dt/2*k2a);

    k4a = y2(i) + dt*k3b;
    k4b = -w^2*(y1(i) + dt*k3a);

    y1(i+1) = y1(i) + dt/6*(k1a+2*k2a+2*k3a+k4a);
    y2(i+1) = y2(i) + dt/6*(k1b+2*k2b+2*k3b+k4b);
end

% Solucao analitica fechada
y1_exata = y10*cos(w*t) + (y20/w)*sin(w*t);
y2_exata = -y10*w*sin(w*t) + y20*cos(w*t);

erro = max(abs(y1 - y1_exata));
E_inicial = 0.5*y2(1)^2 + 0.5*w^2*y1(1)^2;
E_final = 0.5*y2(end)^2 + 0.5*w^2*y1(end)^2;

printf("\n=== RUNGE_KUTTA_SISTEMA ===\n");
printf("Erro maximo vs solucao analitica: %.6e\n", erro);
printf("Energia inicial: %.6f | Energia final: %.6f\n", E_inicial, E_final);

figure
subplot(1,2,1)
plot(t, y1, 'ro', t, y1_exata, 'b', 'LineWidth', 2)
legend('RK4 numerico', 'Exata')
xlabel('t'); ylabel('y1(t)')
title('Posicao: numerico vs exato')
grid on

subplot(1,2,2)
plot(y1, y2, 'k')
xlabel('y1'); ylabel('y2')
title('Retrato de fase (elipse fechada)')
axis equal
grid on
