clear; clc; close all;

% --- Simulation Parameters ---
dt = 1.0; % Time step (s)
n_samples = 150; % Total simulation time
time = 0:dt:(n_samples-1)*dt;

% --- Trajectory Definition ---
v_mag = 250; % Aircraft speed (m/s)
turn_rate = deg2rad(3); % 3 deg/s standard rate turn
turn_start = 50;
turn_end = turn_start + (pi/2) / turn_rate; % Time to complete a 90-degree turn

% --- State Vector Definition (4D: CV and CT compatible) ---
% State is now: [px, vx, py, vy]'
x_true = zeros(4, n_samples); 
x_true(:,1) = [0; v_mag; 5000; 0]; % Initial state: [px_0, vx_0, py_0, vy_0]

% --- Propagate True Trajectory ---
for k = 2:n_samples
    t = time(k);
    
    % Determine current velocity based on maneuver
    if t > turn_start && t <= turn_end
        % Coordinated Turn logic: velocity vector rotates
        heading = (t - turn_start) * turn_rate;
        x_true(2,k) = v_mag * cos(heading); % vx
        x_true(4,k) = v_mag * sin(heading); % vy
    else
        % Constant Velocity logic: velocity is unchanged from previous step
        x_true(2,k) = x_true(2,k-1); % vx
        x_true(4,k) = x_true(4,k-1); % vy
    end
    
    % Update position using previous velocity
    % px_k = px_k-1 + vx_k-1 * dt
    x_true(1,k) = x_true(1,k-1) + x_true(2,k-1) * dt;
    % py_k = py_k-1 + vy_k-1 * dt
    x_true(3,k) = x_true(3,k-1) + x_true(4,k-1) * dt;
end

% --- Generate Noisy Measurements ---
R_val = 150^2; % Measurement noise variance (std dev = 150m)

% Observation matrix for the 4D state. Maps [px,vx,py,vy]' to [px,py]'
H_matrix = [1 0 0 0; 
            0 0 1 0];

% Generate noise samples without the Statistics Toolbox
noise_std_dev = sqrt(R_val);
noise_x = noise_std_dev * randn(1, n_samples);
noise_y = noise_std_dev * randn(1, n_samples);
v = [noise_x; noise_y]; % 2xN noise vector

% Create noisy measurements z = H*x_true + v
z = H_matrix * x_true + v; 

% --- Plot the Scenario ---
figure;
% Plot true position (px is row 1, py is now row 3)
plot(x_true(1,:), x_true(3,:), 'k-', 'LineWidth', 2, 'DisplayName', 'True Trajectory');
hold on;
scatter(z(1,:), z(2,:), 10, 'r.', 'DisplayName', 'Radar Measurements');
grid on; axis equal;
xlabel('Position X (m)'); 
ylabel('Position Y (m)');
title('Aircraft Trajectory and Radar Measurements');
legend;