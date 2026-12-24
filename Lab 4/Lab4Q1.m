T = 18;               
t = -5:0.01:60;        

ya = zeros(size(t));  % Initialize y_a(t) as zeros
for i = 1:length(t)
    t_mod = mod(t(i), T); 
    if t_mod >= 7 && t_mod < 10
        ya(i) = 8;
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
ylim([-1.00 9.00]);
yline(0,'k'); % Horizontal axis line at y = 0
xline(0, 'k'); % Vertical axis line at t = 0

Ts = 0.1;
n = -40:319;
t = n * Ts;
yn = zeros(size(t));
for i = 1:length(t)
    t_mod = mod(t(i), T); 
    if t_mod >= 7 && t_mod < 10
        yn(i) = 8;
    else
        yn(i) = 0;
    end
end

figure;
stem(n, yn);
xlabel('n');
ylabel('y[n]');
title('Discretized y[n]');
xlim([-50.00 320.00]);
ylim([-1.00 9.00]);
grid on;


k = -20:20;
ak = (-4./(1j*pi*k)).*((exp(-1j*20*pi.*k/18) -exp(-1j*14*pi.*k/18)));


ak(31) = 4/3;
figure
stem(k*2*pi/18,ak);
xlabel('w');
ylabel('ak');
title('Real Part of Spectrum of y_a(t)');
grid on;

figure
stem(k*2*pi/18,imag(ak));
xlabel('w');
ylabel('ak');
title('Imaginary Part of Spectrum  of y_a(t)');
grid on;

n = -40:1:319; 

syms m
f(m) = -4/(1j*pi*m) * (exp(-1j*20*pi*m/18) -exp(-1j*14*pi*m/18) ) * exp(1j*pi/9*m*n/10);
syms k 
z(k) = 16 * sin(10*pi*k/9)/(pi*k)* cos(pi/9*k*n/10);

zN150 = (4/3) +  symsum (z,k,[1 150]);
zN75 = (4/3) +  symsum (z,k,[1 75]);
zN30 = (4/3) +  symsum (z,k,[1 30]);
zN5 = (4/3) +  symsum (z,k,[1 5]);
zN3 = (4/3) +  symsum (z,k,[1 3]);
zN1 = (4/3) +  symsum (z,k,[1 1]);

figure;
plot(n, zN150);
title('Approximation zN[n] for N = 150');
xlabel('n');
ylabel('zN[n]');
grid on;

figure;
plot(n, zN75);
title('Approximation zN[n] for N = 75');
xlabel('n');
ylabel('zN[n]');
grid on;

figure;
plot(n, zN30);
title('Approximation zN[n] for N = 30');
xlabel('n');
ylabel('zN[n]');
grid on;

figure;
plot(n, zN5);
title('Approximation zN[n] for N = 5');
xlabel('n');
ylabel('zN[n]');
grid on;

figure;
plot(n, zN3);
title('Approximation zN[n] for N = 3');
xlabel('n');
ylabel('zN[n]');
grid on;

figure;
plot(n, zN1);
title('Approximation zN[n] for N = 1');
xlabel('n');
ylabel('zN[n]');
grid on;

n = -40:1:319; 
k = 0;
H0 = 4/3 * ones(size(t)); 
k = 1;
H1 = z(1);
k = 2;
H2 = z(2);
k = 3;
H3 =z(3);

figure;
plot(n, H0);
xlabel('t(s)');
ylabel('0th Harmonic');
title('Graph of FSE {y_a(t)} for 0th Harmonic');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);
grid on;

figure;
plot(n, H1);
xlabel('t(s)');
ylabel('1st Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);
grid on;

figure;
plot(n, H2);
xlabel('t(s)');
ylabel('2nd Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);
grid on;

figure;
plot(n, H3);
xlabel('t(s)');
ylabel('3rd Harmonic');
title('Graph of FSE {y_a(t)}');
xlim([-50.00 350.00]);
ylim([-3.00 3.00]);
grid on;