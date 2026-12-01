%%Echo cancellation projest%%
clc;
clear;
%% parameters:
Fs = 44100; %frequency of sampling in recording.
T = 3; %time of recording voice.
N  = 20000; %Echo samples shift(about of 0.11 seconds).
alpha = 0.7 ; % echo coefficient
%% main code:
%%1.recording and playing recorded voice.
disp("please say some thing to be recored.");
disp("recording for 3 seconds...");
recordedobject = audiorecorder(Fs,16,1);
record(recordedobject,T);
pause(T + 0.5);
disp("recording finished");
mainvoice = getaudiodata(recordedobject);
mainvoice = mainvoice /max(abs(mainvoice));
disp("playing recorded voice:");
sound(mainvoice,Fs);
pause(T + 1);
%%2.applying the echo effect.
disp("apllying Echo effect");
fprintf('the delay is: %d samples or %.3f seconds\n',N,N/Fs);
fprintf("the echo coefficient is : %.1d\n",alpha);
echoComponent = [zeros(N,1); alpha * mainvoice];
originalPadded = [mainvoice; zeros(N,1)];
voiceWithEcho = originalPadded + echoComponent;
voiceWithEcho = voiceWithEcho / max(abs(voiceWithEcho));
disp("Playing voice with echo...");
sound(voiceWithEcho, Fs);
pause(length(voiceWithEcho)/Fs + 1);
%%3.rebulding the main voice.
disp("Echo cancellation and playback...");
%method 1 using the known parameters:
% Remove echo by subtracting the delayed component
rebuiltVoice1 = voiceWithEcho;
for i = N+1:length(rebuiltVoice1)
    rebuiltVoice1(i) = rebuiltVoice1(i) - alpha * rebuiltVoice1(i-N);
end
rebuiltVoice1 = rebuiltVoice1(1:length(mainvoice)); % Trim to original length
% Method 2: Using filter approach (IIR filter)
% H(z) = 1 / (1 + alpha * z^(-N))
b = 1;
a = [1, zeros(1, N-1), alpha];
rebuiltVoice2 = filter(b, a, voiceWithEcho);
rebuiltVoice2 = rebuiltVoice2(1:length(mainvoice)); % Trim to original length

% Normalize rebuilt signals of two diffwerent methids.
rebuiltVoice1 = rebuiltVoice1 / max(abs(rebuiltVoice1));
rebuiltVoice2 = rebuiltVoice2 / max(abs(rebuiltVoice2));

% Playing rebuilt voices
disp('Playing rebuilt voice (Method 1 - Iterative)...');
sound(rebuiltVoice1, Fs);
pause(T + 1);

disp('Playing rebuilt voice (Method 2 - Filter)...');
sound(rebuiltVoice2, Fs);
pause(T + 1);

%% visualization
disp('Creating visualization...');
figure('Position', [100, 100, 1000, 600]);

% Time vectors
t1 = (0:length(mainvoice)-1) / Fs;
t2 = (0:length(voiceWithEcho)-1) / Fs;

% Ploting signals
subplot(2,2,1);
plot(t1, mainvoice, 'b', 'LineWidth', 1.5);
title('Original Voice Signal');
xlabel('Time (s)'); ylabel('Amplitude');
grid on; axis tight;

subplot(2,2,2);
plot(t2, voiceWithEcho, 'r', 'LineWidth', 1.5);
title('Voice with Echo');
xlabel('Time (s)'); ylabel('Amplitude');
grid on; axis tight;

subplot(2,2,3);
plot(t1, rebuiltVoice1, 'g', 'LineWidth', 1.5);
title('Rebuilt Voice (Method 1)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on; axis tight;

subplot(2,2,4);
plot(t1, rebuiltVoice2, 'm', 'LineWidth', 1.5);
title('Rebuilt Voice (Method 2)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on; axis tight;

sgtitle('Echo Cancellation Results', 'FontSize', 14, 'FontWeight', 'bold');
