
% Lab 4 2- ya(t).

% Plot ya(t)

T = 36;               
t = -5:0.01:60;        

ya = zeros(size(t));  % Initialize y_a(t) as zeros
ya = abs(5 * cos(pi * t / 9));

figure;
plot(t, ya, 'LineWidth', 1.5);
xlabel('t(s)');
ylabel('y_a(t)');
title('Graph of y_a(t)');
grid on;
xlim([-5.00 32.00]);
ylim([-1.00 6.00]);
yline(0,'k'); % Horizontal axis line at y = 0
xline(0, 'k'); % Vertical axis line at t = 0


% a) Discretize ya(t)

Ts = 0.1;
n = -40:319;
t = n * Ts;
yn = zeros(size(t));
yn = abs(5 * cos(pi * t / 9));

figure;
stem(n, yn);
xlabel('n');
ylabel('y[n]');
title('Discretized y[n]');
xlim([-50.00 320.00]);
ylim([-1.00 9.00]);

% c) Plot spectrum
k = -20:20;
ak =(5)*(( (sin( (pi/2)* (1-(2*k) ) ) ./ (pi*(1-(2*k))) ) )   + (sin( (pi/2)* (1+(2*k) ) ) ./ (pi*(1+(2*k)) ) )) ;
ak(21)= 10/pi;
figure;
stem(k, ak);
xlabel('w');
ylabel('ak');
title('Spectrum of y_a(t)');

% d) Compute zN(n) for N= 150, 75, 30, 5, 3, 1

n = -40:1:319; 

syms k 
z(k) = (10)*((sin(pi/2*(1-2*k)) ./ (pi.*(1-2*k)))+(sin(pi/2*(1+2*k)) ./ (pi*(1+2*k))))* cos(pi/9*k*n/10);
zN150 = (10/pi) + symsum (z,k,[1 150]);
zN75 = (10/pi) +symsum (z,k,[1 75]);
zN30 = (10/pi) +symsum (z,k,[1 30]);
zN5 = (10/pi) +symsum (z,k,[1 5]);
zN3 = (10/pi) +symsum (z,k,[1 3]);
zN1 = (10/pi) +symsum (z,k,[1 1]);

figure;
plot(n, zN150);
title('Approximation zN[n] for N = 150');
xlabel('n');
ylabel('zN[n]');

figure;
plot(n, zN75);
title('Approximation zN[n] for N = 75');
xlabel('n');
ylabel('zN[n]');

figure;
plot(n, zN30);
title('Approximation zN[n] for N = 30');
xlabel('n');
ylabel('zN[n]');

figure;
plot(n, zN5);
title('Approximation zN[n] for N = 5');
xlabel('n');
ylabel('zN[n]');

figure;
plot(n, zN3);
title('Approximation zN[n] for N = 3');
xlabel('n');
ylabel('zN[n]');

figure;
plot(n, zN1);
title('Approximation zN[n] for N = 1');
xlabel('n');
ylabel('zN[n]');


% e) Plot 0th, 1st, 2ns, 3rd harmonics of ya(t)
n = -40:1:319;  

% 0th harmonic (DC component)
k = 0;
H0 = (10/pi) * ones(size(t));  % The 0th harmonic is a constant value

% 1st harmonic
k = 1;
H1 = z(1);

% 2nd harmonic
k = 2;
H2 = z(2);

% 3rd harmonic k = 3;
k = 3;
H3 = z(3);

figure;
plot(t, H0);
xlabel('t(s)');
ylabel('0th Harmonic');
title('Graph of FSE {y_a(t)} for 0th Harmonic');
xlim([-50.00 350.00]);
ylim([-2.50 2.50]);

figure;
plot(t, H1);
xlabel('t(s)');
ylabel('1st Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-2.50 2.50]);

figure;
plot(t, H2);
xlabel('t(s)');
ylabel('2nd Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-2.50 2.50]);

figure;
plot(t, H3);
xlabel('t(s)');
ylabel('3rd Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-2.50 2.50]);

grid on;