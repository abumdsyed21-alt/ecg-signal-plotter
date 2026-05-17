% ============================================================
% ECG Signal Plotter
% Author  : M.A. Sayeed (abumdsyed21-alt)
% Run this file to start the project.
% ============================================================

clc; clear; close all;

% Step 1: Generate ECG signal
[t, ecg] = generateECG();

% Step 2: Add noise to the signal
noisy_ecg = addNoise(ecg, 0.15);

% Step 3: Plot both signals
plotECG(t, ecg, noisy_ecg);
