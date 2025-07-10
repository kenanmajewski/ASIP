fs_chirp = 1000; t_chirp = 0:1/fs_chirp:2;
% Chirp from 10 Hz to 200 Hz over its duration
y_chirp = chirp(t_chirp, 10, t_chirp(end), 200);

window_len = 128; % 128-sample Hamming window is the default
noverlap_len = 96;  % 75% overlap is a good starting point
nfft_val = 256;     % FFT length for zero-padding

figure;
spectrogram(y_chirp, ... 
    hamming(window_len), noverlap_len, nfft_val, fs_chirp, 'yaxis');
title('Spectrogram of a Linear Chirp Signal');