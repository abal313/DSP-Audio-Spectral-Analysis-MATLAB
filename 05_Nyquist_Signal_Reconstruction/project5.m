% Signal Reconstruction 

clear all;
close all;
clc;

%% signal definitions 
% x1(t) = cos(8πt/5)
% x2(t) = 1 - |t|/2, |t| ≤ 2

x1 = @(t) cos(8*pi*t/5);
x2 = @(t) (1 - abs(t)/2) .* (abs(t) <= 2);

%% parameters
T = 1/2;           %  sampling period
Ti = 1/8;          %  interpolation period

%% sampling 
ts = -4:T:4;       %  sampling time
xs1 = x1(ts);      %  x1 samples
xs2 = x2(ts);      %  x2 samples

figure('Position', [0, 380, 683,300]);
subplot(1,2,1);
stem(ts, xs1, 'filled');
xlabel('t (sec)'); ylabel('xs1[n]');
title('Samples of x1(t) = cos(8πt/5)');
grid on;

subplot(1,2,2);
stem(ts, xs2, 'filled');
xlabel('t (sec)'); ylabel('xs2[n]');
title('Samples of x2(t) = 1 - |t|/2');
grid on;

%% interpolation filters
ti = -2:Ti:2;      % interpolation time

% Bandlimited interpolation filter (windowed sinc)
hbl = sinc(ti/T) / T;
hbl(abs(ti) > 2) = 0;

% Linear interpolation filter
hlin = zeros(size(ti));
idx = abs(ti) <= T;
hlin(idx) = 1 - abs(ti(idx))/T;

figure('Position', [680, 380, 683, 300]);
subplot(1,2,1);
plot(ti, hbl, 'b-', 'LineWidth', 2);
xlabel('t (sec)'); ylabel('h_{bl}(t)');
title('Bandlimited Interpolation Filter');
grid on;

subplot(1,2,2);
plot(ti, hlin, 'g-', 'LineWidth', 2);
xlabel('t (sec)'); ylabel('h_{lin}(t)');
title('Linear Interpolation Filter');
grid on;

%% interpolation for x2
te = -4:Ti:4;
xe2 = zeros(size(te));
for i = 1:length(ts)
    [~, idx] = min(abs(te - ts(i)));
    xe2(idx) = xs2(i);
end

% Linear interpolation
y2lin = conv(xe2, hlin, 'same');
idx_plot = abs(te) <= 2;
ti_plot = te(idx_plot);

% Bandlimited interpolation
y2bl = conv(xe2, hbl, 'same');

figure('Position', [0, 0, 700, 300]);
subplot(1,2,1);
plot(ti_plot, x2(ti_plot), 'b-', 'LineWidth', 2); hold on;
plot(ti_plot, y2lin(idx_plot), 'r--', 'LineWidth', 1.5);
stem(ts(abs(ts)<=2), xs2(abs(ts)<=2), 'g:', 'filled');
xlabel('t (sec)'); ylabel('Amplitude');
title('Linear Interpolation of x2(t)');
legend('Original', 'Interpolated', 'Samples');
grid on;

subplot(1,2,2);
plot(ti_plot, x2(ti_plot), 'b-', 'LineWidth', 2); hold on;
plot(ti_plot, y2bl(idx_plot), 'r--', 'LineWidth', 1.5);
stem(ts(abs(ts)<=2), xs2(abs(ts)<=2), 'g:', 'filled');
xlabel('t (sec)'); ylabel('Amplitude');
title('Bandlimited Interpolation of x2(t)');
legend('Original', 'Interpolated', 'Samples');
grid on;

%% interpolation for x1
xe1 = zeros(size(te));
for i = 1:length(ts)
    [~, idx] = min(abs(te - ts(i)));
    xe1(idx) = xs1(i);
end

% Linear interpolation
y1lin = conv(xe1, hlin, 'same');

% Bandlimited interpolation
y1bl = conv(xe1, hbl, 'same');

figure('Position', [680, 0, 683, 300]);
subplot(1,2,1);
plot(ti_plot, x1(ti_plot), 'b-', 'LineWidth', 2); hold on;
plot(ti_plot, y1lin(idx_plot), 'r--', 'LineWidth', 1.5);
stem(ts(abs(ts)<=2), xs1(abs(ts)<=2), 'g:', 'filled');
xlabel('t (sec)'); ylabel('Amplitude');
title('Linear Interpolation of x1(t)');
legend('Original', 'Interpolated', 'Samples');
grid on;

subplot(1,2,2);
plot(ti_plot, x1(ti_plot), 'b-', 'LineWidth', 2); hold on;
plot(ti_plot, y1bl(idx_plot), 'r--', 'LineWidth', 1.5);
stem(ts(abs(ts)<=2), xs1(abs(ts)<=2), 'g:', 'filled');
xlabel('t (sec)'); ylabel('Amplitude');
title('Bandlimited Interpolation of x1(t)');
legend('Original', 'Interpolated', 'Samples');
grid on;

%% errors
err_x1_lin = mean(abs(y1lin(idx_plot) - x1(ti_plot)));
err_x1_bl = mean(abs(y1bl(idx_plot) - x1(ti_plot)));
err_x2_lin = mean(abs(y2lin(idx_plot) - x2(ti_plot)));
err_x2_bl = mean(abs(y2bl(idx_plot) - x2(ti_plot)));

fprintf('\n=== results ===\n');
fprintf('Linear: error of x1(%.4f) \n', err_x1_lin);
fprintf('Bandlimited: error of x1(%.4f) \n', err_x1_bl);
fprintf('Linear: error of x2(%.4f) \n', err_x2_lin);
fprintf('Bandlimited: error of x2(%.4f)\n', err_x2_bl);

