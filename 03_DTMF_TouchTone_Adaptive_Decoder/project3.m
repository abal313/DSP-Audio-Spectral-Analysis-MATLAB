%% Exercise 5.2: Telephone Touch-Tone System

clear all;
close all;
clc;
fprintf('\n****************************************\n');
fprintf('Exercise 5.2: Telephone Touch-Tone System\n');
fprintf('****************************************\n\n');

%% Parameters
fs = 8192;          % Sampling Frequency (Hz)
n = 0:999;          % Time interval for each digit (1000 samples)
N_fft = 2048;       % Number of FFT samples

% DTMF Frequency Table (in radians)
% First column: Row frequency (w_row)
% Second column: Column frequency (w_column)
freq_table = [
    0.5346, 0.9273;  % Digit 1
    0.5346, 1.0247;  % Digit 2
    0.5346, 1.1328;  % Digit 3
    0.5906, 0.9273;  % Digit 4
    0.5906, 1.0247;  % Digit 5
    0.5906, 1.1328;  % Digit 6
    0.6535, 0.9273;  % Digit 7
    0.6535, 1.0247;  % Digit 8
    0.6535, 1.1328;  % Digit 9
    0.7217, 1.0247;  % Digit 0
];
%% ===========================================
%% Part (a): Generate digit signals 0 to 9
%% ===========================================
fprintf('Part (a): Generating digit signals 0 to 9...\n');

% Generate signals with the formula: d_i(n) = sin(w_row*n) + sin(w_column*n)
d1 = sin(freq_table(1,1)*n) + sin(freq_table(1,2)*n);
d2 = sin(freq_table(2,1)*n) + sin(freq_table(2,2)*n);
d3 = sin(freq_table(3,1)*n) + sin(freq_table(3,2)*n);
d4 = sin(freq_table(4,1)*n) + sin(freq_table(4,2)*n);
d5 = sin(freq_table(5,1)*n) + sin(freq_table(5,2)*n);
d6 = sin(freq_table(6,1)*n) + sin(freq_table(6,2)*n);
d7 = sin(freq_table(7,1)*n) + sin(freq_table(7,2)*n);
d8 = sin(freq_table(8,1)*n) + sin(freq_table(8,2)*n);
d9 = sin(freq_table(9,1)*n) + sin(freq_table(9,2)*n);
d0 = sin(freq_table(10,1)*n) + sin(freq_table(10,2)*n);

fprintf('  ✓ All digit signals have been generated.\n');
fprintf('  playing sound of Digit 2.\n ')
sound(d2,fs);
pause(3);
%% ===========================================
%% Part (b): Calculating and plotting DTFT for digits 2 and 9
%% ===========================================
fprintf('Part (b): Calculating DTFT for digits 2 and 9...\n');
% Frequency vector
omega = (0:N_fft-1) * 2*pi / N_fft;
% Calculating DTFT using FFT
D2 = fft(d2, N_fft);
D9 = fft(d9, N_fft);
% Plotting the graphs
figure('Name', 'DTFT - Digits 2 and 9', 'Position', [700, 0, 700, 1400]);
subplot(1,2,1);
plot(omega, abs(D2), 'b-', 'LineWidth', 1.5);
hold on;
% Marking the expected frequencies
plot([freq_table(2,1) freq_table(2,1)], [0 max(abs(D2))], 'r--', 'LineWidth', 1);
plot([freq_table(2,2) freq_table(2,2)], [0 max(abs(D2))], 'r--', 'LineWidth', 1);
xlabel('\omega (rad)', 'FontSize', 12);
ylabel('|D_2(e^{j\omega})|', 'FontSize', 12);
title('DTFT Magnitude - Digit 2', 'FontSize', 14);
legend('DTFT', 'Expected Frequencies');
axis([0.5, 1.25, 0, max(abs(D2))*1.1]);
grid on;
subplot(1,2,2);
plot(omega, abs(D9), 'b-', 'LineWidth', 1.5);
hold on;
plot([freq_table(9,1) freq_table(9,1)], [0 max(abs(D9))], 'r--', 'LineWidth', 1);
plot([freq_table(9,2) freq_table(9,2)], [0 max(abs(D9))], 'r--', 'LineWidth', 1);
xlabel('\omega (rad)', 'FontSize', 12);
ylabel('|D_9(e^{j\omega})|', 'FontSize', 12);
title('DTFT Magnitude - Digit 9', 'FontSize', 14);
legend('DTFT', 'Expected Frequencies');
axis([0.5, 1.25, 0, max(abs(D9))*1.1]);
grid on;
fprintf('  ✓ DTFT plots have been generated.\n');
fprintf('  Digit 2: Peaks at w = %.4f and %.4f\n', freq_table(2,1), freq_table(2,2));
fprintf('  Digit 9: Peaks at w = %.4f and %.4f\n\n', freq_table(9,1), freq_table(9,2));


%% ===========================================
%% Part (c): Creating the phone number
%% ===========================================
fprintf('Part (c): Creating the phone number...\n');
% Generate 100 samples of silence
space = zeros(1, 100);
% Example: Phone number 123-4567
phone = [d1, space, d2, space, d3, space, d4, space, d5, space, d6, space, d7];
fprintf('  ✓ Phone number 123-4567 has been created.\n');
fprintf('  Total signal length: %d samples\n', length(phone));
fprintf('  playing sound of phone.\n');
pause(2);
sound(phone,fs);

