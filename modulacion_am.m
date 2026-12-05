% =========================================================================
% ACTIVIDAD FORMATIVA 4: SISTEMA DE MODULACIÓN EN AMPLITUD (AM)
% =========================================================================
clear; clc; close all;

% =========================================================================
% 1. DEFINICIÓN DE PARÁMETROS Y SEÑAL DE ENTRADA (MENSAJE)
% =========================================================================
fs = 10000;                 % Frecuencia de muestreo (Hz)
T = 0.05;                   % Duración de la simulación (segundos)
t = 0 : 1/fs : T - 1/fs;    % Vector de tiempo

fm = 100;                   % Frecuencia de la señal mensaje (100 Hz)
Am = 1.0;                   % Amplitud de la señal mensaje
mensaje = Am * cos(2 * pi * fm * t);

% =========================================================================
% 2. IMPLEMENTACIÓN DE LA MODULACIÓN AM (PORTADORA Y MODULACIÓN)
% =========================================================================
fc = 1000;                  % Frecuencia de la portadora (1000 Hz)
Ac = 1.0;                   % Amplitud de la portadora
m = 0.8;                    % Índice de modulación (0 < m <= 1 evita distorsión)

portadora = Ac * cos(2 * pi * fc * t);
% Ecuación estándar de AM: s(t) = Ac * [1 + m * (mensaje/Am)] * cos(2*pi*fc*t)
am_modulada = Ac * (1 + m * (mensaje / Am)) .* cos(2 * pi * fc * t);
envolvente = Ac * (1 + m * (mensaje / Am));

% =========================================================================
% 3. ANÁLISIS EN EL DOMINIO DE LA FRECUENCIA (TRANSFORMADA DE FOURIER)
% =========================================================================
N = length(am_modulada);
Y = fft(am_modulada);
P2 = abs(Y / N);
P1 = P2(1 : floor(N/2) + 1);
P1(2 : end-1) = 2 * P1(2 : end-1);
frecuencias = fs * (0 : floor(N/2)) / N;

% =========================================================================
% 4. ESCENARIOS: RUIDO, DISTORSIÓN Y ATENUACIÓN
% =========================================================================
% A) Ruido Blanco Gaussiano (AWGN)
rng(42); % Semilla para reproducibilidad
potencia_ruido = 0.3;
ruido = potencia_ruido * randn(size(t));
am_con_ruido = am_modulada + ruido;

% B) Distorsión por Sobremodulación (índice m > 1)
m_distorsion = 1.5;
am_distorsionada = Ac * (1 + m_distorsion * (mensaje / Am)) .* cos(2 * pi * fc * t);

% C) Atenuación (pérdida de amplitud en el canal de transmisión)
factor_atenuacion = 0.3;
am_atenuada = factor_atenuacion * am_modulada;

% =========================================================================
% 5. VISUALIZACIÓN DE RESULTADOS
% =========================================================================
figure('Name', 'Análisis de Modulación AM', 'NumberTitle', 'off', 'Position', [100, 100, 1200, 800]);
sgtitle('Análisis de Sistema de Modulación en Amplitud (AM)', 'FontSize', 14, 'FontWeight', 'bold');

% Gráfica 1: Señal Mensaje (Tiempo)
subplot(3, 2, 1);
plot(t * 1000, mensaje, 'b', 'LineWidth', 1.2);
title('1. Señal de Entrada / Mensaje (Dominio del Tiempo)');
xlabel('Tiempo (ms)');
ylabel('Amplitud (V)');
grid on;

% Gráfica 2: Señal Modulada AM (Tiempo)
subplot(3, 2, 2);
plot(t * 1000, am_modulada, 'g'); hold on;
plot(t * 1000, envolvente, 'r--', 'LineWidth', 1.5); hold off;
title(['2. Señal Modulada AM (m = ', num2str(m), ') - Tiempo']);
xlabel('Tiempo (ms)');
ylabel('Amplitud (V)');
legend('Señal AM', 'Envolvente', 'Location', 'northeast');
grid on;

% Gráfica 3: Espectro de Frecuencia de la Señal AM
subplot(3, 2, 3);
plot(frecuencias, P1, 'm', 'LineWidth', 1.2);
xlim([0 2000]); % Enfocar alrededor de la portadora (1000 Hz)
title('3. Espectro de Frecuencia (FFT) - Señal AM');
xlabel('Frecuencia (Hz)');
ylabel('Magnitud');
grid on;

% Gráfica 4: Señal AM con Ruido (AWGN)
subplot(3, 2, 4);
plot(t * 1000, am_con_ruido, 'Color', [0.4 0.4 0.4]);
title('4. Impacto del Ruido Blanco Gaussiano (AWGN)');
xlabel('Tiempo (ms)');
ylabel('Amplitud (V)');
grid on;

% Gráfica 5: Distorsión por Sobremodulación
subplot(3, 2, 5);
plot(t * 1000, am_distorsionada, 'r');
title(['5. Distorsión por Sobremodulación (m = ', num2str(m_distorsion), ' > 1)']);
xlabel('Tiempo (ms)');
ylabel('Amplitud (V)');
grid on;

% Gráfica 6: Señal Atenuada
subplot(3, 2, 6);
plot(t * 1000, am_atenuada, 'Color', [0.9 0.5 0]);
title(['6. Señal Atenuada (Factor = ', num2str(factor_atenuacion), ')']);
xlabel('Tiempo (ms)');
ylabel('Amplitud (V)');
grid on;
