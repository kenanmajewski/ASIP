% Signal Processing Toolbox is required for rectpuls()
fs_p = 1000; T_p = 1/fs_p; duration_p_total = 1.0;
t_p = 0:T_p:duration_p_total-T_p;

A_p = 3.5; PW_p = 0.2; t_center_p = 0.5;

% Generate using rectpuls and scale by amplitude
y_p_rect = A_p * rectpuls(t_p - t_center_p, PW_p);

figure; plot(t_p, y_p_rect, 'k-', 'LineWidth', 2);
title(['Rectangular Pulse (rectpuls): PW=' ... 
    num2str(PW_p) 's, Center=' num2str(t_center_p) 's']);
xlabel('Time (s)'); 
ylabel('Amplitude'); 
grid on; 
ylim([-0.1*A_p, A_p*1.1]);