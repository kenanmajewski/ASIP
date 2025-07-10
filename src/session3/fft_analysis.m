% 1. Signal Generation
fs = 1000;            % Sampling frequency
T = 1/fs;             % Sampling period
L = 1500;             % Length of signal
t = (0:L-1)*T;        % Time vector

% Create a signal with two frequency components: 50 Hz and 120 Hz
S = 0.7*sin(2*pi*50*t) + sin(2*pi*120*t);
X = S + 1.5*randn(size(t)); % Add noise

% 2. FFT Computation
Y = fft(X);

% 3. Process FFT Output for Plotting
P2 = abs(Y/L);
P1 = P2(1:L/2+1);
P1(2:end-1) = 2*P1(2:end-1);

% 4. Define Frequency Axis
f = fs*(0:(L/2))/L;

% 5. Plotting
figure;
plot(f, P1)
title('Single-Sided Amplitude Spectrum of X(t)')
xlabel('f (Hz)')
ylabel('Amplitude |P1(f)|')
grid on;