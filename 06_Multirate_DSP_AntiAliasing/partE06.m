%% Part (e): Plotting and Analysis of Downsampled Signals
% Parameters
M = 2; % Downsampling factor
N = 2048; % Number of FFT points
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

% Downsampling the signals by keeping every M-th sample
xd1 = x1(1:M:end);
xd2 = x2(1:M:end);

% Compute FFT of downsampled signals
Xd1 = fft(xd1, N);
Xd2 = fft(xd2, N);

% Frequency axis (normalized from -pi to pi)
wk_shifted = (-N/2:N/2-1) * (2*pi/N);
Xd1_shifted = fftshift(Xd1);
Xd2_shifted = fftshift(Xd2);

% Plot the magnitude spectra of the downsampled signals
figure;
subplot(2, 1, 1);
plot(wk_shifted, abs(Xd1_shifted));
title('|X_{d1}(e^{j\omega})| (Downsampled)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude');
grid on;

subplot(2, 1, 2);
plot(wk_shifted, abs(Xd2_shifted));
title('|X_{d2}(e^{j\omega})| (Downsampled)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude');
grid on;

%% Aliasing Analysis
% Analyze the frequency regions affected by aliasing due to downsampling
disp('Aliasing may occur if original signal is not sufficiently bandlimited:');
disp('For x1[n]: Observe whether frequency components beyond pi/2 fold back.');
disp('For x2[n]: Observe whether frequency components beyond pi/2 fold back.');
