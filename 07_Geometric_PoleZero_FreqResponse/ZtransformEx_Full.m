
%% first we determine our Transfer functions.

% H1(z)

b1 = 1;
a1 = [1, -0.9, 0.81]; %

% H2(z)

b2 = [1, -0.5];
a2 = [1, -0.9, 0.81];

% H3(z)

b3 = [0.25, -(sqrt(3)/2), 1];
a3 = [1, -(sqrt(3)/2), 0.25];

%% Set the Frequency range as specified by the problem

omega = (0:511) * pi / 256;
unitcirc = exp(1j * omega);

%% H1(z)

poles1 = roots(a1);
zeros1 = roots(b1);
ps1 = poles1;
zs1 = zeros1;

polevectors1 = ones(2,1)*unitcirc - ps1*ones(1,512);
polelength1 = abs(polevectors1);
poleangle1 = angle(polevectors1);

zerovectors1 = ones(1,1)*unitcirc - zs1*ones(1,512);
zerolength1 = abs(zerovectors1);
zeroangle1 = angle(zerovectors1);

geomHmag1 = prod(zerolength1) ./ prod(polelength1);
geomHphase1 = sum(zeroangle1) - sum(poleangle1);

% Plot for H1

figure;
subplot(2,1,1);
plot(omega, geomHmag1, 'r');
xlabel('Frequency (rad/sample)');
ylabel('|H1(e^{j\omega})|');
title('H1: Geometric Magnitude Response');

subplot(2,1,2);
plot(omega, geomHphase1, 'b');
xlabel('Frequency (rad/sample)');
ylabel('Phase of H1(e^{j\omega}) (radians)');
title('H1: Geometric Phase Response');

%% H2(z)

poles2 = roots(a2);
zeros2 = roots(b2);
ps2 = poles2;
zs2 = zeros2;

polevectors2 = ones(2,1)*unitcirc - ps2*ones(1,512);
zerovectors2 = ones(1,1)*unitcirc - zs2*ones(1,512);

polelength2 = abs(polevectors2);
zerolength2 = abs(zerovectors2);
poleangle2 = angle(polevectors2);
zeroangle2 = angle(zerovectors2);

geomHmag2 = prod(zerolength2) ./ prod(polelength2);
geomHphase2 = sum(zeroangle2) - sum(poleangle2);

% Plot for H2

figure;
subplot(2,1,1);
plot(omega, geomHmag2, 'r');
xlabel('Frequency (rad/sample)');
ylabel('|H2(e^{j\omega})|');
title('H2: Geometric Magnitude Response');

subplot(2,1,2);
plot(omega, geomHphase2, 'b');
xlabel('Frequency (rad/sample)');
ylabel('Phase of H2(e^{j\omega}) (radians)');
title('H2: Geometric Phase Response');

%% H3(z)

poles3 = roots(a3);
zeros3 = roots(b3);
ps3 = poles3;
zs3 = zeros3;

polevectors3 = ones(2,1)*unitcirc - ps3*ones(1,512);
zerovectors3 = ones(2,1)*unitcirc - zs3*ones(1,512);

polelength3 = abs(polevectors3);
zerolength3 = abs(zerovectors3);
poleangle3 = angle(polevectors3);
zeroangle3 = angle(zerovectors3);

geomHmag3 = prod(zerolength3) ./ prod(polelength3);
geomHphase3 = sum(zeroangle3) - sum(poleangle3);

% Plot for H3

figure;
subplot(2,1,1);
plot(omega, geomHmag3, 'r');
xlabel('Frequency (rad/sample)');
ylabel('|H3(e^{j\omega})|');
title('H3: Geometric Magnitude Response');

subplot(2,1,2);
plot(omega, geomHphase3, 'b');
xlabel('Frequency (rad/sample)');
ylabel('Phase of H3(e^{j\omega}) (radians)');
title('H3: Geometric Phase Response');
