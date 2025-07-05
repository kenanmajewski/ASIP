% Assume an existing signal 'y_original' sampled at 'fs_original'
fs_original = 1000; % Hz
t_original = 0:1/fs_original:1-1/fs_original;

% Example signal
y_original = sin(2*pi*50*t_original) + 0.5*sin(2*pi*120*t_original); 

fs_desired = 400; % Desired new sample rate in Hz

% Find rational fraction for resampling
[p_factor, q_factor] = rat(fs_desired / fs_original);
% For fs_desired = 400, fs_original = 1000, rat gives p=2, q=5

% Resample the signal
y_resampled = resample(y_original, p_factor, q_factor);

% Create a new time vector for the resampled signal
% Length of y_resampled is approximately length(y_original) * p / q
t_resampled = (0:length(y_resampled)-1) * (1/fs_desired);

figure;
subplot(2,1,1);
plot(t_original, y_original);
title(['Original Signal (fs = ', num2str(fs_original), ' Hz)']);
xlabel('Time (s)'); ylabel('Amplitude'); grid on;

subplot(2,1,2);
plot(t_resampled, y_resampled);
title(['Resampled Signal (fs = ', num2str(fs_desired), ' Hz)']);
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
sgtitle('Signal Resampling Example');