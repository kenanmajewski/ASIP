% Define signal parameters
fs_sine = 1000;             % Sampling frequency in Hz
T_sine = 1/fs_sine;         % Sampling period
duration_sine = 1;          % Signal duration in seconds
t_sine = 0:T_sine:duration_sine-T_sine; % Time vector

A_sine = 2.5;               % Amplitude
f0_sine = 5;                % Frequency in Hz (e.g., 5 cycles per second)
phi_sine = pi/2;            % Phase offset in radians (e.g., 90 degrees)

% Generate the sine wave
y_sine = A_sine * sin(2*pi*f0_sine*t_sine + phi_sine);

% Plot the sine wave
figure;
plot(t_sine, y_sine, 'b-', 'LineWidth', 1.5);
title(['Sine Wave: A=' num2str(A_sine) ...
       ', f_0=' num2str(f0_sine) ' Hz, \phi=' num2str(phi_sine/pi) '\pi rad']);
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0, 2/f0_sine]); % Show at least two full cycles for clarity