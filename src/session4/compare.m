% --- Generate a Noisy Signal ---
fs = 1000;      % Sampling frequency
T = 1/fs;
duration = 1;   % seconds
t = (0:T:duration-T);

f0_signal = 10; % Frequency of desired sine wave
A_signal = 1;
clean_signal = A_signal * sin(2*pi*f0_signal*t);

noise_std = 0.5;
noise = noise_std * randn(size(t));
noisy_signal = clean_signal + noise;

% --- Moving Average Filter Parameters ---
K = 10; % Window length of the moving average filter (e.g., 10 points)

% Define filter coefficients
b_ma = (1/K) * ones(1, K); % Numerator coefficients
a_ma = 1;                  % Denominator coefficient (for FIR)

% --- Apply filter with normal delay ---
filtered_causal = filter(b_ma, a_ma, noisy_signal);

% --- Apply filter with zero-phase correction ---
filtered_zerophase = filtfilt(b_ma, a_ma, noisy_signal);

% --- Plotting ---
figure;
plot(t, noisy_signal, 'Color', [0.7 0.7 1], 'DisplayName', 'Noisy');
hold on;
plot(t, filtered_causal, 'b-', ... 
    'LineWidth', 1.5, 'DisplayName', 'Causal Filter (Lag)');
plot(t, filtered_zerophase, 'r-', ...
    'LineWidth', 1.5, 'DisplayName', 'Zero-Phase Filter (No Lag)');
plot(t, clean_signal, 'k--', 'DisplayName', 'Original');
title('Causal vs. Zero-Phase Filtering');
xlabel('Time (s)'); ylabel('Amplitude'); grid on; legend;
xlim([0.2 0.5]); % Zoom in to see the delay clearly