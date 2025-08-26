% --- Define Filter Coefficients ---
% Let's use a value of alpha that creates a strong low-pass filter
alpha = 0.95; 
b_iir = (1 - alpha);
a_iir = [1, -alpha];

% --- Convert from Transfer Function to Zero-Pole-Gain Form ---
% This step computes the locations of the poles and zeros numerically.
[z, p, k] = tf2zpk(b_iir, a_iir);

fprintf('Pole is located at z = %.2f\n', p);
fprintf('Zero is located at z = %.2f\n', z);

% --- Generate the Pole-Zero Plot ---
figure;
zplane(z, p);
title(['Pole-Zero Plot for IIR Filter with \alpha = ' num2str(alpha)]);
grid on;
legend('Zero', 'Pole');