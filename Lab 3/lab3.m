
[music, Fs] = audioread('beethoven_vl1a_6.mp3'); % import the song
music = music * 3;

% use below two to play and stop the music
% sound(music,Fs); 
% clear sound;

%need to convert stereo -> mono bec. we want 1Dvectors
if size(music,2)>1
    music = mean(music,2);
end


%plot the signal
t1 = (1:length(music))/Fs; 
subplot(3,1,1)
plot(t1, music) % plot the song
xlabel('t')
ylabel('Signal Strength')
title('Bruckner: Symphony no. 8, Flute')
xlim([-0.30 24.00])


[impulse, fs] = audioread('impulse.mp3'); % import the song
if size(impulse,2)>1
    impulse = mean(impulse,2);
end

t2 = (1:length(impulse))/fs; 
% sound(impulse,Fs);
% clear sound;
subplot(3, 1, 2) 
plot(t2, impulse, 'r') % plot the song
xlabel('t')
ylabel('Signal Strength')
title('Impulse Response')
xlim([-0.20 10.00])


a = conv(impulse,music);
t3 = (0:length(a)-1)/Fs;
subplot(3,1,3);
plot(t3,a,'g');
xlabel('t')
ylabel('Signal Strength')
title('Convolved Signal')
xlim([-0.30 34.00])

% sound(a,Fs); 
% clear sound;

% Save the convolved signal as an audio file
output = 'convolved_output.mp3';
audiowrite(output, a, Fs);
