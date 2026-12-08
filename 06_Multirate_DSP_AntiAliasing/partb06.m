if ~exist('x1', 'var') || ~exist('x2', 'var')
    n_idx = 0:124;
    x1 = (sinc(0.4 * (n_idx - 62))).^2;
    x2 = (sinc(0.2 * (n_idx - 62))).^2;
end
clc
N = 2048;
k = 0 : N-1;
wk = 2 * pi * k / N;

X1 = fft(x1, N);
X2 = fft(x2, N);

mag_X1 = abs(X1);
mag_X2 = abs(X2);

freq = (-N/2:N/2-1) / N; % Normalized frequency range (-0.5, 0.5)

% Shift FFT outputs for better visualization
mag_X1_shifted = fftshift(mag_X1);
mag_X2_shifted = fftshift(mag_X2);

figure;
subplot(2, 1, 1);
plot(freq, mag_X1_shifted, 'b', 'LineWidth', 1.2);
xlabel('Normalized Frequency (\times 2\pi)');
ylabel('|X_1(e^{j\omega})|');
title('Magnitude Spectrum of x_1[n] with Replications');
grid on;

subplot(2, 1, 2);
plot(freq, mag_X2_shifted, 'r', 'LineWidth', 1.2);
xlabel('Normalized Frequency (\times 2\pi)');
ylabel('|X_2(e^{j\omega})|');
title('Magnitude Spectrum of x_2[n] with Replications');
grid on;