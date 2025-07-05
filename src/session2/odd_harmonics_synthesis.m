% Define parameters
fs_synth = 2000;            % Sampling frequency
T_synth = 1/fs_synth;
duration_synth = 1;         % seconds
t_synth = 0:T_synth:duration_synth-T_synth;

A_fundamental = 1;          % Amplitude of the fundamental component (k=1)
f0_synth = 2;               % Fundamental frequency in Hz
num_harmonics_to_sum = 5;   % Number of odd harmonics to sum 
                            % (e.g., 1st, 3rd, 5th, 7th, 9th)

y_synth_square = zeros(size(t_synth)); % Initialize output signal

for k_idx = 1:num_harmonics_to_sum
    % k = 1, 3, 5, ...  
    harmonic_number = 2*k_idx - 1; 
    % Amplitude of the k-th harmonic
    amplitude_k = A_fundamental / harmonic_number; 
    y_harmonic = amplitude_k * sin(2*pi * harmonic_number * f0_synth * t_synth);
    y_synth_square = y_synth_square + y_harmonic;
end
% Optional: Scale the entire wave if A_fundamental was just a reference
% For a peak amplitude of 'Overall_A', you might need to scale y_synth_square
% based on the known sum of 1/k series, or normalize and then scale.
% For simplicity, we use A_fundamental as the amplitude of the first harmonic.

figure;
plot(t_synth, y_synth_square, 'r-', 'LineWidth', 1.5);
title(['Synthesized Square Wave (Sum of ', num2str(num_harmonics_to_sum), ...
            ' Odd Harmonics)']);
xlabel('Time (s)'); 
ylabel('Amplitude'); 
grid on;