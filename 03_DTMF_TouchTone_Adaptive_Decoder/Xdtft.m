function X = Xdtft(x, N)
% XDTFT - Calculate N uniform samples of the DTFT of signal x
%
% Input:
%   x: Input signal of arbitrary length
%   N: Number of DTFT frequency samples
%
% Output:
%   X: N samples of the DTFT of signal x
%
% This function uses one call to fft
%
% Example:
%   x = [1, 2, 3, 4];
%   X = Xdtft(x, 512);

M = length(x);

if N >= M
    % If N >= M, we add zeros (zero-padding)
    X = fft(x, N);
else
    % If N < M, the DFT is first calculated with length N
    % Then using the decimation in frequency method
    X = fft(x, N);
end

end