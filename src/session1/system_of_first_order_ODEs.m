% Define the system of ODEs d(y_vec)/dt = f(t, y_vec)
% y_vec(1) corresponds to x1, y_vec(2) corresponds to x2
function dy_dt_vec = ode_system_func(t_ode_sys, y_vec)
    dy_dt_vec = zeros(2,1); % Initialize column vector for derivatives
    dy_dt_vec(1) = y_vec(1) * (1 - y_vec(2)^2) - y_vec(2);
    dy_dt_vec(2) = y_vec(1);
end

% In the command window or a script:
t_span_sys = [0 20];        % Time interval
y0_sys = [1; 1];            % Initial conditions [x1(0); x2(0)]

% Solve the system of ODEs
[T_out_sys, Y_out_sys] = ode45(@ode_system_func, t_span_sys, y0_sys);

% Y_out_sys will have two columns: 
% Y_out_sys(:,1) is x1(t), Y_out_sys(:,2) is x2(t)
% Plot the solutions
figure;
plot(T_out_sys, Y_out_sys(:,1), 'b-', T_out_sys, Y_out_sys(:,2), 'r--');
xlabel('Time t');
ylabel('State Variables');
legend('x_1(t)', 'x_2(t)');
title('Solution of Coupled ODE System');
grid on;

% Plot phase portrait (x2 vs x1)
figure;
plot(Y_out_sys(:,1), Y_out_sys(:,2));
xlabel('x_1');
ylabel('x_2');
title('Phase Portrait (x_2 vs. x_1)');
grid on;