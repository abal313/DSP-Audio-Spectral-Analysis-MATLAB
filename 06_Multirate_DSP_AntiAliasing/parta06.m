clear
n = 0:124;
clc
% Shift by 62 to center the signals
n_shifted = n - 62;

x1 = (sinc(0.4 * n_shifted)).^2;
x2 = (sinc(0.2 * n_shifted)).^2;

figure;
subplot(2, 1, 1);
stem(n, x1, 'b', 'LineWidth', 1.2);
xlabel('n');
ylabel('x_1[n]');
title('Signal x_1[n]');
grid on;

subplot(2, 1, 2);
stem(n, x2, 'r', 'LineWidth', 1.2);
xlabel('n');
ylabel('x_2[n]');
title('Signal x_2[n]');
grid on;