p0= (13*pi)/90;
p1= (13*pi)/90 + pi/45;
p2= (13*pi)/90 + 2*pi/45;
p3= (13*pi)/90 + 3*pi/45;
p4= (13*pi)/90 + 4*pi/45;
p5= pi;
p6= -p4;
p7= -p3;
p8= -p2;
p9= -p1;
p10= -p0;
Hpole = [p0,p1,p2,p3,p4,p5,p6,p7,p8,p9,p10];
H_p = [0.9 * exp(1i*Hpole(1));0.9 * exp(1i*Hpole(2));0.9 * exp(1i*Hpole(3));0.9 * exp(1i*Hpole(4));...
    0.9 * exp(1i*Hpole(5));0 * exp(1i*Hpole(6));0.9 * exp(1i*Hpole(7));0.9 * exp(1i*Hpole(8));0.9 * exp(1i*Hpole(9));...
    0.9 * exp(1i*Hpole(10));0.9 * exp(1i*Hpole(11))];
z0= 0; 
z1= (2*pi)/5;
z2= (3*pi)/5;
z3= (4*pi)/5;
z4= pi;
z5= -z3;
z6= -z2;
z7= -z1;
z8= pi/10;
Hzero = [z0,z1,z2,z3,z4,z5,z6,z7,z8];
H_z =[exp(1i*Hzero(1));exp(1i*Hzero(2));exp(1i*Hzero(3));exp(1i*Hzero(4));exp(1i*Hzero(5));exp(1i*Hzero(6));...
    exp(1i*Hzero(7));exp(1i*Hzero(8));0 * exp(1i*Hzero(9))];
figure;
zplane(H_z,H_p);
title('Pole-Zero Plot of H(z)')
xlabel('Re(z)');
ylabel('jIm(z)');
syms z
A(z)= (z-H_p(1))*(z-H_p(2))*(z-H_p(3))*(z-H_p(4))*(z-H_p(5))*(z-H_p(6))*(z-H_p(7))*...
    (z-H_p(8))*(z-H_p(9))*(z-H_p(10))*(z-H_p(11));
B(z)=(z-H_z(1))*(z-H_z(2))*(z-H_z(3))*(z-H_z(4))*(z-H_z(5))*(z-H_z(6))*(z-H_z(7))*(z-H_z(8))*(z-H_z(9));
H(z)=B(z)/A(z);
w=-pi:0.01:pi;
figure;
plot(w,abs(double(H(exp(1i.*w)))));
title('Magnitude of H(e^(jw))')
xlabel('w(rad)');
ylabel('Magnitude');
figure;
plot(w,angle(H(exp(1i.*w))));
title('Phase of H(e^(jw))')
xlabel('w(rad)');
ylabel('Phase');
nom = round(double(coeffs(B(z),z)),4);
denom = round(double(coeffs(A(z),z)),4);
[Acoeff, Bcoeff]= zp2tf(H_z,H_p,1/0.9);
disp('Bcoeff (numerator):');
disp(Bcoeff);
disp('Acoeff (denominator):');
disp(Acoeff);
imps = zeros(1,250);
imps(6) = 1;
y_1 = zeros(1,250);
for i = -10:238
 if(i>=3)
 y_1(i+9) = -Bcoeff(2)*y_1(i+8)-Bcoeff(3)*y_1(i+7)-Bcoeff(4)*y_1(i+6)-Bcoeff(5)*y_1(i+5)-Bcoeff(6)*y_1(i+4)...
 -Bcoeff(7)*y_1(i+3)-Bcoeff(8)*y_1(i+2)-Bcoeff(9)*y_1(i+1)-Bcoeff(10)*y_1(i)-Bcoeff(11)*y_1(i-1)...
 -Bcoeff(12)*y_1(i-2)+Acoeff(4)*imps(i+9)+Acoeff(5)*imps(i+8)+Acoeff(6)*imps(i+7)+Acoeff(7)*imps(i+6) ...
 +Acoeff(8)*imps(i+5)+Acoeff(9)*imps(i+4)+Acoeff(10)*imps(i+3)+Acoeff(11)*imps(i+2)+Acoeff(12)*imps(i+1);
 end
end
hn = y_1;
save('hn.mat','hn');
figure
stem(-10:239,hn,'filled', 'MarkerSize',1);
title('Impulse Response h[n] of the IIR Filter');
xlabel('n');
ylabel('h[n]');
disp(hn);
syms t
xa(t) = cos(1000*t^2);
n1 = 0: 1023;
T1 = sqrt(pi/(1000*512));
n2 = 0: 8191;
T2 = sqrt(pi/(1000*8192));
x1 = xa(n1.*T1);
x2 = xa(n2.*T2);
figure;
stem(n1,x1,'filled','MarkerSize',1)
title('Plot of x_1[n]')
figure;
stem(n2,x2,'filled','MarkerSize',1)
title('Plot of x_2[n]')
x1_n= [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 x1];
y_2 = zeros(1,1052);
for i = -10:1040
 if(i>=3)
 y_2(i+9) = -Bcoeff(2)*y_2(i+8)-Bcoeff(3)*y_2(i+7)-Bcoeff(4)*y_2(i+6)-Bcoeff(5)*y_2(i+5)...
 -Bcoeff(6)*y_2(i+4)-Bcoeff(7)*y_2(i+3)-Bcoeff(8)*y_2(i+2)-Bcoeff(9)*y_2(i+1)...
 -Bcoeff(10)*y_2(i)-Bcoeff(11)*y_2(i-1)-Bcoeff(12)*y_2(i-2)+Acoeff(4)*x1_n(i+9)...
 +Acoeff(5)*x1_n(i+8)+Acoeff(6)*x1_n(i+7)+Acoeff(7)*x1_n(i+6)+Acoeff(8)*x1_n(i+5) ...
 +Acoeff(9)*x1_n(i+4)+Acoeff(10)*x1_n(i+3)+Acoeff(11)*x1_n(i+2)+Acoeff(12)*x1_n(i+1);
 end
