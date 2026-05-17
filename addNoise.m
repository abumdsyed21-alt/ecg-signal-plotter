% ============================================================
% addNoise.m
% Adds Gaussian (random) noise to a signal.
%
% Inputs:
%   signal - Original clean signal
%   level  - Noise amplitude (e.g. 0.15 = 15% noise)
%
% Output:
%   noisy  - Signal with added noise
% ============================================================

function noisy = addNoise(signal, level)

    noise = level * randn(size(signal));  % Random Gaussian noise
    noisy = signal + noise;               % Add noise to signal

end
