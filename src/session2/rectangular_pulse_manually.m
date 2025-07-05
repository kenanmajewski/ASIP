% Define signal parameters
fs_pulse = 1000;
T_pulse = 1/fs_pulse;
duration_total = 1.0; % Total observation window in seconds
% Create a time vector, e.g., from 0 to duration_total
t_rect = 0:T_pulse:duration_total-T_pulse;

A_pulse = 5.0;          % Pulse amplitude
PW_pulse = 0.15;        % Pulse width in seconds
t_center_pulse = 0.4;   % Pulse center time in seconds

% Generate the rectangular pulse
y_rect_pulse = zeros(size(t_rect)); % Initialize signal with zeros

% Define 'on' period using logical indexing
pulse_start_time = t_center_pulse - PW_pulse/2;
pulse_end_time = t_center_pulse + PW_pulse/2;
on_indices = (t_rect >= pulse_start_time) & (t_rect < pulse_end_time);
y_rect_pulse(on_indices) = A_pulse;

% Plot the rectangular pulse
figure;
plot(t_rect, y_rect_pulse, 'm-', 'LineWidth', 2);
title(['Rectangular Pulse: A=' num2str(A_pulse) ', PW=' num2str(PW_pulse) ...
       's, Center=' num2str(t_center_pulse) 's']);
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
ylim([-0.1*A_pulse, A_pulse*1.1]);