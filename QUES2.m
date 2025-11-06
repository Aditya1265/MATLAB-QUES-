clc;
clear all;
close all;

Am = 1; Ac = 1;
fm = 60; fc = 600;       
fs = 500000;
t = 0:1/fs:0.1;

m = Am*cos(2*pi*fm*t);           
c = Ac*cos(2*pi*fc*t);           
AM = (1 + m).*c;                 
DSBSC = m.*c;                    

subplot(2,2,1);
plot(t, AM);
title('AM Wave');
xlabel('Time'); ylabel('Amplitude');

subplot(2,2,2);
plot(t, DSBSC);
title('DSBSC Wave');
xlabel('Time'); ylabel('Amplitude');

% Frequency spectra
n = length(t);
f = (-n/2:n/2-1)*(fs/n);
AM_FFT = abs(fftshift(fft(AM)))/n;
DSB_FFT = abs(fftshift(fft(DSBSC)))/n;

subplot(2,2,3);
plot(f, AM_FFT);
title('AM Spectrum'); xlabel('Frequency (Hz)');

subplot(2,2,4);
plot(f, DSB_FFT);
title('DSBSC Spectrum'); xlabel('Frequency (Hz)');