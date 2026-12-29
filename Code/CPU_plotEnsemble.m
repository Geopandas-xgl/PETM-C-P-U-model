function h = CPU_plotEnsemble(ax, x, Y, color)
%CPU_PLOTENSEMBLE Compact vector uncertainty bands using every simulation.
% Rows of Y are times; columns are ensemble members. Nested pointwise
% percentile intervals replace individual trajectories. These are marginal
% intervals at each time, not simultaneous confidence bands or trajectories.
% Outer to inner: min-max, 1-99, 2.5-97.5, 5-95, 10-90, 16-84,
% 25-75, 35-65 and 45-55 percentiles. Black line: pointwise median.
% No member sampling or temporal downsampling is performed.

arguments
    ax (1,1) matlab.graphics.axis.Axes
    x (:,1) double {mustBeFinite}
    Y (:,:) double {mustBeFinite}
    color
end
assert(size(Y,1) == numel(x) && ~isempty(Y), ...
    'CPU_plotEnsemble:SizeMismatch', ...
    'Y must have one row per time and at least one ensemble member.');
assert(all(diff(x) > 0), 'CPU_plotEnsemble:TimeOrder', ...
    'Times must be strictly increasing.');

lowerPercentiles = [0 1 2.5 5 10 16 25 35 45];
levels = [lowerPercentiles 50 100-fliplr(lowerPercentiles)];
q = prctile(Y, levels, 2);
nBands = numel(lowerPercentiles);
wasHeld = ishold(ax);
hold(ax, 'on');
h.BandPatches = gobjects(nBands,1);
xb = [x; flipud(x)];
for k = 1:nBands
    alpha = 0.16;
    if k == 1
        alpha = 0.08; % Keep the full ensemble range visible but faint.
    end
    h.BandPatches(k) = patch(ax, 'XData', xb, 'YData', ...
        [q(:,k); flipud(q(:,end-k+1))], 'FaceColor', color, ...
        'EdgeColor', 'none', 'FaceAlpha', alpha, ...
        'HandleVisibility', 'off', 'Tag', 'CPUQuantileBand');
    h.BandPatches(k).UserData = [levels(k), levels(end-k+1)];
end
h.MedianLine = plot(ax, x, q(:,nBands+1), ...
    'Color', [0 0 0], 'LineWidth', 1.2, 'Tag', 'CPUEnsembleMedian');
if ~wasHeld
    hold(ax, 'off');
end
h.Percentiles = levels;
end
