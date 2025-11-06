%% Bilinear Transform Based IIR Filter Design
close all; clear; clc;

% Given specifications
fs = 44000;   % Sampling frequency in Hz
fp = 8000;    % Passband edge frequency in Hz
fsb = 9000;   % Stopband edge frequency in Hz
Rp = 0.5;     % Passband ripple in dB
Rs = 40;      % Stopband attenuation in dB

% ----- Pre-warping -----
Wp = 2*fs * tan(pi*fp/fs);   % analog passband rad/s
Ws = 2*fs * tan(pi*fsb/fs);  % analog stopband rad/s

% ----- Butterworth filter design -----
[Nb, Wcb] = buttord(Wp, Ws, Rp, Rs, 's');      % Order & cutoff (analog)
[bb, ab] = butter(Nb, Wcb, 's');               % Analog butterworth
[bd, ad] = bilinear(bb, ab, fs);               % Digital IIR filter

% Convert analog cutoff to digital cutoff (Hz)
omega_cb = 2*atan(Wcb/(2*fs));                 
fc_b = omega_cb * fs / (2*pi);

fprintf('Butterworth Filter:\n');
fprintf('Order N = %d\n', Nb);
fprintf('Analog Cutoff (rad/s) = %.2f\n', Wcb);
fprintf('Digital Cutoff Frequency (Hz) = %.2f\n\n', fc_b);

% ----- Chebyshev Type-I filter design -----
[Nc, Wcc] = cheb1ord(Wp, Ws, Rp, Rs, 's');
[bc, ac] = cheby1(Nc, Rp, Wcc, 's');
[bdc, adc] = bilinear(bc, ac, fs);

omega_cc = 2*atan(Wcc/(2*fs));                 
fc_c = omega_cc * fs / (2*pi);

fprintf('Chebyshev Type-I Filter:\n');
fprintf('Order N = %d\n', Nc);
fprintf('Analog Cutoff (rad/s) = %.2f\n', Wcc);
fprintf('Digital Cutoff Frequency (Hz) = %.2f\n\n', fc_c);

% ----- Frequency Response -----
[Hb, f] = freqz(bd, ad, 1024, fs);
[Hc, ~] = freqz(bdc, adc, 1024, fs);

% ----- Plot Butterworth -----
subplot(2,1,1);
plot(f, 20*log10(abs(Hb)+eps)); grid on; hold on;
xline(fp, '--r', 'Passband'); xline(fsb, '--m', 'Stopband'); 
xline(fc_b, '--k', 'Cutoff');
title(sprintf('Butterworth Filter (N=%d)', Nb));
xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
legend('Response','Passband','Stopband','Cutoff');

% ----- Plot Chebyshev -----
subplot(2,1,2);
plot(f, 20*log10(abs(Hc)+eps)); grid on; hold on;
xline(fp, '--r', 'Passband'); xline(fsb, '--m', 'Stopband');
xline(fc_c, '--k', 'Cutoff');
title(sprintf('Chebyshev Type-I Filter (N=%d)', Nc));
xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
legend('Response','Passband','Stopband','Cutoff');