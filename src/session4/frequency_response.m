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

figure;
freqz(b_ma, a_ma, 1024, fs);
title(['Frequency Response of Moving Average FIR Filter (K=', num2str(K), ')']);

figure;
freqz(b_iir, a_iir, 1024, fs);
title(['Frequency Response of First-Order IIR Filter (\alpha=', num2str(alpha), ')']);