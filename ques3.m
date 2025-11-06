clc; clear; close all;

% Parameters
Fs = 1000;        % Sampling frequency (Hz)
T = 1;            % Time duration (sec)
t = -T:1/Fs:T;    % Time vector
D = 0.31;         % Duty cycle = 31%
f = 2;            % Frequency (Hz)

% Generate rectangular pulse manually
x = double(mod(f*t,1) < D);   % 1 for ON period, 0 for OFF period

% Create time-reversed signal
x_rev = fliplr(x);

% Even and Odd components
x_even = 0.5*(x + x_rev);
x_odd  = 0.5*(x - x_rev);

% ---- Figure 1: Original Pulse ----
figure(1);
plot(t, x, 'b', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Figure 1: Rectangular Pulse (31% Duty Cycle)');
grid on;

% ---- Figure 2: Even Part ----
figure(2);
plot(t, x_even, 'r', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Figure 2: Even Part of Rectangular Pulse');
grid on;

% ---- Figure 3: Odd Part ----
figure(3);
plot(t, x_odd, 'm', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Figure 3: Odd Part of Rectangular Pulse');
grid on;