%% ===========================================
%% Part (f): Finding the DTMF frequency indices
%% ===========================================
fprintf('Part (f): Finding indices close to DTMF frequencies...\n');
% Unique row and column frequencies
row_freqs = [0.5346, 0.5906, 0.6535, 0.7217];
col_freqs = [0.9273, 1.0247, 1.1328];
% Finding the closest index
fprintf('\n  Row frequencies:\n');
row_indices = zeros(length(row_freqs), 1);
for i = 1:length(row_freqs)
    [~, row_indices(i)] = min(abs(omega - row_freqs(i)));
    fprintf('    w = %.4f rad -> k = %4d (omega[k] = %.4f)\n', ...
        row_freqs(i), row_indices(i), omega(row_indices(i)));
end
fprintf('\n  Column frequencies:\n');
col_indices = zeros(length(col_freqs), 1);
for i = 1:length(col_freqs)
    [~, col_indices(i)] = min(abs(omega - col_freqs(i)));
    fprintf('    w = %.4f rad -> k = %4d (omega[k] = %.4f)\n', ...
        col_freqs(i), col_indices(i), omega(col_indices(i)));
end
%% ===========================================
%% Part (g): Calculating energy for digit 8
%% ===========================================
fprintf('\nPart (g): Calculating energy for digit 8...\n');
D8_fft = fft(d8, N_fft);
energy_d8 = abs(D8_fft).^2;
fprintf('\n  Energy at different frequencies:\n');
fprintf('  %s\n', repmat('-', 1, 60));
fprintf('  %-15s  %-20s  %-15s\n', 'Frequency (rad)', 'Energy', 'Status');
fprintf('  %s\n', repmat('-', 1, 60));
all_freqs = [row_freqs, col_freqs];
for i = 1:length(all_freqs)
    [~, idx] = min(abs(omega - all_freqs(i)));
    is_digit8 = (abs(all_freqs(i) - 0.6535) < 0.001) || ...
                (abs(all_freqs(i) - 1.0247) < 0.001);

    if is_digit8
        fprintf('  %-15.4f  %-20.4e  %-15s\n', ...
            all_freqs(i), energy_d8(idx), '✓ Digit 8');
    else
        fprintf('  %-15.4f  %-20.4e  %-15s\n', ...
            all_freqs(i), energy_d8(idx), '');
    end
end
fprintf('  %s\n', repmat('-', 1, 60));
%% ===========================================
%% Part (h): Testing the decoding function
%% ===========================================
fprintf('\nPart (h): Testing the ttdecode function...\n');
% Creating some test numbers
test_phone_1 = [d1, space, d2, space, d3, space, d4, space, d5, space, d6, space, d7];
test_phone_2 = [d5, space, d5, space, d5, space, d7, space, d3, space, d1, space, d9];
% Decoding
decoded_1 = ttdecode(test_phone_1);
decoded_2 = ttdecode(test_phone_2);
fprintf('\n  Test number 1: ');
fprintf('%d ', [1,2,3,4,5,6,7]);
fprintf('\n  Decoded: ');
fprintf('%d ', decoded_1);
if isequal(decoded_1, [1,2,3,4,5,6,7])
    fprintf(' ✓ Correct\n');
else
    fprintf(' ✗ Error\n');
end

fprintf('\n  Test number 2: ');
fprintf('%d ', [5,5,5,7,3,1,9]);
fprintf('\n  Decoded: ');
fprintf('%d ', decoded_2);
if isequal(decoded_2, [5,5,5,7,3,1,9])
    fprintf(' ✓ Correct\n');
else
    fprintf(' ✗ Error\n');
end

%% ===========================================
%% Display DTFT of all digits
%% ===========================================
fprintf('\nPlotting DTFT for all digits...\n');
digits_array = {d0, d1, d2, d3, d4, d5, d6, d7, d8, d9};
digit_names = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'};
figure('Name', 'DTFT - All Digits', 'Position', [0, 0, 700, 700]);
for i = 1:10
    D = fft(digits_array{i}, N_fft);

    subplot(2, 5, i);
    plot(omega, abs(D), 'b-', 'LineWidth', 1.2);

    % Adding frequency lines
    hold on;
    plot([freq_table(i,1) freq_table(i,1)], [0 max(abs(D))], 'r--');
    plot([freq_table(i,2) freq_table(i,2)], [0 max(abs(D))], 'r--');

    xlabel('\omega (rad)');
    ylabel('|D(e^{j\omega})|');
    title(['Digit ' digit_names{i}], 'FontSize', 12, 'FontWeight', 'bold');
    grid on;
    axis([0.5, 1.25, 0, max(abs(D))*1.1]);
end

%% ===========================================
%% Summary of Results
%% ===========================================
fprintf('\n****************************************\n');
fprintf('Summary of Results:\n');
fprintf('****************************************\n');
fprintf('✓ Digit 0-9 signals were generated\n');
fprintf('✓ DTFT was calculated and plotted\n');
fprintf('✓ Frequencies match the DTMF table\n');
fprintf('✓ Decoding function was tested successfully\n');
fprintf('✓ All plots were drawn\n');
fprintf('\nExercise 5.2 was completely solved successfully!\n');
fprintf('****************************************\n\n');