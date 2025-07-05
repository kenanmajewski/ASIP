t = 0:0.001:1;              % time from 0 to 1 s in 1 ms steps
y = sin(2*pi*5*t);          % 5 Hz sine wave

figure                      % open new figure window
plot(t, y)                  % draw waveform
title('5 Hz Sine Wave')     
xlabel('Time (s)')          
ylabel('Amplitude')         
grid on                     % add grid lines
%axis tight                  % fit axes to data