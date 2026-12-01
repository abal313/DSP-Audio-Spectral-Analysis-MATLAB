function digits = ttdecode_advanced(x)
% TTDECODE_ADVANCED - Decode phone number from Touch-Tone signal with variable length
% 
% Input:
%   x: Touch-tone signal with variable digit and silence lengths
%      (at least 100 samples for each part)
%
% Output:
%   digits: Vector containing the phone number digits
%
% Example:
%   digits = ttdecode_advanced(hardx1);

% DTMF frequencies (in radians)
freq_table = [
    0.5346, 0.9273;  % 1
    0.5346, 1.0247;  % 2
    0.5346, 1.1328;  % 3
    0.5906, 0.9273;  % 4
    0.5906, 1.0247;  % 5
    0.5906, 1.1328;  % 6
    0.6535, 0.9273;  % 7
    0.6535, 1.0247;  % 8
    0.6535, 1.1328;  % 9
    0.7217, 1.0247;  % 0
];

% Row and column frequencies
row_freqs = [0.5346, 0.5906, 0.6535, 0.7217];
col_freqs = [0.9273, 1.0247, 1.1328];

% Signal parameters
N_fft = 2048;
threshold = 0.1; % Threshold for detecting signal from silence

% Frequency vector
omega_k = (0:N_fft-1) * 2*pi / N_fft;

% Find the closest index to each frequency
row_indices = zeros(length(row_freqs), 1);
for i = 1:length(row_freqs)
    [~, row_indices(i)] = min(abs(omega_k - row_freqs(i)));
end

col_indices = zeros(length(col_freqs), 1);
for i = 1:length(col_freqs)
    [~, col_indices(i)] = min(abs(omega_k - col_freqs(i)));
end

% Calculate signal energy to identify tone and silence
energy_signal = abs(x);
energy_smoothed = movmean(energy_signal, 50); % Smoothing

% Detect tone regions (high energy)
is_tone = energy_smoothed > threshold * max(energy_smoothed);

% Find the start and end of each digit
tone_starts = find(diff([0, is_tone]) == 1);
tone_ends = find(diff([is_tone, 0]) == -1);

% Ensure the number of starts and ends is equal
num_digits = min(length(tone_starts), length(tone_ends));
digits = zeros(1, num_digits);

% Decode each digit
for d = 1:num_digits
    % Extract digit
    start_idx = tone_starts(d);
    end_idx = tone_ends(d);

    % Check for minimum 100 samples
    if (end_idx - start_idx + 1) < 100
        continue;
    end

    current_digit = x(start_idx:end_idx);

    % Calculate FFT
    X = fft(current_digit, N_fft);
    energy = abs(X).^2;

    % Find the row frequency with the most energy
    row_energies = energy(row_indices);
    [~, row_idx] = max(row_energies);
    detected_row_freq = row_freqs(row_idx);

    % Find the column frequency with the most energy
    col_energies = energy(col_indices);
    [~, col_idx] = max(col_energies);
    detected_col_freq = col_freqs(col_idx);

    % Determine the digit based on the detected frequencies
    for i = 1:10
        if i <= 9
            digit_num = i;
        else
            digit_num = 0;
        end

        if abs(freq_table(i,1) - detected_row_freq) < 0.001 && ...
           abs(freq_table(i,2) - detected_col_freq) < 0.001
            digits(d) = digit_num;
            break;
        end
    end
end

end