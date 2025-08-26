% --- Moving Average Filter Parameters ---
K = 10; % Window length of the moving average filter (e.g., 10 points)

% Define filter coefficients
b_ma = (1/K) * ones(1, K); % Numerator coefficients
a_ma = 1;                  % Denominator coefficient (for FIR)

% --- First-Order Recursive Filter Parameter ---

alpha = 0.9; % Filter coefficient (0 <= alpha < 1)
             % Higher alpha means more smoothing

% Define filter coefficients
b_iir = (1 - alpha);        % Numerator coefficient
a_iir = [1, -alpha];        % Denominator coefficients

figure('Name', 'Impulse Response Analysis');
subplot(2,1,1);
impz(b_ma, a_ma, 50); % Display the first 50 samples of the response
title('Impulse Response of Moving Average FIR Filter (Finite Duration)');
xlabel('Samples (n)'); ylabel('Amplitude'); grid on;

subplot(2,1,2);
impz(b_iir, a_iir, 50);
title('Impulse Response of First-Order IIR Filter (Infinite, Decaying)');
xlabel('Samples (n)'); ylabel('Amplitude'); grid on;