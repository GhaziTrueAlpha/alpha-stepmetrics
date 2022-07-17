function m = stepmetrics(csvfile)
%STEPMETRICS Load a two-column step-response CSV and print key metrics.
if nargin < 1, csvfile = 'sample/step_sample.csv'; end
raw = dlmread(csvfile, ',', 1, 0);
if size(raw, 2) < 2, error('stepmetrics:columns', 'CSV needs time and response columns'); end
m = step_metrics(raw(:, 1), raw(:, 2));
fprintf('Rise time: %.4g\n', m.rise_time);
fprintf('Delay time: %.4g\n', m.delay_time);
fprintf('Overshoot: %.3f %%\n', m.overshoot_pct);
fprintf('Peak time: %.4g\n', m.peak_time);
fprintf('Monotonic: %d\n', m.monotonic);
end
