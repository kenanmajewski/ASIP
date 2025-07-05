% Define parameters for the combined signal scenario
fs_combo = 1000;
T_combo = 1/fs_combo;
duration_combo = 1; % seconds
t_combo = (0:T_combo:duration_combo-T_combo);

% Parameters for the clean sine wave component
A_clean = 1.0;
f0_clean = 7; % Hz
y_clean_sine = A_clean * sin(2*pi*f0_clean*t_combo);

% Parameters for the additive noise component
sigma_noise_combo = 0.25; % Standard deviation of the noise
noise_component = sigma_noise_combo * randn(size(t_combo));

% Combine the signals by addition
y_noisy_sine = y_clean_sine + noise_component;

% Plot both the clean and noisy signals for comparison
figure;
subplot(2,1,1); % Upper subplot for the clean signal
plot(t_combo, y_clean_sine, 'b-', 'LineWidth', 1);
title('Clean Sinusoidal Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(2,1,2); % Lower subplot for the noisy signal
plot(t_combo, y_noisy_sine, 'r-', 'LineWidth', 1);
title(['Noisy Sinusoidal Signal (\sigma_{noise}=', ...
    num2str(sigma_noise_combo), ')']);
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
% Overall title for the figure
sgtitle('Signal Combination: Sine Wave with Additive Noise');