% num=22202658
N1= 5;
N2= 6;
M1= 7;
M2= 8;
L= 16; 
%cutoff (pi/8 , pi/7)

z0= pi/72;
z1= pi/4;
z2= pi/4 + ((11*pi)/90);
z3= pi/4 + (2*((11*pi)/90));
z4= pi/4 + (3*((11*pi)/90));
z5= pi/4 + (4*((11*pi)/90));
z6= pi/4 + (5*((11*pi)/90));
z7= pi/4 + (6*((11*pi)/90));
z8= -z7;
z9= -z6;
z10= -z5;
z11= -z4;
z12= -z3;
z13= -z2;
z14= -z1;
z15= -z0;

Hzero = [z0,z1,z2,z3,z4,z5,z6,z7,z8,z9,z10,z11,z12,z13,z14,z15];

syms z
Hnom= (z-exp(1i*Hzero(1))) * (z-exp(1i*Hzero(2))) * (z-exp(1i*Hzero(3))) *...
    (z-exp(1i*Hzero(4))) * (z-exp(1i*Hzero(5))) * (z-exp(1i*Hzero(6))) * ...
    (z-exp(1i*Hzero(7))) * (z-exp(1i*Hzero(8))) * (z-exp(1i*Hzero(9))) * ...
    (z-exp(1i*Hzero(10))) * (z-exp(1i*Hzero(11))) * (z-exp(1i*Hzero(12))) * ...
    (z-exp(1i*Hzero(13))) * (z-exp(1i*Hzero(14))) * (z-exp(1i*Hzero(15)))*...
    (z-exp(1i*Hzero(16)));

w = -2 * pi : 0.01 : 2 * pi;
H(z) = Hnom/(z^16);

% h[n]
figure;
n = 0:16;
hn = round(double(coeffs(Hnom)),8);
stem(n, hn ,'filled');
title('h[n]=Re{h[n]}');
xlabel('n');
ylabel('Coefficients of h[n]');
grid on;
%{
% zeros of H(z) i.e. Hzero
figure;
polarscatter(Hzero,1,'filled')
title('Zeros of H(z)');

% magn. H(e^jw)
figure;
plot(w,abs(H(exp(1i.*w))));
title('Magnitude of H(e^{(jw)})')
xlabel('w(rad)');
ylabel('Magnitude');

%phase H(e^jw)
figure;
plot(w,angle(H(exp(1i.*w))));
title('Phase of H(e^{(jw)})')
xlabel('w(rad)');
ylabel('Phase');

% Part 2
n = 0: 1023;
x_f= cos(pi*n.^2/512);
figure;
stem(n,x_f, 'filled','MarkerSize',1)
title('Plot of finite input sequence sampled x1[n] for n in [0,1023]')
xlabel('n');
ylabel('x_f[n]');
save('x_f.mat','x_f')

% Part 3
n1 = 0:8192;
x_g= cos(pi*n1.^2/8192);
figure;
stem(n1,x_g, 'filled','MarkerSize',1);
title('Plot of finite input sequence sampled x1[n] for n in [0,8192]');
xlabel('n');
ylabel('x_g[n]');
save('x_g.mat','x_g');

% Part 4
% convolving with x_f[n]
y1_f= conv(hn,x_f);
ny1_f = 0:1039;
figure;
stem(ny1_f,y1_f, 'filled','MarkerSize',1);
title('Plot of x_f[n] through FIR filter for n in [0,1038]')
xlabel('n');
ylabel('y1_f[n]');
save('y1_f.mat','y1_f');

% convolving with x_g[n]
y2_g= conv(hn,x_g);
ny2_g = 0:8208;
figure;
stem(ny2_g,y2_g, 'filled','MarkerSize',1);
title('Plot of x_g[n] through FIR filter for n in [0,8208]')
xlabel('n');
ylabel('y2_g[n]');
save('y2_g.mat','y2_g');

%Part 7
Ts = sqrt(pi/(8192*1000));
%w_new = -2 * pi : Ts : 2 * pi;
%figure;
%plot(w_new,abs(H(exp(1i.*w_new))));
%title('Magnitude of H(e^{(jw)})')
%xlabel('w(rad)');
%ylabel('Magnitude');

%Part 5&6
samprate = 1/Ts;
songplayer = audioplayer((y2_g), samprate);
p = Ts.* length(y2_g);
while(1)
    play(songplayer);
    pause(p);
    stop(songplayer);
end
%}
% Part 8
gs_sample = 441000;
[gs, gs_sample] = audioread('cimbom.mp3'); 
disp(['Sampling Rate: ', num2str(gs_sample), ' Hz']);

sound(gs, gs_sample);
pause(length(gs) / gs_sample + 1);

if size(gs, 2) == 2  
    gsmono = mean(gs, 2); 
else
    gsmono = gs; 
end

gs_fir = conv(hn, gsmono);
audiowrite('gs_fir.mp3',gs_fir,gs_sample);


% % Part 9
% [myvoice, mysample] = audioread('my.mp3');
% sound(myvoice, mysample);
% pause(length(myvoice) / mysample + 1);
% my_fir = conv(hn,myvoice);
% audiowrite('my_fir.mp3',my_fir,mysample);