end
figure;
stem(y_2,'filled','MarkerSize',1)
title('Plot of y_1[n]')
save('y_1.mat','y_2')
x2_n = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 x2];
y_2 = zeros(1,8208);
for i = -10:8208
 if(i>=3)
 y_2(i+9) = -Bcoeff(2)*y_2(i+8)-Bcoeff(3)*y_2(i+7)-Bcoeff(4)*y_2(i+6)-Bcoeff(5)*y_2(i+5)...
 -Bcoeff(6)*y_2(i+4)-Bcoeff(7)*y_2(i+3)-Bcoeff(8)*y_2(i+2)-Bcoeff(9)*y_2(i+1)...
 -Bcoeff(10)*y_2(i)-Bcoeff(11)*y_2(i-1)-Bcoeff(12)*y_2(i-2)+Acoeff(4)*x2_n(i+9)...
 +Acoeff(5)*x2_n(i+8)+Acoeff(6)*x2_n(i+7)+Acoeff(7)*x2_n(i+6)+Acoeff(8)*x2_n(i+5) ...
 +Acoeff(9)*x2_n(i+4)+Acoeff(10)*x2_n(i+3)+Acoeff(11)*x2_n(i+2)+Acoeff(12)*x2_n(i+1);
 end
end
figure;
stem(y_2,'filled','MarkerSize',1)
title('Plot of y_2')
x2_n = double(x2_n);
save('y_2.mat','y_2')
save('x2_n.mat','x2_n')
% [myvoice, mysample] = audioread('my.mp3');
% sound(myvoice, mysample);
% pause(length(myvoice) / mysample + 1);
% desired_length = 200000;
% x2N = [zeros(1, 8208) myvoice(:)'];
% y_2= zeros(1, desired_length);
% for i = -10:desired_length - 11
%  if(i>=3)
%  y_2(i+9) = -Bcoeff(2)*y_2(i+8)-Bcoeff(3)*y_2(i+7)-Bcoeff(4)*y_2(i+6)-Bcoeff(5)*y_2(i+5)...
%  -Bcoeff(6)*y_2(i+4)-Bcoeff(7)*y_2(i+3)-Bcoeff(8)*y_2(i+2)-Bcoeff(9)*y_2(i+1)...
%  -Bcoeff(10)*y_2(i)-Bcoeff(11)*y_2(i-1)-Bcoeff(12)*y_2(i-2)+Acoeff(4)*x2N(i+9)...
%  +Acoeff(5)*x2N(i+8)+Acoeff(6)*x2N(i+7)+Acoeff(7)*x2N(i+6)+Acoeff(8)*x2N(i+5)...
%  +Acoeff(9)*x2N(i+4)+Acoeff(10)*x2N(i+3)+Acoeff(11)*x2N(i+2)+Acoeff(12)*x2N(i+1);
%  end
% end
% audiowrite('my_iir.mp3',y_2*0.01, mysample);
% samprate = 1/Ts;
% songplayer = audioplayer((y_2), samprate);
% p = Ts.* length(y_2);
% while(1)
% play(songplayer);
%  pause(p);
%  stop(songplayer);
% end
w = -pi:0.01:pi;
figure;
plot((w/T2),abs(double(H(exp(1i.*w)))));
title('Magnitude of H(jw)');
xlabel('w(rads^-1');
ylabel('Magnitude');
% Ts= sqrt(pi/(1000*8207));
% samprate = 1/Ts;
% songplayer = audioplayer((y_2), samprate);
% p = Ts.* length(y_2);
% while(1)
% play(songplayer);
% pause(p);
% stop(songplayer);
% end
% gs_sample = 441000;
% [gs, gs_sample] = audioread('cimbom.mp3'); 
% disp(['Sampling Rate: ', num2str(gs_sample), ' Hz']);
% sound(gs, gs_sample);
% pause(length(gs) / gs_sample + 1);
% if size(gs, 2) == 2  
%     gsmono = mean(gs, 2); 
% else
%     gsmono = gs; 
% end
% disp(size(Bcoeff));
% disp(size(Acoeff));
% gsmono= gsmono * 0.01;
% desired_length = 561000; 
% x2N = [zeros(1, 8208) gsmono(:)']; 
% y_2= zeros(1, desired_length);
% for i = -10:desired_length - 1
%  if(i>=3)
%  y_2(i+9) = -Bcoeff(2)*y_2(i+8)-Bcoeff(3)*y_2(i+7)-Bcoeff(4)*y_2(i+6)-Bcoeff(5)*y_2(i+5)...
%  -Bcoeff(6)*y_2(i+4)-Bcoeff(7)*y_2(i+3)-Bcoeff(8)*y_2(i+2)-Bcoeff(9)*y_2(i+1)...
%  -Bcoeff(10)*y_2(i)-Bcoeff(11)*y_2(i-1)-Bcoeff(12)*y_2(i-2)+Acoeff(4)*x2N(i+9)...
%  +Acoeff(5)*x2N(i+8)+Acoeff(6)*x2N(i+7)+Acoeff(7)*x2N(i+6)+Acoeff(8)*x2N(i+5)...
%  +Acoeff(9)*x2N(i+4)+Acoeff(10)*x2N(i+3)+Acoeff(11)*x2N(i+2)+Acoeff(12)*x2N(i+1);
%  end
% end
% audiowrite('gs_iir.mp3',y_2*0.01,gs_sample);
% disp(size(y_2));