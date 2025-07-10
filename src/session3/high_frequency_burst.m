% Create a 20Hz sine wave with a short, high-frequency burst
fs_cwt = 1000; t_cwt = 0:1/fs_cwt:2;
y_base = sin(2*pi*20*t_cwt);
burst = 0.5 * sin(2*pi*200*t_cwt) .* (t_cwt > 0.9 & t_cwt < 1.1);
y_transient = y_base + burst;

% Generate and display the scalogram
figure;
cwt(y_transient, fs_cwt);
title('Scalogram of Signal with Transient Burst')