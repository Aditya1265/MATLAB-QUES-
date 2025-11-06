%% FIR Low Pass Filter Design using Kaiser Window
close all; clear; clc;

% Given Specifications
Fs  = 10000;     % Sampling frequency (Hz)
Fp  = 2000;      % Passband edge (Hz)
Fsb = 2500;      % Stopband edge (Hz)
Ap  = 0.5;       % Passband ripple (dB)
As  = 40;        % Stopband attenuation (dB)

% Convert to linear ripple values
delta_p = (10^(Ap/20) - 1) / (10^(Ap/20) + 1);
delta_s = 10^(-As/20);

% Estimate filter order using Kaiser window method
[n, Wn, beta, ftype] = kaiserord([Fp Fsb], [1 0], [delta_p delta_s], Fs);

% Ensure even order for linear phase
if mod(n,2) ~= 0
    n = n + 1;
end

% Design FIR filter
b = fir1(n, Wn/(Fs/2), kaiser(n+1, beta), 'low', 'scale');

% Print filter parameters
fprintf('FIR Low Pass Filter (Kaiser Window)\n');
fprintf('Order (N) = %d\n', n);
fprintf('Length of filter = %d\n', n+1);
fprintf('Passband = %.1f Hz, Stopband = %.1f Hz\n', Fp, Fsb);
fprintf('Stopband attenuation >= %.1f dB\n\n', As);

% Compute frequency response
[H, f] = freqz(b, 1, 1024, Fs);

% Plot frequency response
plot(f, 20*log10(abs(H)+eps)); grid on; hold on;
xline(Fp, '--r', 'Passband Edge (2kHz)');
xline(Fsb, '--m', 'Stopband Edge (2.5kHz)');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title(sprintf('FIR Low Pass Filter (Kaiser Window, N=%d)', n));
legend('Magnitude Response','Passband','Stopband');
ylim([-100 5]);