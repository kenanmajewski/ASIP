% Use signal X from the previous example
fs = 1000;            % Sampling frequency
T = 1/fs;             % Sampling period
L = 1500;             % Length of signal
t = (0:L-1)*T;        % Time vector

% Create a signal with two frequency components: 50 Hz and 120 Hz
S = 0.7*sin(2*pi*50*t) + sin(2*pi*120*t);
X = S + 1.5*randn(size(t));

% Define parameters
win = hamming(length(X)); % Choose a Hamming window
% or alternatively, use kaiser(length(X), 5) for a Kaiser window
nfft = 2^12; % Use 4096 points for a smooth, zero-padded spectrum

% Compute and plot the periodogram (in dB)
figure;
periodogram(X, win, nfft, fs);
title('Periodogram of Two-Tone Signal with Hamming Window');