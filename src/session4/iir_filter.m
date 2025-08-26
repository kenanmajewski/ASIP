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

% --- First-Order Recursive Filter Parameter ---
alpha = 0.9; % Filter coefficient (0 <= alpha < 1)
             % Higher alpha means more smoothing

% Define filter coefficients
b_iir = (1 - alpha);        % Numerator coefficient
a_iir = [1, -alpha];        % Denominator coefficients

% --- Apply the First-Order IIR Filter ---
filtered_signal_iir = filter(b_iir, a_iir, noisy_signal);

% --- Plotting (Compare with Noisy Signal) ---
figure;
subplot(4,1,1);
plot(t, clean_signal, 'k-', 'LineWidth',1);
title('Original Clean Signal');
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
ylim([-2 2]);

subplot(4,1,2);
plot(t, noisy_signal, 'b-');
title(['Noisy Signal (Noise Std Dev: ', ...
    num2str(noise_std), ')']); % Assuming noise_std is defined
xlabel('Time (s)'); ylabel('Amplitude'); grid on;

subplot(4,1,3);
plot(t, filtered_signal_iir, 'g-', 'LineWidth',1.5);
title(['Filtered Signal (First-Order IIR, \alpha=', num2str(alpha), ')']);
xlabel('Time (s)'); ylabel('Amplitude'); grid on; 
ylim([-2 2]);

subplot(4,1,4);
hold on;
plot(t, clean_signal, 'k-', 'LineWidth',1);
plot(t, noisy_signal, 'b-');
plot(t, filtered_signal_iir, 'g-', 'LineWidth',1.5);
hold off;
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
legend('Original', 'Noisy', 'Filtered');
title('Comparison of Original, Noisy, and Filtered Signals');
legend('show');
ylim([-2 2]);

sgtitle('First-Order Recursive IIR Filtering Example');