% ============================================================
% plotECG.m
% Plots the clean and noisy ECG signals side by side.
%
% Inputs:
%   t         - Time vector
%   ecg       - Clean ECG signal
%   noisy_ecg - Noisy ECG signal
% ============================================================

function plotECG(t, ecg, noisy_ecg)

    figure('Name', 'ECG Signal Plotter', ...
           'Color', [0.10 0.10 0.13], ...
           'Position', [100 100 1100 550]);

    % --- Top plot: Clean ECG ---
    ax1 = subplot(2, 1, 1);
    plot(t, ecg, 'Color', [0.18 0.80 0.44], 'LineWidth', 1.8);
    title('Clean ECG Signal', 'Color', 'w', 'FontSize', 13, 'FontWeight', 'bold');
    ylabel('Amplitude (mV)', 'Color', [0.8 0.8 0.8]);
    applyStyle(ax1);

    % --- Bottom plot: Noisy ECG ---
    ax2 = subplot(2, 1, 2);
    plot(t, noisy_ecg, 'Color', [0.95 0.45 0.25], 'LineWidth', 1.2);
    title('Noisy ECG Signal (Gaussian Noise Added)', 'Color', 'w', 'FontSize', 13, 'FontWeight', 'bold');
    xlabel('Time (seconds)', 'Color', [0.8 0.8 0.8]);
    ylabel('Amplitude (mV)', 'Color', [0.8 0.8 0.8]);
    applyStyle(ax2);

    linkaxes([ax1 ax2], 'x');   % Sync zoom/pan on both plots

end

% ---- Helper: dark theme styling ----
function applyStyle(ax)
    set(ax, 'Color',     [0.07 0.07 0.10], ...
            'XColor',    [0.65 0.65 0.65], ...
            'YColor',    [0.65 0.65 0.65], ...
            'GridColor', [0.30 0.30 0.30], ...
            'XGrid', 'on', 'YGrid', 'on', ...
            'FontSize', 10);
end
