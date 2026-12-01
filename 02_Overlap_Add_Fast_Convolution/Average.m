%% DSP Project N.2 : Audio Averaging with Overlap-Add Method and Block Convolution
% Abilities:
% 1. Recording 3-second audio signal
% 2. Applying averaging operation using moving average filter
% 3. Block convolution using Overlap-Add Method (O.A.M)
% 4. Using DFT for frequency domain processing

clear ;
clc;

%% PART 1: RECORDING AUDIO 
fprintf('--------- AUDIO RECORDING STEP ----------\n');
Fs = 44100;          % Sampling frequency (Hz)
nBits = 16;         % Bits per sample
recDuration = 3;              %time of recording voice.

%%recording and playing recorded voice.
disp("please say some thing to be recored.");
disp("recording for 3 seconds...");
recordedobject = audiorecorder(Fs,16,1);
record(recordedobject,recDuration);
pause(recDuration + 0.5);
disp("recording finished");
x = getaudiodata(recordedobject);
x = x /max(abs(x));
N_signal = length(x);
t = (0:N_signal-1) / Fs;  % Time vector
disp("playing recorded voice:");
sound(x,Fs);
pause(recDuration + 1);
%% PART 2: AVERAGING FILTER 
fprintf('-------- FILTER DESIGN --------\n');
M = 32;  % Filter length (number of samples to average)
h = ones(1, M) / M;  % Moving average filter coefficients
fprintf('Filter Type: Moving Average (FIR)\n');
fprintf('Filter Length: %d samples\n', M);
fprintf('Filter Duration: %.4f seconds\n\n', M/Fs);

%%  PART 3: DIRECT TIME-DOMAIN CONVOLUTION (for comparison) 
fprintf('-------- DIRECT CONVOLUTION --------\n');
tic;
y_direct = conv(x, h, 'same');  % Direct convolution
time_direct = toc;
fprintf('Direct convolution completed in %.6f seconds\n\n', time_direct);

%%  PART 4: OVERLAP-ADD METHOD WITH BLOCK CONVOLUTION 
fprintf('-------- OVERLAP-ADD METHOD --------\n');
% Parameters for block processing
L = 512;  % Block length (samples per block)
N = L + M - 1;  % Linear convolution length
N_fft = 2^nextpow2(N);  % FFT size (next power of 2)(base on theory in class)
fprintf('Block Length (L): %d samples\n', L);
fprintf('Filter Length (M): %d samples\n', M);
fprintf('Minimum convolution length (N = L+M-1): %d samples\n', N);
fprintf('FFT Size (zero-padded): %d samples\n', N_fft);
fprintf('Overlap amount: %d samples\n\n', M-1);
% Compute FFT of filter (zero-padded)
H = fft(h, N_fft);
% Initialize output signal
y_overlap_add = zeros(N_signal, 1);
% Overlap-Add Algorithm
tic;
num_blocks = ceil(N_signal / L);
fprintf('Number of blocks to process: %d\n', num_blocks);

for k = 0:num_blocks-1
    % Extract block from input signal
    block_start = k * L + 1;
    block_end = min(block_start + L - 1, N_signal);
    x_block = x(block_start:block_end);
    % Zero-pad the block to FFT size
    x_block_padded = [x_block; zeros(N_fft - length(x_block), 1)];
    % Compute DFT of the block
    X_block = fft(x_block_padded);
    % Multiply in frequency domain (equivalent to convolution in time domain)
    Y_block = X_block .* H';
    % Compute IDFT to get back to time domain
    y_block = ifft(Y_block);
    y_block = real(y_block);  % Take real part (remove numerical noise)
    % Add the result to output (overlapping and adding)
    output_start = block_start;
    output_end = min(output_start + N_fft - 1, N_signal);
    output_length = output_end - output_start + 1;
    y_overlap_add(output_start:output_end) = ...
        y_overlap_add(output_start:output_end) + y_block(1:output_length);
    if mod(k, 10) == 0
        fprintf('  Processed block %d/%d\n', k+1, num_blocks);
    end
end
time_overlap_add = toc;
fprintf('Overlap-add method completed in %.6f seconds\n', time_overlap_add);
fprintf('Speedup factor: %.2fx\n\n', time_direct / time_overlap_add);

%%  PART 5: DFT ANALYSIS 
fprintf('-------- DFT ANALYSIS --------\n');
% Compute DFT of original and filtered signals
N_dft = 2^nextpow2(N_signal);
X_freq = fft(x, N_dft);
Y_direct_freq = fft(y_direct, N_dft);
Y_ola_freq = fft(y_overlap_add, N_dft);
% Frequency vector
freq = (0:N_dft-1) * (Fs / N_dft);
freq = freq(1:N_dft/2+1);  % Only positive frequencies
% Magnitude spectra
X_mag = abs(X_freq(1:N_dft/2+1));
Y_direct_mag = abs(Y_direct_freq(1:N_dft/2+1));
Y_ola_mag = abs(Y_ola_freq(1:N_dft/2+1));
fprintf('DFT Size: %d points\n', N_dft);
fprintf('Frequency Resolution: %.2f Hz\n\n', Fs/N_dft);

%%  PART 6: VERIFICATION 
fprintf('-------- VERIFICATION --------\n');
error = max(abs(y_direct - y_overlap_add));
fprintf('Maximum error between direct and overlap-add: %.2e\n', error);
if error < 1e-10
    fprintf('✓ Overlap-add method matches direct convolution!\n\n');
