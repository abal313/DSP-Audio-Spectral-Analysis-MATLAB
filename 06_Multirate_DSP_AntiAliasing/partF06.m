n = 0:124;
x1 = (sin(0.4 * pi * (n - 62)) ./ (0.4 * pi * (n - 62))).^2;
x1(n == 62) = 1;

% Haa (jw)
L = 32;
n_filter = -L:L;
wc = 0.5;
h = wc * sinc(wc * n_filter) .* hamming(2 * L + 1)';

x1_filtered = conv(x1, h, 'same');

%% Down Sampling Part
M = 2;
xd1_filtered = x1_filtered(1:M:end);

N = 2048;
Xd1_filtered = fft(xd1_filtered, N);
freq = (0:N-1) * (2 * pi / M) / N;
myMagfX1 = abs(Xd1_filtered);
myMagfX1_shifted = fftshift(myMagfX1);
%% Plot

figure;
subplot(3, 1, 1);
plot(n, x1, 'LineWidth', 1.2);
title('Original Signal x1');
xlabel('Sample Index');
ylabel('Amplitude');
grid on;

% Filtered signal
subplot(3, 1, 2);
plot(x1_filtered, 'LineWidth', 1.2);
title('Filtered Signal x1\_filtered');
xlabel('Sample Index');
ylabel('Amplitude');
grid on;

% down sampled signal
subplot(3, 1, 3);
stem(xd1_filtered, 'LineWidth', 1.2, 'BaseValue', 0);
title('Downsampled Signal xd1\_filtered');
xlabel('Sample Index');
ylabel('Amplitude');
grid on;

% DTFT figure
figure;
plot(freq, myMagfX1_shifted, 'b', 'LineWidth', 1.2);
xlabel('Frequency (rad/sample)');
ylabel('|Xd1\_filtered(e^j\omega)|');
title('DTFT of Downsampled Signal with Anti-Aliasing Filter');
grid on;