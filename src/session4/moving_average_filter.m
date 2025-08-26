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

% --- Apply the Moving Average Filter ---
filtered_signal_ma = filter(b_ma, a_ma, noisy_signal);

% --- Plotting ---
figure;
subplot(4,1,1);
plot(t, clean_signal, 'k-', 'LineWidth',1);
title('Original Clean Signal');
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
ylim([-2 2]);

subplot(4,1,2);
plot(t, noisy_signal, 'b-');
title(['Noisy Signal (Noise Std Dev: ', num2str(noise_std), ')']);
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
ylim([-2 2]);

subplot(4,1,3);
plot(t, filtered_signal_ma, 'r-', 'LineWidth',1.5);
title(['Filtered Signal (Moving Average, K=', num2str(K), ')']);
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
ylim([-2 2]);

subplot(4,1,4);
hold on;
plot(t, clean_signal, 'k-', 'LineWidth',1);
plot(t, noisy_signal, 'b-');
plot(t, filtered_signal_ma, 'r-', 'LineWidth',1.5);
hold off;
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
legend('Original', 'Noisy', 'Filtered');
title('Comparison of Original, Noisy, and Filtered Signals');
legend('show');
ylim([-2 2]);

sgtitle('Moving Average Filtering Example');