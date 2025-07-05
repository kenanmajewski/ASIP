% Define the ODE function dy/dt = f(t,y)
% The function must accept t and y as inputs, in that order.
ode_func_single = @(t_ode, y_ode) -2*y_ode + sin(t_ode);

t_span = [0 10];      % Time interval for solution [t_initial, t_final]
y0_single = 1;        % Initial condition y(0)

% Solve the ODE
[T_out_s, Y_out_s] = ode45(ode_func_single, t_span, y0_single);

% Plot the solution
figure;
plot(T_out_s, Y_out_s);
xlabel('Time t');
ylabel('y(t)');
title('Solution of dy/dt = -2y + sin(t)');
grid on;