if ~exist('x1', 'var') || ~exist('x2', 'var')
    n_idx = 0:124;
    x1 = (sinc(0.4 * (n_idx - 62))).^2;
    x2 = (sinc(0.2 * (n_idx - 62))).^2;
end
if ~exist('N', 'var')
    N = 2048;
end
% Downsample signals by M=2
M = 2;
xd1 = x1(1:M:length(x1));  % Downsampling using the length of x1
xd2 = x2(1:M:length(x2));  % Downsampling using the length of x2

Xd1 = fft(xd1, N);
Xd2 = fft(xd2, N);

freq = (-N/2:N/2-1) * (2*pi / N);  % Adjust frequency axis for shift

mag_Xd1 = abs(Xd1);
mag_Xd2 = abs(Xd2);

% Shift FFT results to center around zero frequency
mag_Xd1_shifted = fftshift(mag_Xd1);
mag_Xd2_shifted = fftshift(mag_Xd2);

figure;
subplot(2, 1, 1);
plot(freq, mag_Xd1_shifted, 'b', 'LineWidth', 1.2);
xlabel('Normalized Frequency (\times 2\pi)');
ylabel('|Xd_1(e^{j\omega})|');
title('DTFT of Downsampled Signal xd_1[n]');
grid on;

subplot(2, 1, 2);
plot(freq, mag_Xd2_shifted, 'r', 'LineWidth', 1.2);
xlabel('Normalized Frequency (\times 2\pi)');
ylabel('|Xd_2(e^{j\omega})|');
title('DTFT of Downsampled Signal xd_2[n]');
grid on;