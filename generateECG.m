% ============================================================
% generateECG.m
% Generates a synthetic ECG-like signal using sine waves.
%
% Output:
%   t   - Time vector (seconds)
%   ecg - Simulated ECG amplitude values
% ============================================================

function [t, ecg] = generateECG()

    Fs  = 500;                  % Sampling frequency (Hz)
    dur = 3;                    % Duration in seconds
    t   = 0 : 1/Fs : dur;      % Time vector

    % Simulate ECG: combine pulses to mimic heartbeat shape
    heart_rate = 75;            % Beats per minute
    period     = 60 / heart_rate;

    ecg = zeros(size(t));

    for beat = 0 : floor(dur / period)
        t0 = beat * period;     % Start time of each beat

        % P wave
        ecg = ecg + 0.25 * exp(-((t - (t0 + 0.10)).^2) / (2 * 0.010^2));

        % Q wave (small negative dip)
        ecg = ecg - 0.10 * exp(-((t - (t0 + 0.18)).^2) / (2 * 0.005^2));

        % R wave (tall positive spike)
        ecg = ecg + 1.00 * exp(-((t - (t0 + 0.22)).^2) / (2 * 0.006^2));

        % S wave (small negative dip after R)
        ecg = ecg - 0.25 * exp(-((t - (t0 + 0.27)).^2) / (2 * 0.006^2));

        % T wave
        ecg = ecg + 0.35 * exp(-((t - (t0 + 0.40)).^2) / (2 * 0.020^2));
    end

end
