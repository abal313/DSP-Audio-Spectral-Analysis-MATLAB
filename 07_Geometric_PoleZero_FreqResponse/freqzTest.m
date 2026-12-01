%% H3 TF num and denum

b3 = [0.25, -(sqrt(3)/2), 1]; 
a3 = [1, -(sqrt(3)/2), 0.25];

%% frequency range

omega = (0:511) * pi / 256;

%% now we compute H3 (mag and phase) using freqz

[H3_freqz, freqz_omega] = freqz(b3, a3, omega);

H3_mag_freqz = abs(H3_freqz);
H3_phase_freqz = angle(H3_freqz);

%% Plotting freqz magnitude and phase

figure;
subplot(2,1,1);
plot(freqz_omega, H3_mag_freqz, 'g', 'LineWidth', 1.5);
xlabel('Frequency (rad/sample)');
ylabel('|H3(e^{j\omega})| (freqz)');
title('H3 Magnitude Response using freqz');
grid on;

subplot(2,1,2);
plot(freqz_omega, H3_phase_freqz, 'g', 'LineWidth', 1.5);
xlabel('Frequency (rad/sample)');
ylabel('Phase of H3(e^{j\omega}) (freqz)');
title('H3 Phase Response using freqz');
grid on;

%% Here i wanna compare this result with the previous part.

figure;

subplot(2,1,1);
plot(omega, geomHmag3, 'r', 'LineWidth', 1.5); hold on;
plot(freqz_omega, H3_mag_freqz, 'g--', 'LineWidth', 1.5);
xlabel('Frequency (rad/sample)');
ylabel('Magnitude');
title('Comparison of Magnitude Responses (Geometric vs freqz)');
legend('Geometric |H3(e^{j\omega})|', 'freqz |H3(e^{j\omega})|');
grid on;

% Comparing phases

subplot(2,1,2);
plot(omega, geomHphase3, 'r', 'LineWidth', 1.5); hold on;
plot(freqz_omega, H3_phase_freqz, 'g--', 'LineWidth', 1.5);
xlabel('Frequency (rad/sample)');
ylabel('Phase (radians)');
title('Comparison of Phase Responses (Geometric vs freqz)');
legend('Geometric Phase', 'freqz Phase');
grid on;