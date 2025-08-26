% --- System Definition and Simulation Setup ---
clear; clc; close all;

n_samples = 100;    % Number of time steps (measurements)
true_value = 5.0;   % The true, constant value we want to estimate 
                    % (e.g., 5.0 Volts)

% --- Define State-Space Model (for our 1D constant value case) ---
A = 1; % State transition matrix
H = 1; % Observation matrix
B = 0; % No control input

% --- Define Noise Covariances ---
% Process Noise: How much we expect the "true value" to drift.
% A small Q means we are confident the value is constant.
Q = 1e-5; % Process noise variance (e.g., voltage drifts slightly)

% Measurement Noise: How noisy our sensor is.
% This should be related to the sensor's actual specification.
R = 0.1; % Measurement noise variance (e.g., 0.1 V^2)

% --- Generate Synthetic Data (Simulating the real world) ---
w = sqrt(Q) * randn(1, n_samples); % Process noise samples
v = sqrt(R) * randn(1, n_samples); % Measurement noise samples

x_true = zeros(1, n_samples);
x_true(1) = true_value;
for k = 2:n_samples
    % The "true" value evolves with a little process noise
    x_true(k) = A * x_true(k-1) + w(k-1); 
end
% The noisy measurements we get from our sensor
z = H * x_true + v;

% --- Kalman Filter Initialization ---
x_hat = zeros(1, n_samples); % State estimate
P = zeros(1, n_samples);     % Error covariance estimate

% Initial Guess: What we think the state is at the beginning.
x_hat(1) = 3.0; % Let's start with a bad guess
% Initial Uncertainty: How sure we are about our initial guess.
P(1) = 1.0;     % Start with a relatively high uncertainty

% --- Main Kalman Filter Loop ---
for k = 2:n_samples
    % -- Predict Step --
    % Project the state ahead
    x_hat_minus = A * x_hat(k-1);
    % Project the error covariance ahead
    P_minus = A * P(k-1) * A' + Q;
    
    % -- Update Step --
    % Compute the Kalman Gain
    K = P_minus * H' / (H * P_minus * H' + R);
    % Update estimate with measurement z(k)
    x_hat(k) = x_hat_minus + K * (z(k) - H * x_hat_minus);
    % Update the error covariance
    P(k) = (1 - K * H) * P_minus;
end

% --- Plotting the Results ---
figure('Name', '1D Kalman Filter Performance');
time_steps = 1:n_samples;

% Plot State Estimate vs. True Value
subplot(2,1,1);
plot(time_steps, z, 'b.', 'DisplayName', 'Noisy Measurements');
hold on;
plot(time_steps, x_true, 'k-', 'LineWidth', 2, 'DisplayName', 'True Value');
plot(time_steps, x_hat, 'r-', 'LineWidth', 2, 'DisplayName', 'Kalman Filter Estimate');
title('Kalman Filter Estimate vs. True Value');
xlabel('Time Step');
ylabel('Value (e.g., Volts)');
legend;
grid on;

% Plot Error Covariance (Uncertainty)
subplot(2,1,2);
plot(time_steps, P, 'm-', 'LineWidth', 2);
title('Estimate Uncertainty (Error Covariance P)');
xlabel('Time Step');
ylabel('Variance');
grid on;

sgtitle('1D Kalman Filter for Estimating a Constant');