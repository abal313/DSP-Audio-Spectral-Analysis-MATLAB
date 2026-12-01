% Audio Compression 
clear; 
close all; 
clc;

%% Recording Audio
fs = 44100;           % Sampling frequency
duration = 3;         % Recording duration (seconds)
fprintf('Recording audio for %d seconds...\n', duration);
audioRecorder = audiorecorder(fs, 16, 1);
record(audioRecorder, duration);
pause(duration + 1);
audio = getaudiodata(audioRecorder)';
audio = audio / max(abs(audio));  % Normalizing
fprintf('Recording complete. Length: %.2f seconds\n\n', length(audio)/fs);

%% Parameters
blockSize = 512;
compressionRatios = [10, 25, 50, 75, 90];
numBlocks = floor(length(audio) / blockSize);
audio = audio(1:numBlocks * blockSize);

%% Manual DCT/IDCT Functions
% DCT-II implementation (row vector, N samples)
mydct = @(x) sqrt(2/blockSize) * ...
    [1/ sqrt(2)*cos(pi*(0: blockSize-1)'*0.5/blockSize), ...
     cos(pi*(0: blockSize-1)'*(1:blockSize-1)/blockSize)]' * x(:);
% DCT Matrix for blockSize (precomputed for speed)
D = zeros(blockSize, blockSize);
for k = 1:blockSize
    for n = 1:blockSize
        if k == 1
            D(k, n) = sqrt(1 / blockSize);
        else
            D(k, n) = sqrt(2 / blockSize) * cos(pi * (n - 0.5) * (k - 1) / blockSize);
        end
    end
end
DCT = D;            % Forward DCT-II
IDCT = D';          % Inverse DCT-III

%% Compressing with Different Ratios
results = struct();

for ratio = compressionRatios
    keep = 100 - ratio;
    audioComp = zeros(size(audio));
    for b = 1:numBlocks
        idx = (b-1)*blockSize + 1 : b*blockSize;
        block = audio(idx);

        % Applying manual DCT: x_dct = DCT * x
        dctCoeff = DCT * block(:);

        % Keeping only largest coefficients
        nKeep = floor(blockSize * keep / 100);
        [~, sortIdx] = sort(abs(dctCoeff), 'descend');
        temp = dctCoeff;
        temp(sortIdx(nKeep+1:end)) = 0;

        % Applying manual IDCT: x_idct = IDCT * coeffs
        block_rec = IDCT * temp;

        audioComp(idx) = block_rec;
    end
    results.(sprintf('r%d', ratio)) = audioComp;
end

fprintf('Compression finished.\n\n');

%% Comparing Waveforms
figure('Position', [700 0 700 700], 'Name', 'Waveforms');

for i = 1:length(compressionRatios)
    ratio = compressionRatios(i);
    audioComp = results.(sprintf('r%d', ratio));

    snr = 20*log10(norm(audio) / norm(audio - audioComp));

    subplot(2, 3, i);

    t = (1:2000) / fs * 1000;  % milliseconds

    plot(t, audio(1:2000), 'b', 'LineWidth', 1, 'DisplayName', 'Original');
    hold on;
    plot(t, audioComp(1:2000), 'r--', 'LineWidth', 1, 'DisplayName', sprintf('Compressed %d%%', ratio));

    title(sprintf('%d%% - SNR: %.1f dB', ratio, snr));
    xlabel('Time (ms)');
    ylabel('Amplitude');
    legend('FontSize', 8);
    grid on;
end
sgtitle('Audio Compression with Manual DCT');

%% Quality Metrics
figure('Position', [0 0 700 700], 'Name', 'Metrics');

snrVals = [];
mseVals = [];

for ratio = compressionRatios
    audioComp = results.(sprintf('r%d', ratio));
    snr = 20*log10(norm(audio) / norm(audio - audioComp));
    mse = mean((audio - audioComp).^2);

    snrVals = [snrVals, snr];
    mseVals = [mseVals, mse];
end

subplot(1, 2, 1);
plot(compressionRatios, snrVals, 'b-o', 'LineWidth', 2, 'MarkerSize', 8);
xlabel('Compression (%)');
ylabel('SNR (dB)');
title('Signal-to-Noise Ratio');
grid on;
set(gca, 'XDir', 'reverse');

subplot(1, 2, 2);
semilogy(compressionRatios, mseVals, 'r-o', 'LineWidth', 2, 'MarkerSize', 8);
xlabel('Compression (%)');
ylabel('MSE');
title('Mean Squared Error');
grid on;
set(gca, 'XDir', 'reverse');

%% Results Table
fprintf('%-15s | %-10s | %-12s\n', 'Compression %', 'SNR (dB)', 'MSE');
fprintf(repmat('-', 1, 42)); fprintf('\n');
for ratio = compressionRatios
    audioComp = results.(sprintf('r%d', ratio));
    snr = 20*log10(norm(audio) / norm(audio - audioComp));
    mse = mean((audio - audioComp).^2);

    fprintf('%-15d | %-10.2f | %-12.2e\n', ratio, snr, mse);
end
