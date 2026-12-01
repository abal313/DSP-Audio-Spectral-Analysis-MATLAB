%% Part (c): Expanding the signals by a factor of L = 3
clc
% Parameters
L = 3; % Upsampling factor
nr = 0:124; % Time indices

% Define the signals
syms n
x1_n = (sin(0.4*pi*(n-62))/(0.4*pi*(n-62)))^2;
x2_n = (sin(0.2*pi*(n-62))/(0.2*pi*(n-62)))^2;

% Compute the original signals for 0 <= n <= 124
x1 = zeros(1, length(nr));
x2 = zeros(1, length(nr));

for i = 1:length(nr)
    if nr(i) == 62
        x1(i) = 1; % Handle division by zero
        x2(i) = 1;
    else
        x1(i) = double(subs(x1_n, n, nr(i)));
        x2(i) = double(subs(x2_n, n, nr(i)));
    end
end

% Expand the signals by L (insert L-1 zeros between samples)
xe1 = zeros(1, L * length(x1));
xe1(1:L:end) = x1; % Insert original samples

xe2 = zeros(1, L * length(x2));
xe2(1:L:end) = x2; % Insert original samples

% Compute FFT of expanded signals
Xe1 = fft(xe1, N);
Xe2 = fft(xe2, N);

% Frequency axis (normalized from 0 to 2*pi)
wk = (0:N-1) * (2*pi/N);

% Plot the magnitude spectra of the expanded signals
figure;
subplot(2, 1, 1);
plot(wk, abs(Xe1));
title('|X_{e1}(e^{j\omega})| (Upsampled)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude');

subplot(2, 1, 2);
plot(wk, abs(Xe2));
title('|X_{e2}(e^{j\omega})| (Upsampled)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude');
