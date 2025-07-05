% Define signal parameters
fs_noise = 2000;                % Sampling frequency in Hz
T_noise = 1/fs_noise;
duration_noise = 0.5;           % Signal duration in seconds
t_noise = 0:T_noise:duration_noise-T_noise;

sigma_noise = 0.75;             % Desired standard deviation of the noise

% Generate Gaussian white noise
% randn(size(t_noise)) creates an array of  
% N(0,1) samples matching the size of t_noise
y_gwn = sigma_noise * randn(size(t_noise));

% Plot the Gaussian white noise
figure;
plot(t_noise, y_gwn, 'k-');
title(['Gaussian White Noise: \sigma=' num2str(sigma_noise)]);
xlabel('Time (s)');
ylabel('Amplitude');
grid on;