clc
clear
close all
%% Abolfazl Alizadeh 4012202374 - DSP HW#7 - Part a

b1 = [1];
a1 = [1 -0.9 0.81];
% dpzplot(b1,a1);

b2 = [1, -0.5];
a2 = [1, -0.9, 0.81];
%dpzplot(b2,a2);

b3 = [0.25, -(sqrt(3)/2), 1];
a3 = [1, -(sqrt(3)/2), 0.25];
dpzplot(b3,a3);