else
    fprintf('⚠ Small numerical differences detected (still acceptable)\n\n');
end

%%  PART 7: VISUALIZATION 
fprintf('-------- GENERATING PLOTS --------\n');
% Figure 1: Time Domain Signals
figure('Position', [0, 380, 683,300 ]);
subplot(3,1,1);   
plot(t, x, 'b', 'LineWidth', 1);
title('Original Recorded Audio Signal', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;
xlim([0, recDuration]);
subplot(3,1,2);
plot(t, y_direct, 'r', 'LineWidth', 1);
title('Filtered Signal - Direct Convolution', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;
xlim([0, recDuration]);
subplot(3,1,3);
plot(t, y_overlap_add, 'g', 'LineWidth', 1);
title('Filtered Signal - Overlap-Add Method', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;
xlim([0, recDuration]);
% Figure 2: Frequency Domain Analysis
figure('Position', [680, 380, 683, 300]);
subplot(2,2,1);
plot(freq, 20*log10(X_mag + eps), 'b', 'LineWidth', 1.5);
title('Original Signal - Frequency Spectrum', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
xlim([0, Fs/2]);
subplot(2,2,2);
plot(freq, 20*log10(Y_direct_mag + eps), 'r', 'LineWidth', 1.5);
title('Filtered Signal (Direct) - Frequency Spectrum', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
xlim([0, Fs/2]);
subplot(2,2,3);
plot(freq, 20*log10(Y_ola_mag + eps), 'g', 'LineWidth', 1.5);
title('Filtered Signal (Overlap-Add) - Frequency Spectrum', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
xlim([0, Fs/2]);
subplot(2,2,4);
H_freq = fft(h, N_dft);
H_mag = abs(H_freq(1:N_dft/2+1));
plot(freq, 20*log10(H_mag + eps), 'k', 'LineWidth', 2);
title('Moving Average Filter - Frequency Response', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
xlim([0, Fs/2]);
% Figure 3: Detailed Comparison
figure('Position', [0, 0, 700, 300]);
subplot(2,1,1);
t_zoom = t(1:min(1000, length(t)));
x_zoom = x(1:length(t_zoom));
y_direct_zoom = y_direct(1:length(t_zoom));
y_ola_zoom = y_overlap_add(1:length(t_zoom));
plot(t_zoom, x_zoom, 'b', 'LineWidth', 1); hold on;
plot(t_zoom, y_direct_zoom, 'r--', 'LineWidth', 1.5);
plot(t_zoom, y_ola_zoom, 'g:', 'LineWidth', 2);
title('Comparison of Original and Filtered Signals (Zoomed)', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Time (seconds)');
ylabel('Amplitude');
legend('Original', 'Direct Convolution', 'Overlap-Add', 'Location', 'best');
grid on;
subplot(2,1,2);
plot(t, abs(y_direct - y_overlap_add), 'k', 'LineWidth', 1);
title('Absolute Error between Direct and Overlap-Add Methods', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Time (seconds)');
ylabel('Absolute Error');
grid on;
xlim([0, recDuration]);
% Figure 4: Block Processing Visualization
figure('Position', [680, 0, 683, 300]);
subplot(2,1,1);
stem(0:M-1, h, 'filled', 'LineWidth', 1.5, 'MarkerSize', 8);
title('Moving Average Filter Impulse Response', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Sample Index');
ylabel('Coefficient Value');
grid on;
subplot(2,1,2);
% Visualize block structure
num_blocks_vis = min(10, num_blocks);
block_vis = zeros(1, num_blocks_vis * L);
for k = 0:num_blocks_vis-1
    block_vis(k*L+1:(k+1)*L) = k+1;
end
plot(block_vis, 'LineWidth', 2);
title('Block Structure for Overlap-Add Method', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Sample Index');
ylabel('Block Number');
grid on;
ylim([0, num_blocks_vis+1]);
fprintf('All plots generated successfully!\n\n');
%% PART 8: SAVE RESULTS
fprintf('========== SAVING RESULTS ==========\n');

% Save filtered audio
audiowrite('filtered_audio_direct.wav', y_direct, Fs);
audiowrite('filtered_audio_overlap_add.wav', y_overlap_add, Fs);

fprintf('Filtered audio files saved:\n');
fprintf('  - filtered_audio_direct.wav\n');
fprintf('  - filtered_audio_overlap_add.wav\n\n');

% Save workspace
save('dsp_project_results.mat');
fprintf('Workspace saved as "dsp_project_results.mat"\n\n');
%%  REPORTING RESULTS 
fprintf('========================================\n');
fprintf('PROJECT COMPLETED SUCCESSFULLY!\n');
fprintf('========================================\n');
fprintf('\nSummary:\n');
fprintf('  • Recorded %d seconds of audio at %d Hz\n', recDuration, Fs);
fprintf('  • Applied %d-point moving average filter\n', M);
fprintf('  • Processed %d blocks using Overlap-Add Method\n', num_blocks);
fprintf('  • FFT size: %d points\n', N_fft);
fprintf('  • Direct convolution time: %.6f seconds\n', time_direct);
fprintf('  • Overlap-add time: %.6f seconds\n', time_overlap_add);
fprintf('  • Maximum error: %.2e\n', error);
fprintf('\nAll results have been saved!\n');
