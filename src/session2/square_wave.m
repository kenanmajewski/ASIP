% Signal Processing Toolbox is required for the square() function

% Define signal parameters
fs_sq = 1000;
T_sq = 1/fs_sq;
duration_sq = 1.5; % seconds
t_sq = (0:T_sq:duration_sq-T_sq);

A_sq = 1.5;                 % Amplitude
f0_sq = 2;                  % Frequency in Hz
duty_cycle_percent = 25;    % Duty cycle (e.g., 25%)

% Generate the square wave
y_square = A_sq * square(2*pi*f0_sq*t_sq, duty_cycle_percent);

% Plot the square wave
figure;
plot(t_sq, y_square, 'r-', 'LineWidth', 1.5);
title(['Square Wave: A=' num2str(A_sq) ', f_0=' num2str(f0_sq) ...
       ' Hz, Duty Cycle=' num2str(duty_cycle_percent) '%']);
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
ylim([-A_sq*1.2, A_sq*1.2]); % Adjust y-axis for better visualization