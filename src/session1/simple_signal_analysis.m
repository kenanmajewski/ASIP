%% Simple Signal Analysis Script
% Generates a sine wave corrupted by Gaussian white noise and plots the result.

clc;
clear all;
close all;

%% Parameters
fs_sig = 1000;                          % Sampling frequency (Hz)
T_sig = 1/fs_sig;                       % Sampling period (s)
L_sig = 1500;                           % Total number of samples
t_vec_sig = (0:L_sig-1) * T_sig;        % Time vector (seconds)

f1_sig = 50;                            % sine frequency in Hz
A1_sig = 0.7;                           % sine amplitude

%% Signal Generation
S_clean = A1_sig * sin(2 * pi * f1_sig * t_vec_sig);  % clean sine wave

noise_amp_val = 0.2;
N_noise = noise_amp_val * randn(size(t_vec_sig));     % Gaussian white noise
X_noisy = S_clean + N_noise;                          % Noisy signal

%% Visualization
figure;
plot(t_vec_sig(1:100), X_noisy(1:100));
title('Noisy 50 Hz Sine Wave (First 100 Samples)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;