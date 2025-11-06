clc;
clear all;
close all;

f = 4500;             
fs = 1e10;         
t = 0:1/fs:1e-3;     
A = 1;               

x = A*sin(2*pi*f*t);       
y = abs(x);                 

subplot(2,1,1);
plot(t, x, 'b');
title('Sine Wave of 4.5 kHz');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2,1,2);
plot(t, y, 'r');
title('Full Wave Rectified Signal');
xlabel('Time (s)');
ylabel('Amplitude');