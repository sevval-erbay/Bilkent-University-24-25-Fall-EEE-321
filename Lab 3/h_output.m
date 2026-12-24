[x, b] = audioread('beethoven_vl1a_6.mp3');
[h, i] = audioread('impulse.mp3');
x = x(:, 1);
h = h(:, 1);
y = conv(x,h);
y = y / max(abs(y));
sound(y,i); % plays the sound as it is being generated

figure(1)
plot(x);
title("Beethoven's Symphony no. 7, anechoic");
ylabel('x(n)');
xlabel('n');

figure(2)
plot(h);
title('Impulse Response');
ylabel('h(n)');
xlabel('n');

figure(3)
plot(y);
title("Beethoven's Symphony no. 7, echoic");
ylabel('y(n)');
xlabel('n');

output = 'h[n].mp3';
audiowrite(output, y, b);