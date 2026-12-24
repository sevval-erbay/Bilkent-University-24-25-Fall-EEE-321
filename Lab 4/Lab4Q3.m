
% Lab 4 3- ya(t).

% Plot ya(t)

T = 18;               
t = -5:0.01:60;        

ya = zeros(size(t));  % Initialize y_a(t) as zeros
for i = 1:length(t)
    % Compute the corresponding time within one period
    t_mod = mod(t(i) + 4.5, T) - 4.5;  % Shift and wrap t(i) to the period

    if t_mod < 4.5
        ya(i) = abs(5 * cos(pi * t_mod / 9));
    else
        ya(i) = 0;
    end
end



figure;
plot(t, ya, 'LineWidth', 1.5);
xlabel('t(s)');
ylabel('y_a(t)');
title('Graph of y_a(t)');
grid on;
xlim([-5.00 32.00]);
ylim([-1.00 5.50]);
yline(0,'k'); % Horizontal axis line at y = 0
xline(0, 'k'); % Vertical axis line at t = 0


% a) Discretize ya(t)

Ts = 0.1;
n = -40:319;
t = n * Ts;
yn = zeros(size(t));
for i = 1:length(t)
    % Compute the corresponding time within one period
    t_mod = mod(t(i) + 4.5, T) - 4.5;  % Shift and wrap t(i) to the period

    if t_mod < 4.5
        yn(i) = abs(5 * cos(pi * t_mod / 9));
    else
        yn(i) = 0;
    end
end


figure;
stem(n, yn);
xlabel('n');
ylabel('y[n]');
title('Discretized y[n]');
xlim([-65.00 320.00]);
ylim([-1.00 5.50]);

% c) Plot spectrum
% Define k range for -20 to 20, including -1, 0, and 1
k = -20:20;

% Compute ak for all k values
ak = (5/2)*(( (sin( (pi/2)* (1-k) ) ./ (pi.*(1-k)) ) )   + (sin( (pi/2)* (1+k ) ) ./ (pi.*(1+k) ) )) ;

% Manually set the values for k = -1, k = 0, k = 1
ak(k == -1) = 5/4;  % Corresponding a(-1)
ak(k == 0) = 5/pi;  % Corresponding a(0)
ak(k == 1) = 5/4;   % Corresponding a(1)

% Plot the result
figure;
stem(k, ak);
xlabel('w');
ylabel('a_k');
title('Spectrum of y_a(t)');


% d) Compute zN(n) for N= 150, 75, 30, 5, 3, 1


n = -40:1:319; 

syms k 
z(k) = (5/2)*(( (sin( (pi/2)* (1-k ) ) ./ (pi*(1-k)) ) )   + (sin( (pi/2)* (1+k) ) / (pi*(1+k) ) )) * cos(pi/9*k*n/10);

zN150 = (5/pi) + (5/4) *cos((pi/9*n/10))+  symsum (z,k,[2 150]);
zN75 = (5/pi) + (5/4) *cos((pi/9*n/10))+ symsum (z,k,[2 75]);
zN30 = (5/pi) + (5/4) *cos((pi/9*n/10))+ symsum (z,k,[2 30]);
zN5 = (5/pi) + (5/4) *cos((pi/9*n/10))+ symsum (z,k,[2 5]);
zN3 = (5/pi) + (5/4) *cos((pi/9*n/10))+ symsum (z,k,[2 3]);
zN1 = (5/pi) + (5/4) *cos((pi/9*n/10)); %sum will not be defined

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
H0 = (5/pi) * ones(size(t));  % The 0th harmonic is a constant value

% 1st harmonic
k = 1;
H1 = (5/2) *cos((2*pi*n)/(18*10));

% 2nd harmonic
k = 2;
H2 = z(2);

% 3rd harmonic
k = 3;
H3 = z(3);

figure;
plot(n, H0);
xlabel('t(s)');
ylabel('0th Harmonic');
title('Graph of FSE {y_a(t)} for 0th Harmonic');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);


figure;
plot(n, H1);
xlabel('t(s)');
ylabel('1st Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);


figure;
plot(n, H2);
xlabel('t(s)');
ylabel('2nd Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);


figure;
plot(n, H3);
xlabel('t(s)');
ylabel('3rd Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);

grid on;